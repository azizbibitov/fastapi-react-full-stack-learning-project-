import React, { Suspense } from "react";
import ReactDOM from "react-dom/client";
import { QueryClientProvider } from "@tanstack/react-query";
import { RouterProvider, createBrowserRouter } from "react-router-dom";
import "./index.css";
import { APP_QUERY_DEFAULTS, createQueryClient } from "./lib/queryClient";
import { Toaster } from "./components/ui/sonner";
import { PageFallback } from "./components/ui/page-fallback";
import { DriversRoutes } from "./features/Drivers";

// The Suspense boundary for the lazy feature routes sits here: this app has no `<App>`.
const queryClient = createQueryClient(APP_QUERY_DEFAULTS);

const router = createBrowserRouter([
  {
    path: "*",
    element: (
      <>
        <Toaster richColors closeButton />
        <Suspense fallback={<PageFallback className="h-screen" />}>
          <DriversRoutes />
        </Suspense>
      </>
    )
  }
]);

ReactDOM.createRoot(document.getElementById("root") as HTMLElement).render(
  <React.StrictMode>
    <QueryClientProvider client={queryClient}>
      <RouterProvider router={router} />
    </QueryClientProvider>
  </React.StrictMode>
);
