import { useState, type FormEvent } from "react";
import { useMutation, useQueryClient } from "@tanstack/react-query";
import { toast } from "sonner";
import { normalizeError } from "@/lib/errors";
import { Messages } from "@/lib/messages";
import {
  createDriver,
  deleteDriver,
  refreshDrivers,
  setDriverStatus,
  useDriverRoster,
  type Driver,
  type DriverStatus
} from "../../api/drivers";
import { isActiveDriver } from "../../lib/driverAlerts";

//
function DriversPage() {
  const client = useQueryClient();
  const roster = useDriverRoster();

  const create = useMutation({
    mutationFn: (payload: { name: string; phone: string }) => createDriver(payload),
    onSuccess: () => toast.success(Messages.Drivers.List.ADDED.message),
    onError: (error) => toast.error(normalizeError(error, Messages.Drivers.List.SAVE_FAILED.message)),
    onSettled: () => refreshDrivers(client)
  });
  // One toast reports the outcome of each status change.
  const setStatus = useMutation({
    mutationFn: ({ driver, status }: { driver: Driver; status: DriverStatus }) =>
      setDriverStatus(driver.id, status),
    meta: { errorHandled: true },
    onSettled: () => refreshDrivers(client)
  });
  const toggleStatus = (driver: Driver) => {
    const activating = !isActiveDriver(driver);
    toast.promise(setStatus.mutateAsync({ driver, status: activating ? "active" : "inactive" }), {
      loading: `${activating ? "Activating" : "Deactivating"} ${driver.name}…`,
      success: `${driver.name} ${activating ? "activated" : "deactivated"}.`,
      error: (error) => normalizeError(error, Messages.Drivers.List.UPDATE_FAILED.message)
    });
  };
  const remove = useMutation({
    mutationFn: (driver: Driver) => deleteDriver(driver.id),
    onSuccess: () => toast.success(Messages.Drivers.List.REMOVED.message),
    onError: (error) => toast.error(normalizeError(error, Messages.Drivers.List.REMOVE_FAILED.message)),
    onSettled: () => refreshDrivers(client)
  });

  const [name, setName] = useState("");
  const [phone, setPhone] = useState("");
  const submit = (event: FormEvent) => {
    event.preventDefault();
    create.mutate({ name, phone }, { onSuccess: () => (setName(""), setPhone("")) });
  };

  return (
    <div className="mx-auto max-w-xl space-y-4 p-6">
      <h1 className="text-2xl font-semibold">Drivers</h1>

      <form onSubmit={submit} className="flex gap-2">
        <input value={name} onChange={(e) => setName(e.target.value)} placeholder="Name" className="flex-1 rounded border px-3 py-2" />
        <input value={phone} onChange={(e) => setPhone(e.target.value)} placeholder="Phone" className="flex-1 rounded border px-3 py-2" />
        <button disabled={!name.trim() || !phone.trim() || create.isPending} className="rounded bg-blue-600 px-4 text-white disabled:opacity-50">
          Add
        </button>
      </form>

      {roster.isPending && <p>Loading…</p>}
      {roster.isError && <p className="text-red-600">{normalizeError(roster.error, "Drivers couldn't be loaded.")}</p>}
      {roster.data?.length === 0 && <p className="text-slate-500">No drivers yet.</p>}

      <ul className="divide-y rounded border">
        {roster.data?.map((d) => (
          <li key={d.id} className="flex items-center gap-3 p-3">
            <div className="flex-1">
              <div className="font-medium">{d.name}</div>
              <div className="text-sm text-slate-500">{d.phone}</div>
            </div>
            <button onClick={() => toggleStatus(d)} className={`rounded px-2 py-1 text-sm ${d.status === "active" ? "bg-green-100 text-green-800" : "bg-slate-200 text-slate-600"}`}>
              {d.status}
            </button>
            <button onClick={() => remove.mutate(d)} className="text-sm text-red-600">
              Delete
            </button>
          </li>
        ))}
      </ul>
    </div>
  );
}

export default DriversPage;
export { DriversPage };
