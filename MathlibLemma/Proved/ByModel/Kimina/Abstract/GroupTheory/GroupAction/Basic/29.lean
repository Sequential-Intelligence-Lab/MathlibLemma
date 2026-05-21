import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.fixedPoints_prod
    [Monoid M] [MulAction M α] [MulAction M β] :
    MulAction.fixedPoints M (α × β) =
      MulAction.fixedPoints M α ×ˢ MulAction.fixedPoints M β := by
  ext ⟨a, b⟩
  simp only [Set.mem_prod, Set.mem_setOf_eq]
  constructor
  · -- Assume ⟨a, b⟩ is a fixed point, prove a and b are fixed points
    intro h
    have h1 : ∀ m : M, m • a = a := by
      intro m
      have h2 := h m
      have eq1 : m • (a, b) = (m • a, m • b) := by
        simp
      rw [eq1] at h2
      exact congrArg Prod.fst h2
    have h2 : ∀ m : M, m • b = b := by
      intro m
      have h4 := h m
      have eq1 : m • (a, b) = (m • a, m • b) := by
        simp
      rw [eq1] at h4
      exact congrArg Prod.snd h4
    have ha : a ∈ MulAction.fixedPoints M α := by
      simpa using h1
    have hb : b ∈ MulAction.fixedPoints M β := by
      simpa using h2
    exact ⟨ha, hb⟩
  · -- Assume a and b are fixed points, prove ⟨a, b⟩ is a fixed point
    rintro ⟨ha, hb⟩
    intro m
    have h1 : m • a = a := by
      have h3 : a ∈ MulAction.fixedPoints M α := ha
      have h4 : ∀ m : M, m • a = a := by
        simpa using h3
      apply h4 m
    have h2 : m • b = b := by
      have h3 : b ∈ MulAction.fixedPoints M β := hb
      have h4 : ∀ m : M, m • b = b := by
        simpa using h3
      apply h4 m
    have h3 : m • (a, b) = (a, b) := by
      have eq1 : m • (a, b) = (m • a, m • b) := by
        simp
      rw [eq1]
      simp [h1, h2]
    simpa using h3