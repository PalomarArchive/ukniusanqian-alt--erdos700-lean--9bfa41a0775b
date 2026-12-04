# Erdős Problem 700, part (b) — Lean 4 proof

**Problem.** [erdosproblems.com/700](https://www.erdosproblems.com/700) (Erdős–Szekeres, 1978).
Let $f(n) = \min_{1 < k \le n/2} \gcd\bigl(n, \binom{n}{k}\bigr)$. Part (b) asks whether
$f(n) > n^{1/2}$ for infinitely many composite $n$.

**Answer: yes.** This repository contains a complete, `sorry`-free Lean 4 / Mathlib proof, in the
exact statement used by
[google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/700.lean):

```lean
noncomputable def f (n : ℕ) : ℕ :=
  sInf {m | ∃ k, 1 < k ∧ k ≤ n / 2 ∧ m = Nat.gcd n (n.choose k)}

theorem erdos_700.parts.ii :
    {n : ℕ | ¬ n.Prime ∧ 1 < n ∧ (f n) ^ 2 > n}.Infinite
```

## The proof

It follows the elementary argument of A. Tresmontant
([submission](https://erdosproblemaday.com/submission/yzwb6a)).

1. **Key lemma** (`Erdos700Proof.gcd_bound`, files `Erdos700/Lucas.lean`, `Erdos700/Gcd.lean`).
   Let $p < q < r$ be primes with $q - p < r - q$ and $2(r - p)^2 < p$, and $n = pqr$. Then
   $\gcd(n, \binom{n}{k}) \ge pq$ for every $0 < k \le n/2$.
   If two of the primes, say $s$ and $t$, both fail to divide $\binom{n}{k}$, then Lucas's
   theorem gives $k = stj$ with $0 < j \le u/2$ ($u$ the third prime), $s \nmid \binom{tu}{tj}$
   and $t \nmid \binom{su}{sj}$. For each of the three pairs, the two lowest base-$s$ and
   base-$t$ digit conditions contradict each other (`case_pq`, `case_pr`, `case_qr`).
2. **Existence** (`Erdos700Proof.exists_triple`, file `Erdos700/Primes.lean`). For every $B$ there
   is such a triple with $p > B$. Mathlib's bound $2^n \le (n + 1)\operatorname{lcm}(1, \dots, n)$
   gives $2^n \le (n + 1) n^{\pi(n)}$. With $X = 2^a$, the pigeonhole principle gives a block of
   length $X$ above $2X^2$ and below $X^4$ that contains at least $a + 2$ primes. If no three of
   them had increasing gaps, two of them would differ by at least $2^a = X$
   (`spread_of_no_triple`).
3. **Conclusion** (`Erdos700/Main.lean`). $f(n) \ge pq$ and $pq > r$, so $f(n)^2 > n$; and $n$ is
   composite and unbounded.

## Layout (Palomar)

| file | content |
| --- | --- |
| `Challenge.lean` | the statement with `sorry`; imports only Mathlib |
| `Solution.lean` | the same statement, proved from `Erdos700` |
| `Erdos700/` | the proof (namespace `Erdos700Proof`) |
| `comparator.json` | comparator configuration |
| `formalization.yaml` | metadata |

## Checking

```sh
lake exe cache get
lake build
lake env lean check/Axioms.lean   # [propext, Classical.choice, Quot.sound]
```

Lean `v4.35.0`, Mathlib `v4.35.0`.

## Use of AI

The proof and this text were written by Claude Fable 5.2 in Claude Code. The proof is checked by
Lean. No human has reviewed the proof text.

## License

Apache-2.0. The statement and the definition of `f` are copied from
google-deepmind/formal-conjectures (Apache-2.0).
