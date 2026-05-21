import Mathlib

theorem HasFDerivAt.comp_const_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : F} {f : G → E} {x : G}
    {f' : G →L[𝕜] E} :
    HasFDerivAt f f' x →
    HasFDerivAt (fun y : G => (fun _ : F => c) (f y)) (0 : G →L[𝕜] F) x := by
  sorry
