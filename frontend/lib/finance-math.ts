/** The sums behind the lesson visuals. Rates are yearly percentages, e.g. 7 for 7%. */

/** A lump sum after some years, with interest added `timesPerYear` times a year. */
export function lumpSum(amount: number, rate: number, years: number, timesPerYear = 1) {
  return amount * Math.pow(1 + rate / 100 / timesPerYear, timesPerYear * years);
}

/** The same lump sum when interest is never added back. */
export function simpleInterest(amount: number, rate: number, years: number) {
  return amount * (1 + (rate / 100) * years);
}

/** Money paid in at the start of every month, growing monthly. */
export function monthlySavings(monthly: number, rate: number, months: number) {
  const r = rate / 100 / 12;
  if (r === 0) return monthly * months;
  return monthly * ((Math.pow(1 + r, months) - 1) / r) * (1 + r);
}

/** A bank recurring deposit: monthly instalments, interest added every quarter. */
export function recurringDeposit(monthly: number, rate: number, months: number) {
  let total = 0;
  for (let left = months; left > 0; left--) total += lumpSum(monthly, rate, left / 12, 4);
  return total;
}

/** What to put aside each month to reach a goal. */
export function monthlyForGoal(goal: number, rate: number, months: number) {
  return goal / monthlySavings(1, rate, months);
}

/** The yearly return left after tax on the interest. */
export function afterTax(rate: number, taxRate: number) {
  return rate * (1 - taxRate / 100);
}

/** The yearly return left after prices have risen too. */
export function realReturn(rate: number, inflation: number) {
  return ((1 + rate / 100) / (1 + inflation / 100) - 1) * 100;
}
