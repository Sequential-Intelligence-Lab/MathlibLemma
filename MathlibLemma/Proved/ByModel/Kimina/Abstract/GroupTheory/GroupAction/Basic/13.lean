import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.stabilizer_nontrivial_iff [Group G] [MulAction G α] {a : α} :
    Nontrivial (MulAction.stabilizer G a) ↔
      ∃ g : G, g ≠ 1 ∧ g • a = a := by
  constructor
  · -- Assume Nontrivial (MulAction.stabilizer G a), prove ∃ g : G, g ≠ 1 ∧ g • a = a
    intro h
    obtain ⟨x, y, hxy⟩ := h
    have hx1 : x.val • a = a := by
      have hx2 : x.val ∈ MulAction.stabilizer G a := by
        simpa using x.property
      exact hx2
    have hy1 : y.val • a = a := by
      have hy2 : y.val ∈ MulAction.stabilizer G a := by
        simpa using y.property
      exact hy2
    by_cases h3 : x.val = 1
    · -- If x.val = 1, then y.val ≠ 1
      have h4 : y.val ≠ 1 := by
        intro h5
        have h6 : x = y := by
          have h7 : x.val = y.val := by
            rw [show x.val = 1 by exact h3, h5]
          have h8 : x = y := by
            apply Subtype.ext
            exact h7
          exact h8
        exfalso
        exact hxy h6
      refine ⟨y.val, h4, hy1⟩
    · -- If x.val ≠ 1
      refine ⟨x.val, h3, hx1⟩
  · -- Assume ∃ g : G, g ≠ 1 ∧ g • a = a, prove Nontrivial (MulAction.stabilizer G a)
    rintro ⟨g, hg1, hga⟩
    have h1 : (1 : G) • a = a := by
      simp
    have h3 : (1 : G) ∈ MulAction.stabilizer G a := by
      simp [h1]
    have h4 : g ∈ MulAction.stabilizer G a := by
      simp [hga]
    have h5 : (1 : G) ≠ g := by
      intro h6
      apply hg1
      all_goals try tauto
    have h7 : (⟨1, h3⟩ : Subtype (fun x : G => x ∈ MulAction.stabilizer G a)) ≠
          (⟨g, h4⟩ : Subtype (fun x : G => x ∈ MulAction.stabilizer G a)) := by
      intro h8
      have h9 : (1 : G) = g := by
        exact Subtype.ext_iff.mp h8
      tauto
    exact ⟨⟨1, h3⟩, ⟨g, h4⟩, h7⟩