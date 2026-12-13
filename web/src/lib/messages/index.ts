// One file per feature area, all reached through `Messages`
// (`Messages.Drivers.List.REMOVE_FAILED`), never by importing a domain file directly.
import { Drivers } from "./drivers";

export const Messages = {
  Drivers
} as const;
