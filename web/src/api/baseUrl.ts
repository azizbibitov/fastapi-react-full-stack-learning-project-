// `||`, not `??`. Vite inlines VITE_API_URL as "" when the variable is set but empty, and "" is
// not nullish, so `??` kept it and produced a baseURL of "". Every request then dropped the
// /api/v1 prefix and got index.html back from the static host
// — a 200 of HTML where JSON was expected, which surfaces as unrelated UI errors.
// An empty value and an absent one mean the same thing here, so treat them the same.
export const apiBaseUrl = import.meta.env.VITE_API_URL || "/api/v1";
