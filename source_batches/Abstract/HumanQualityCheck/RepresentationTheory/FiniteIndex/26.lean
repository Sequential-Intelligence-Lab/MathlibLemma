import Mathlib

open scoped BigOperators
open CategoryTheory

universe u

-- 27. `resIndAdjunction` counit is an isomorphism for index-one subgroups.
lemma resIndAdjunction_counit_isIso_of_index_one
    {k G : Type u} [CommRing k] [Group G]
    (S : Subgroup G) [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (h : Subgroup.index S = 1) :
    ∀ A : Rep k ↥S, IsIso ((Rep.resIndAdjunction k S).counit.app A) := by
  classical
  have hS : S = ⊤ := (Subgroup.index_eq_one (H := S)).1 h
  subst hS
  intro A
  let e : (↥(⊤ : Subgroup G)) ≃* G :=
    { toFun := fun x => x.1
      invFun := fun g => (⟨g, by trivial⟩ : (↥(⊤ : Subgroup G)))
      left_inv := by
        intro x
        ext
        rfl
      right_inv := by
        intro g
        rfl
      map_mul' := by
        intro x y
        rfl }
  have he : (e.toMonoidHom) = (⊤ : Subgroup G).subtype := by
    apply MonoidHom.ext
    intro x
    rfl
  haveI : (Action.res (V := ModuleCat k) ((⊤ : Subgroup G).subtype)).IsEquivalence := by
    simpa [he] using (Action.resEquiv (V := ModuleCat k) e).isEquivalence_functor
  infer_instance
