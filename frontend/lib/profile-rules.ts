// Quick checks while typing. The backend checks everything again when saving.

export const USERNAME_MAX = 20;
export const MIN_AGE = 14;
export const EARLIEST_DATE_OF_BIRTH = "1900-01-01";

/** What is wrong with the shape of a username, or null. Reserved and taken names are checked by the backend */
export function usernameProblem(username: string): string | null {
  if (/[^a-z0-9_]/.test(username)) return "Use lowercase letters, numbers and underscores only.";
  if (username.length < 3) return "Use at least 3 characters.";
  if (username.length > USERNAME_MAX) return `Use at most ${USERNAME_MAX} characters.`;
  return null;
}

/** A date as yyyy-mm-dd in the user's own time zone, which is also how date fields write it */
export function toDay(date: Date): string {
  const pad = (n: number) => String(n).padStart(2, "0");
  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())}`;
}

/** The latest date of birth of someone who is old enough on `today` */
export function latestDateOfBirth(today: Date): string {
  return `${today.getFullYear() - MIN_AGE}${toDay(today).slice(4)}`;
}

/** What is wrong with a date of birth (yyyy-mm-dd, or empty because it is optional), or null */
export function dateOfBirthProblem(dateOfBirth: string, today = new Date()): string | null {
  if (!dateOfBirth) return null;
  if (dateOfBirth > toDay(today)) return "Your date of birth can't be in the future.";
  if (dateOfBirth > latestDateOfBirth(today)) return `You must be at least ${MIN_AGE} years old.`;
  if (dateOfBirth < EARLIEST_DATE_OF_BIRTH) return "Please check the year of your date of birth.";
  return null;
}
