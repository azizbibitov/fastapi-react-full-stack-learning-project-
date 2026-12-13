import React from "react";
import { Toaster as Sonner, toast } from "sonner";

const Toaster = ({ ...props }: React.ComponentProps<typeof Sonner>) => (
  <Sonner className="toaster group" {...props} />
);

export { Toaster, toast };
