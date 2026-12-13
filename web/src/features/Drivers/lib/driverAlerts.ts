import type { Driver } from "../api/drivers";

// Status helpers for the drivers page.
export const isActiveDriver = (driver: Driver) => driver.status === "active";
