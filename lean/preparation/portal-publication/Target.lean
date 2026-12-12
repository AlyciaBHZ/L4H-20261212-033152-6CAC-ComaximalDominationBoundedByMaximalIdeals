import Mathlib

universe u

/-- The upper-bound question for rings with infinitely many maximal ideals.
The existence of a dominating set within the bound is equivalent to the
same bound on the least cardinality of a dominating set. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type u) [CommRing R] [Nontrivial R],
    let MaxIdeals := {M : Ideal R // M.IsMaximal}
    let Vertex := {x : R // ¬ IsUnit x ∧ ∃ M : MaxIdeals, x ∉ M.1}
    Infinite MaxIdeals →
      ∃ D : Set Vertex,
        Cardinal.mk ↥D ≤ Cardinal.mk MaxIdeals ∧
          ∀ x : Vertex, x ∉ D →
            ∃ y ∈ D, x ≠ y ∧ Ideal.span ({x.1, y.1} : Set R) = ⊤
