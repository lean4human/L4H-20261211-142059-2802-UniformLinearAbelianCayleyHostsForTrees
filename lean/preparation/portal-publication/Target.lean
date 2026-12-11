import Mathlib

def wishpool_target_prop : Prop :=
  ∃ c : ℕ,
    ∀ (n : ℕ) (T : SimpleGraph (Fin n)), 0 < n → T.IsTree →
      ∃ (A : Type) (group : AddCommGroup A),
        letI : AddCommGroup A := group
        Finite A ∧ Nat.card A ≤ c * n ∧
          ∃ (S : Set A) (f : Fin n → A),
            0 ∉ S ∧
            (∀ s ∈ S, -s ∈ S) ∧
            Function.Injective f ∧
            (∀ u v : Fin n, u ≠ v → (T.Adj u v ↔ f u - f v ∈ S))
