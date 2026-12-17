import Mathlib

open scoped ArithmeticFunction.omega

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    ∀ X : ℕ, ∃ x : ℕ, 3 ≤ x ∧ X ≤ x ∧
      ∃ start len : ℕ, 0 < len ∧ x ≤ start ∧ start + len ≤ 2 * x + 1 ∧
        (Real.log (x : ℝ)) ^ k ≤ (len : ℝ) ∧
        ∀ n : ℕ, start ≤ n → n < start + len →
          Real.log (Real.log (n : ℝ)) < (ω n : ℝ)
