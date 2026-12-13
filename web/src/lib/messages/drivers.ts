// User-facing messages for the drivers page.
export const Drivers = {
  List: {
    // Use when: a driver's status change fails.
    UPDATE_FAILED: { message: "Unable to update driver.", type: "error" },

    // Use when: a driver is deleted.
    REMOVED: { message: "Driver removed.", type: "success" },

    // Use when: a driver's deletion fails.
    REMOVE_FAILED: { message: "Unable to remove driver.", type: "error" },

    // Use when: a driver is added.
    ADDED: { message: "Driver added.", type: "success" },

    // Use when: adding a driver fails.
    SAVE_FAILED: { message: "Unable to save driver.", type: "error" }
  }
} as const;
