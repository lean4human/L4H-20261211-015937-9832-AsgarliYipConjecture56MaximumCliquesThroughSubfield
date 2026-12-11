import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) [Fact p.Prime], p ≠ 2 →
    ∀ d r t : ℕ,
      0 < d → 0 < r → Even r → 0 < t →
      (2 * d ∣ p ^ t + 1) →
      (∀ s : ℕ, 0 < s → (2 * d ∣ p ^ s + 1) → t ≤ s) →
      (2 * d ∣ p ^ (2 * r * t) - 1) →
      let F := GaloisField p (2 * r * t)
      ∀ g : F, IsPrimitiveRoot g (p ^ (2 * r * t) - 1) →
        ∀ I : Finset ℕ, I ⊆ Finset.range (2 * d) → I.card = d → 0 ∈ I →
          I ≠ (Finset.range d).image (fun j => 2 * j) →
          let isClique := fun A : Finset F =>
            ∀ x ∈ A, ∀ y ∈ A, x ≠ y →
              ∃ j ∈ I, ∃ k : ℕ, x - y = g ^ (j + (2 * d) * k)
          let isMaximumClique := fun A : Finset F =>
            isClique A ∧ A.card = p ^ (r * t)
          let containsSubfield := fun A : Finset F =>
            ∀ x : F, x ^ (p ^ t) = x → x ∈ A
          (∃ A : Finset F, isMaximumClique A) →
          (∀ A : Finset F, isClique A → A.card ≤ p ^ (r * t)) →
          ∃ A B : Finset F, A ≠ B ∧
            ∀ C : Finset F,
              (isMaximumClique C ∧ containsSubfield C) ↔ (C = A ∨ C = B)
