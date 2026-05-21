import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma FractionalOperation.tt_map_const {ι : Type*}
    (ω : FractionalOperation D m) (x : Fin m → ι → D) (c : D) :
    FractionalOperation.tt ω (fun i _ => c) =
      ω.map (fun g _ => g (fun _ => c)) := by
  sorry
