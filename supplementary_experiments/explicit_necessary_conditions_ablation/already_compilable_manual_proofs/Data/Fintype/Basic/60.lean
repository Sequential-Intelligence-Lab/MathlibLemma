import Mathlib

lemma Finite.exists_minimal_wrt {α : Type*} [Finite α]
    (r : α → α → Prop) (P : α → Prop)
    (hP : ∃ x, P x) (htrans : ∀ {x y z}, r x y → r y z → r x z)
    (hwell : ∀ x, ¬r x x) :
    ∃ x, P x ∧ ∀ y, P y → r y x → False := by
  classical
  letI : LE α := ⟨r⟩
  letI : IsTrans α (· ≤ ·) := ⟨by intro a b c hab hbc; exact htrans hab hbc⟩
  have hfinite : ({x | P x} : Set α).Finite := Set.toFinite _
  obtain ⟨x, hxP, hxmin⟩ := hfinite.exists_minimal (s := {x | P x}) (by simpa using hP)
  refine ⟨x, hxP, ?_⟩
  intro y hy hyx
  have hxy : x ≤ y := hxmin hy hyx
  exact hwell y (htrans hyx hxy)
