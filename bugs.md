### AWP Bugs and Issues

#### 1. Database Operations
*   **Incorrect ID logging in `AddTask`**: In `pkg/database/operations.go`, the `AddTask` function logs `task.ID`. However, since `ID` is an autoincrementing primary key in SQLite, it is not set in the `TodoItem` struct before it's inserted. The log will likely show `0`.
    *   *Location*: `pkg/database/operations.go:93`
*   **Missing Context Parsing in `UpdateTask`**: While `AddTask` and `UpdateTask` handle `Contexts` in the database, the CLI import logic (see below) misses them.

#### 2. CLI Commands
*   **Import/Export Format Incompatibility**: 
    *   The `export` command (txt type) produces lines like `[ ] 2026-01-30: Task Title`.
    *   The `import` command expects dates in `DD.MM.YYYY:` format on a separate line and tasks starting with `-`.
    *   This means users cannot import a file they just exported as `.txt`.
    *   *Location*: `pkg/commands/export.go:47` and `pkg/commands/import.go:34`
*   **Partial Tag Parsing in Import**: The `HandleImportCommand` extracts projects from task text but forgets to extract contexts (`@context`). This results in contexts being left in the task title instead of being properly categorized.
    *   *Location*: `pkg/commands/import.go:50-59`
*   **Strict Date Format in Import**: The import logic uses a very specific regex `(\d{2})\.(\d{2})\.(\d{4}):`. If the colon is missing or the format is slightly different (e.g., using dashes), the date header is ignored.
    *   *Location*: `pkg/commands/import.go:34`

#### 3. TUI (Bubble Tea)
*   **Calendar Selection Overflow**: When navigating between months in the calendar view, there's a risk of `calendarSelectedDay` becoming invalid. For example, if you are on Jan 31st and move to February, the logic should ideally cap the selection to the last day of the new month (28th or 29th), but it might lead to inconsistent states depending on how the navigation keys are handled.
    *   *Location*: `pkg/ui/update.go:187-230`
*   **Search Input Logic**: In `pkg/ui/update.go`, when entering search mode, the search input is cleared (`m.searchInput.SetValue("")`). If a user wanted to refine an existing search, they have to re-type everything.

#### 4. General Inconsistencies
*   **Redundant Description**: When adding a task via CLI, the original text (including tags) is saved to the `Description` field, while the `Title` has tags removed. This is fine, but the TUI `AddMode` doesn't follow this exact same pattern (it takes separate Title and Description inputs).
