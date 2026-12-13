import { lazy } from "react";
import { Route, Routes } from "react-router-dom";

// Only the roster route; no auth here.
const DriversPage = lazy(() => import("./pages/Drivers/Drivers"));

export const DriversRoutes = () => (
  <Routes>
    <Route index element={<DriversPage />} />
  </Routes>
);

export default DriversRoutes;
