import * as React from "react";
import { cva, type VariantProps } from "class-variance-authority";

import { cn } from "@/lib/utils";

// Under reduced motion the ring slows down rather than stopping, so it still reads as busy.
const spinnerVariants = cva("rounded-full animate-spin motion-reduce:[animation-duration:2s]", {
  variants: {
    size: {
      xs: "w-3 h-3 border-[1.5px]",
      sm: "w-4 h-4 border-2",
      md: "w-8 h-8 border-4",
      lg: "w-12 h-12 border-4"
    },
    // `current` follows the text color, for a spinner on a filled button.
    tone: {
      primary: "border-slate-300 border-t-blue-600",
      current: "border-current/25 border-t-current"
    }
  },
  defaultVariants: { size: "md", tone: "primary" }
});

export interface SpinnerProps
  extends React.HTMLAttributes<HTMLDivElement>, VariantProps<typeof spinnerVariants> {}

function Spinner({ className, size, tone, ...props }: SpinnerProps) {
  return (
    <div
      role="status"
      aria-label="Loading"
      className={cn(spinnerVariants({ size, tone }), className)}
      {...props}
    />
  );
}

export { Spinner, spinnerVariants };
