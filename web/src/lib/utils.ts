import { type ClassValue, clsx } from "clsx";
import { twMerge } from "tailwind-merge";

// Join class names, later Tailwind classes win.
export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}
