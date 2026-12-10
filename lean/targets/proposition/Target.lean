import Mathlib

-- OEIS A227244, revision 54, Conjecture 2.
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    Nat.Prime 47 ∧
    (47 : ℤ) ∣ (((2 : ℤ) ^ (2 ^ (220 * n + 8)) + 1) *
      2 ^ (2 ^ (2 ^ (220 * n + 8))) - 1) ∧
    ∀ q : ℕ, Nat.Prime q →
      (q : ℤ) ∣ (((2 : ℤ) ^ (2 ^ (220 * n + 8)) + 1) *
        2 ^ (2 ^ (2 ^ (220 * n + 8))) - 1) → 47 ≤ q
