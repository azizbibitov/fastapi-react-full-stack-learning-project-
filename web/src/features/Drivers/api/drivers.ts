import { useQuery } from "@tanstack/react-query";
import { api } from "../../../api/client";

export type DriverStatus = "active" | "inactive";

/** A driver as `GET /drivers` returns it. */
export type Driver = {
  id: number;
  name: string;
  phone: string;
  status: DriverStatus;
};

/** The cache key of the list; invalidating it re-reads the list from the server. */
export const DRIVERS_KEY = ["drivers"];

export function useDrivers() {
  return useQuery({
    queryKey: DRIVERS_KEY,
    queryFn: async () => (await api.get<Driver[]>("/drivers")).data
  });
}

export function createDriver(payload: { name: string; phone: string }) {
  return api.post("/drivers", payload);
}

export function setDriverStatus(id: number, status: DriverStatus) {
  return api.patch(`/drivers/${id}`, { status });
}

export function deleteDriver(id: number) {
  return api.delete(`/drivers/${id}`);
}
