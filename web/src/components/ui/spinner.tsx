import * as React from "react";
import { cva, type VariantProps } from "class-variance-authority";

import { cn } from "@/lib/utils";

// Under reduced motion the ring slows down rather than stopping, so it still reads as busy.
const spinnerVariants = cva("rounded-full animate-spin border-slate-300 border-t-blue-600 motion-reduce:[animation-duration:2s]", {
  variants: {
    size: {
      sm: "w-4 h-4 border-2",
      md: "w-8 h-8 border-4"
    }
  },
  defaultVariants: { size: "md" }
});

export interface SpinnerProps
  extends React.HTMLAttributes<HTMLDivElement>, VariantProps<typeof spinnerVariants> {}

function Spinner({ className, size, ...props }: SpinnerProps) {
  return (
    <div
      role="status"
      aria-label="Loading"
      className={cn(spinnerVariants({ size }), className)}
      {...props}
    />
  );
}

export { Spinner };
