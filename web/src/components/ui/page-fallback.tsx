import { LoadingState } from "@/components/ui/loading-state";

//
/** Fills its parent (`h-full`). Pass `className="h-screen"` where there is no sized parent, such as the app root. */
export const PageFallback = ({ className = "h-full min-h-64" }: { className?: string }) => (
  <LoadingState variant="page" className={className} />
);
