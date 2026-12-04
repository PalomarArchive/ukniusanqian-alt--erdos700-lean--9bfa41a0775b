module

public import Erdos700

/-!
# Solution

The proof lives in `Erdos700/` (namespace `Erdos700Proof`): `Lucas.lean` (digit conditions),
`Gcd.lean` (the gcd bound), `Primes.lean` (existence of the prime triples), `Main.lean`.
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
  exact Erdos700Proof.parts_ii

end Erdos700
