import { useQuery, type QueryClient } from "@tanstack/react-query";
import { api } from "@/api/client";

//

export type DriverStatus = "active" | "inactive";

/** A driver as `GET /drivers` returns it. */
export type Driver = {
  id: number;
  name: string;
  phone: string;
  status: DriverStatus;
  created_at: string;
};

/** Every key starts with "drivers", the prefix `refreshDrivers` invalidates after a driver write. */
export const driverKeys = {
  roster: () => ["drivers", "roster"] as const
};

/** The whole roster, every status. */
export function useDriverRoster() {
  return useQuery({
    queryKey: driverKeys.roster(),
    queryFn: async () => (await api.get<Driver[]>("/drivers")).data,
    staleTime: 30_000,
    refetchOnWindowFocus: true
  });
}

export function createDriver(payload: Record<string, unknown>) {
  return api.post<Driver>("/drivers", payload);
}

export function updateDriver(id: number, payload: Record<string, unknown>) {
  return api.patch<Driver>(`/drivers/${id}`, payload);
}

/** The roster's status toggle. */
export function setDriverStatus(id: number, status: DriverStatus) {
  return api.patch(`/drivers/${id}`, { status });
}

export function deleteDriver(id: number) {
  return api.delete(`/drivers/${id}`);
}

/** After any driver write: re-read the roster from the server. */
export function refreshDrivers(client: QueryClient) {
  return client.invalidateQueries({ queryKey: ["drivers"] });
}
