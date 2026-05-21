import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.stabilizer_sUnion
    [Group G] [MulAction G α] (𝒮 : Set (Set α)) :
    MulAction.stabilizer G (⋃₀ 𝒮) =
      ⨅ s ∈ 𝒮, MulAction.stabilizer G s := by
  sorry

/-! ### Fixed points and set operations -/
