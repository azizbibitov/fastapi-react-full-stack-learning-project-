// The backend's error body is
// `{"code": ..., "message": ..., "detail": ...}`, where `detail` repeats `message`; this reads `detail`.

// Pydantic v2 prefixes custom validator errors ("Value error, ", "Assertion failed, ") and
// appends email-validator's technical reason to email errors; neither reads well to users.
export const cleanValidationMessage = (msg: string): string => {
  if (/^value is not a valid email address\b/i.test(msg)) {
    return "Enter a valid email address";
  }
  return msg.replace(/^(Value error|Assertion failed),\s*/i, "");
};

// FastAPI error bodies show up in three shapes: a plain string `detail`, a pydantic
// validation list (`detail: [{msg, loc, ...}]`), or a `detail: {code, message}` dict
// used by some custom HTTPExceptions.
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
            return msg ? cleanValidationMessage(msg) : "Validation error";
          }
          return typeof item === "string" ? item : "Validation error";
        })
        .filter(Boolean);
      if (messages.length) {
        return messages.join("; ");
      }
    }
    if (typeof detail === "object" && detail !== null && "message" in detail) {
      // `message` is unknown at runtime: a non-string (or blank) value would break
      // this function's `string` return contract or surface an empty toast.
      const message = (detail as { message?: unknown }).message;
      if (typeof message === "string" && message.trim()) {
        return message;
      }
    }
    const message = (error as { message?: unknown }).message;
    return typeof message === "string" && message ? message : fallback;
  }
  return error instanceof Error && error.message ? error.message : fallback;
};
