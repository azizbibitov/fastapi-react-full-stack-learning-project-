import { MutationCache, QueryClient, type DefaultOptions } from "@tanstack/react-query";
import { toast } from "sonner";
import { normalizeError } from "@/lib/errors";

//

declare module "@tanstack/react-query" {
  interface Register {
    mutationMeta: {
      /** The caller reports the failure itself: inline, in a try/catch, or in `mutate`'s own onError. */
      errorHandled?: boolean;
    };
  }
}

/** The app's query defaults (main.tsx). */
export const APP_QUERY_DEFAULTS: DefaultOptions = {
  queries: {
    staleTime: 5 * 60 * 1000,
    refetchOnWindowFocus: false,
    refetchOnMount: "always"
  }
};

/** A failed save never goes unreported: one with no error handling of its own gets a toast. */
export function createQueryClient(defaultOptions?: DefaultOptions) {
  return new QueryClient({
    defaultOptions,
    mutationCache: new MutationCache({
      onError: (error, _variables, _context, mutation) => {
        if (mutation.options.onError || mutation.meta?.errorHandled) return;
        toast.error(normalizeError(error, "The request failed. Try again."));
      }
    })
  });
}
