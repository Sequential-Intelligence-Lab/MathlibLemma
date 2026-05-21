import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat



variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
theorem MulAction.injective_map_fixedPoints
    [Monoid M] [MulAction M α] [MulAction M β]
    (f : α → β) (hf : ∀ g a, f (g • a) = g • f a)
    (hinj : Function.Injective f) :
    Function.Injective
      (fun a : MulAction.fixedPoints M α =>
        (⟨f a.1,
          by
            intro g
            have ha : g • a.1 = a.1 := a.2 g
            calc
              g • f a.1 = f (g • a.1) := by
                symm
                exact hf g a.1
              _ = f a.1 := by
                simpa [ha]
        ⟩ : MulAction.fixedPoints M β)) := by
  intro a b h
  have h1 : f a.1 = f b.1 := by
    simpa using congr_arg Subtype.val h
  have h2 : a.1 = b.1 := by
    apply hinj
    all_goals try exact h1
  have h3 : a = b := by
    apply Subtype.ext
    exact h2
  exact h3