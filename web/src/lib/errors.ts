// The backend's error body is
// `{"code": ..., "message": ..., "detail": ...}`, where `detail` repeats `message`; this reads `detail`.

// FastAPI error bodies show up in two shapes: a plain string `detail`, or a pydantic
// validation list (`detail: [{msg, loc, ...}]`).
export const normalizeError = (error: unknown, fallback: string): string => {
  // Duck-typed rather than `instanceof AxiosError`: that check fails for plain
  // rejection objects (e.g. test mocks) and across bundler/module-duplication
  // boundaries where the axios instance differs from the imported class.
  if (error && typeof error === "object" && "response" in error) {
    const detail = (error as { response?: { data?: { detail?: unknown } } }).response?.data
      ?.detail as unknown;
    if (typeof detail === "string" && detail) {
      return detail;
    }
    if (Array.isArray(detail)) {
      const messages = detail
        .map((item) => {
          if (typeof item === "object" && item !== null && "msg" in item) {
            const msg = (item as { msg?: string }).msg;
            return msg || "Validation error";
          }
          return typeof item === "string" ? item : "Validation error";
        })
        .filter(Boolean);
      if (messages.length) {
        return messages.join("; ");
      }
    }
    const message = (error as { message?: unknown }).message;
    return typeof message === "string" && message ? message : fallback;
  }
  return error instanceof Error && error.message ? error.message : fallback;
};
