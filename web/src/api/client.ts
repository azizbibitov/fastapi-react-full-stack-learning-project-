import axios from "axios";
import { apiBaseUrl } from "./baseUrl";

// One axios instance for the whole app.

// Without a timeout, a request that hangs (dead connection, wedged backend) instead of
// failing outright waits forever — axios has no opinion of its own on when to give up, so
// a stuck request left an in-flight mutation's "Saving..." state on screen indefinitely with
// no error ever surfacing.
const REQUEST_TIMEOUT_MS = 15_000;

export const api = axios.create({
  baseURL: apiBaseUrl,
  timeout: REQUEST_TIMEOUT_MS,
  headers: {
    "Content-Type": "application/json"
  }
});
