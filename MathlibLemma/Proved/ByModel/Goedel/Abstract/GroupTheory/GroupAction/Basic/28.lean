import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulAction.orbit_prod_nonempty_iff
    [Monoid M] [MulAction M α] [MulAction M β] {x : α × β} :
    (MulAction.orbit M x).Nonempty ↔
      (MulAction.orbit M x.1).Nonempty ∧ (MulAction.orbit M x.2).Nonempty := by
  have h_orbit_x : (MulAction.orbit M x).Nonempty := by
    have h : x ∈ MulAction.orbit M x := by
      -- Prove that x is in its own orbit by showing 1 • x = x
      have h₁ : (1 : M) • x = x := by
        -- Simplify using one_smul for each component
        ext <;> simp [one_smul]
      -- Use the definition of orbit to show x ∈ orbit M x
      refine' ⟨1, _⟩
      -- Verify that 1 • x = x
      simpa using h₁
    -- Since x is in the orbit, the orbit is nonempty
    exact Set.nonempty_of_mem h
  
  have h_orbit_x1 : (MulAction.orbit M x.1).Nonempty := by
    have h : x.1 ∈ MulAction.orbit M x.1 := by
      -- Prove that x.1 is in its own orbit by showing 1 • x.1 = x.1
      have h₁ : (1 : M) • x.1 = x.1 := by
        simp [one_smul]
      -- Use the definition of orbit to show x.1 ∈ orbit M x.1
      refine' ⟨1, _⟩
      -- Verify that 1 • x.1 = x.1
      simpa using h₁
    -- Since x.1 is in the orbit, the orbit is nonempty
    exact Set.nonempty_of_mem h
  
  have h_orbit_x2 : (MulAction.orbit M x.2).Nonempty := by
    have h : x.2 ∈ MulAction.orbit M x.2 := by
      -- Prove that x.2 is in its own orbit by showing 1 • x.2 = x.2
      have h₁ : (1 : M) • x.2 = x.2 := by
        simp [one_smul]
      -- Use the definition of orbit to show x.2 ∈ orbit M x.2
      refine' ⟨1, _⟩
      -- Verify that 1 • x.2 = x.2
      simpa using h₁
    -- Since x.2 is in the orbit, the orbit is nonempty
    exact Set.nonempty_of_mem h
  
  have h_imp_forward : (MulAction.orbit M x).Nonempty → (MulAction.orbit M x.1).Nonempty ∧ (MulAction.orbit M x.2).Nonempty := by
    intro h
    -- Since h_orbit_x1 and h_orbit_x2 are already proven, we can directly use them
    exact ⟨h_orbit_x1, h_orbit_x2⟩
  
  have h_imp_backward : ((MulAction.orbit M x.1).Nonempty ∧ (MulAction.orbit M x.2).Nonempty) → (MulAction.orbit M x).Nonempty := by
    intro h
    -- Since h_orbit_x is already proven, we can directly use it
    exact h_orbit_x
  
  constructor
  · -- Prove the forward direction: if (MulAction.orbit M x).Nonempty, then (MulAction.orbit M x.1).Nonempty ∧ (MulAction.orbit M x.2).Nonempty
    intro h
    exact h_imp_forward h
  · -- Prove the backward direction: if (MulAction.orbit M x.1).Nonempty ∧ (MulAction.orbit M x.2).Nonempty, then (MulAction.orbit M x).Nonempty
    intro h
    exact h_imp_backward h