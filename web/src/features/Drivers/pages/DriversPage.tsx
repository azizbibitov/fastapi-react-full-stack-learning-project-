import { useState, type FormEvent } from "react";
import { useMutation, useQueryClient } from "@tanstack/react-query";
import { toast } from "sonner";
import { errorMessage } from "../../../lib/errors";
import { DRIVERS_KEY, createDriver, deleteDriver, setDriverStatus, useDrivers, type Driver } from "../api/drivers";

export default function DriversPage() {
  const client = useQueryClient();
  const drivers = useDrivers();
  // After any change, re-read the list from the server.
  const refresh = () => client.invalidateQueries({ queryKey: DRIVERS_KEY });

  const create = useMutation({
    mutationFn: createDriver,
    onSuccess: () => toast.success("Driver added."),
    onError: (error) => toast.error(errorMessage(error, "Unable to save driver.")),
    onSettled: refresh
  });
  const setStatus = useMutation({
    mutationFn: (driver: Driver) => setDriverStatus(driver.id, driver.status === "active" ? "inactive" : "active"),
    onSettled: refresh
  });
  const toggleStatus = (driver: Driver) => {
    const activating = driver.status !== "active";
    toast.promise(setStatus.mutateAsync(driver), {
      loading: `${activating ? "Activating" : "Deactivating"} ${driver.name}…`,
      success: `${driver.name} ${activating ? "activated" : "deactivated"}.`,
      error: (error) => errorMessage(error, "Unable to update driver.")
    });
  };
  const remove = useMutation({
    mutationFn: (driver: Driver) => deleteDriver(driver.id),
    onSuccess: () => toast.success("Driver removed."),
    onError: (error) => toast.error(errorMessage(error, "Unable to remove driver.")),
    onSettled: refresh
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

      {drivers.isPending && <p>Loading…</p>}
      {drivers.isError && <p className="text-red-600">{errorMessage(drivers.error, "Drivers couldn't be loaded.")}</p>}
      {drivers.data?.length === 0 && <p className="text-slate-500">No drivers yet.</p>}

      <ul className="divide-y rounded border">
        {drivers.data?.map((d) => (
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
