import axios from "axios";

// One axios instance for the whole app. Vite forwards /api to the backend (vite.config.ts).
export const api = axios.create({ baseURL: "/api/v1" });
