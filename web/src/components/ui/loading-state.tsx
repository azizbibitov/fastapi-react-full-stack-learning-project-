import * as React from "react";

import { cn } from "@/lib/utils";
import { Spinner } from "@/components/ui/spinner";

export interface LoadingStateProps {
  /** What is loading, e.g. "Loading drivers…". Shown under the spinner. */
  label?: React.ReactNode;
  /** `page` fills a route while its code or first data loads; `section` fills a panel or tab. */
  variant?: "page" | "section";
  className?: string;
}

/** A centered spinner and label for an area whose layout isn't known yet. */
function LoadingState({ label = "Loading…", variant = "section", className }: LoadingStateProps) {
  return (
    <div
      role="status"
      className={cn(
        "flex flex-col items-center justify-center text-center",
        variant === "page" ? "h-64" : "min-h-[120px] px-6 py-8",
        className
      )}
    >
      <div className="flex flex-col items-center gap-2.5">
        <Spinner size={variant === "page" ? "md" : "sm"} aria-hidden="true" />
        <p className="text-sm text-slate-500">{label}</p>
      </div>
    </div>
  );
}

export { LoadingState };
