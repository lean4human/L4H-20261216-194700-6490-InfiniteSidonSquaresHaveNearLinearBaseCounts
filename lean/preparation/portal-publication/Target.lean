import Mathlib

def wishpool_target_prop : Prop :=
  ∃ A : Set ℕ, A.Infinite ∧ 0 ∉ A ∧
    (∀ a b c d : ℕ, a ∈ A → b ∈ A → c ∈ A → d ∈ A →
      a ^ 2 + b ^ 2 = c ^ 2 + d ^ 2 →
        (a = c ∧ b = d) ∨ (a = d ∧ b = c)) ∧
    ∀ ε : ℝ, 0 < ε → ∃ N₀ : ℕ, 2 ≤ N₀ ∧
      ∀ N : ℕ, N₀ ≤ N →
        ∃ B : Finset ℕ, B ⊆ Finset.Icc 1 N ∧ (B : Set ℕ) ⊆ A ∧
          (N : ℝ) ^ (1 - ε) ≤ (B.card : ℝ)
