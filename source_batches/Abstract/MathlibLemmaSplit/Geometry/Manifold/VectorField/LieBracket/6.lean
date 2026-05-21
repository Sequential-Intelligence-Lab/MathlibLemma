import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]
variable {X : Type*} [TopologicalSpace X]
variable {Y : Type*} [TopologicalSpace Y]
variable {Z : Type*} [TopologicalSpace Z]

variable {ι : Type*}

/-! ## Basic filter / topology lemmas -/
lemma IsClosed.mem_of_tendsto_nhds {α : Type*} [TopologicalSpace α]
    {l : Filter β} {f : β → α} {x : α}
    (hf : Tendsto f l (𝓝 x)) {s : Set α} (hs : IsClosed s)
    (hfs : ∀ᶠ n in l, f n ∈ s) :
    x ∈ s := by
  sorry
