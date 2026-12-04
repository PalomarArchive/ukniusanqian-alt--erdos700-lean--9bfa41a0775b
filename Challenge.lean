module

public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Data.Set.Finite.Basic

/-!
# Challenge: Erdős Problem 700, part (b)

Let `f(n) = min_{1 < k ≤ n/2} gcd(n, C(n, k))`. Erdős and Szekeres (*Some number theoretic problems
on binomial coefficients*, Austral. Math. Soc. Gaz. 5 (1978), 97–99; see
https://www.erdosproblems.com/700) asked whether there are infinitely many composite `n` with
`f(n) > n ^ (1/2)`. The answer is yes.

The definition `Erdos700.f` and the statement `Erdos700.erdos_700.parts.ii` below are exactly
those of google-deepmind/formal-conjectures (`FormalConjectures/ErdosProblems/700.lean`). There
`f(n) > n ^ (1/2)` is written as `(f n) ^ 2 > n`. This file imports only Mathlib.
-/

@[expose] public section

namespace Erdos700

/-- `f n = min_{1 < k ≤ n/2} gcd(n, C(n,k))`. (The infimum is `0` when the range is empty, i.e.
`n < 4`.) -/
noncomputable def f (n : ℕ) : ℕ :=
  sInf {m | ∃ k, 1 < k ∧ k ≤ n / 2 ∧ m = Nat.gcd n (n.choose k)}

/-- Erdős Problem 700, part (b): there are infinitely many composite `n` with `f(n) > n ^ (1/2)`,
where `f(n) = min_{1 < k ≤ n/2} gcd(n, C(n, k))`. -/
theorem erdos_700.parts.ii :
    {n : ℕ | ¬ n.Prime ∧ 1 < n ∧ (f n) ^ 2 > n}.Infinite := by
  sorry

end Erdos700
