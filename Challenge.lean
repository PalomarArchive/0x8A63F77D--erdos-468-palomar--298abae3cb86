module

public import Mathlib.NumberTheory.Divisors
public import Mathlib.Data.Set.Card

public section

/-!
# Erdős problem 468, first question

For each positive integer `n`, list its divisors greater than 1 in increasing
order. Each nonempty initial segment ends at a divisor `c`.
Its sum includes `c`. At one integer, arbitrarily many distinct sums can
appear for the first time.

This is the exact type from Goldbach L-erdos-p468, with a statement placeholder.
The quantifiers include zero. Since `Nat.divisors 0` is empty but `2 ∣ 0`, we
have `D 0 = {0}`. This cannot exclude a positive sum. Applying the assertion
with `max k 2` forces a positive witness even for small `k`.
-/

/-- The number of new nonunit divisor prefix sums is unbounded. -/
theorem Conjectures.Erdos.P468 : (
letI := Classical.propDecidable;
let D (n : ℕ) : Set ℕ :=
  {s : ℕ | ∃ c : ℕ, 1 < c ∧ c ∣ n ∧
    s = (n.divisors.filter (fun d => 1 < d ∧ d ≤ c)).sum id};
∀ k : ℕ, ∃ n : ℕ, k ≤ Set.ncard {s : ℕ | s ∈ D n ∧ ∀ m : ℕ, m < n → s ∉ D m}
) := by
  sorry
