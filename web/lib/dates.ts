const DAY_MS = 24 * 60 * 60 * 1000;

/** Fecha de hace `days` días respecto al momento actual. */
export function daysAgo(days: number): Date {
    return new Date(Date.now() - days * DAY_MS);
}
