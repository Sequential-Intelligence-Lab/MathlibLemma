import Mathlib

/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/

-- We introduce a dummy `restrict` on `StrongDual` so the lemma typechecks.
namespace StrongDual

variable {𝕜 E : Type*} [RCLike 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]

/-- A placeholder restriction of a functional in the strong dual to a submodule. -/
noncomputable
def restrict (p : Submodule 𝕜 E) (f : StrongDual 𝕜 E) : StrongDual 𝕜 E :=
  f

end StrongDual

lemma StrongDual.restrict_norm_le {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (f : StrongDual 𝕜 E) :
    ‖StrongDual.restrict p f‖ ≤ ‖f‖ := by
  sorry