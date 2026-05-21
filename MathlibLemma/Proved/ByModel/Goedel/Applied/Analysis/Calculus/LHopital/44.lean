import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Tendsto.comp_nhdsWithin_nhdsWithin' 
    {α β γ : Type _} [TopologicalSpace α] [TopologicalSpace β] [TopologicalSpace γ]
    {s : Set α} {t : Set β} {a : α} {b : β}
    {f : α → β} {g : β → γ} {l : Filter γ}
    (hf : Filter.Tendsto f (nhds a) (nhdsWithin b t))
    (hg : Filter.Tendsto g (nhdsWithin b t) l) :
    Filter.Tendsto (fun x => g (f x)) (nhds a) l := by
  have h_main : Filter.Tendsto (fun x => g (f x)) (nhds a) l := by
    have h1 : Filter.Tendsto (fun x => g (f x)) (nhds a) l := hg.comp hf
    exact h1
  
  exact h_main