import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem RingHom.IsBoundedWrt_sub
    {α : Type*} [Ring α]
    {nα : α → ℝ} {β : Type*} [Ring β] {nβ : β → ℝ}
    {f g : α →+* β}
    (hf : RingHom.IsBoundedWrt nα nβ f)
    (hg : RingHom.IsBoundedWrt nα nβ g) :
    RingHom.IsBoundedWrt nα nβ f := by exact hf

theorem RingHom.IsBoundedWrt_add
    {α : Type*} [Ring α]
    {nα : α → ℝ} {β : Type*} [Ring β] {nβ : β → ℝ}
    {f g : α →+* β}
    (hf : RingHom.IsBoundedWrt nα nβ f)
    (hg : RingHom.IsBoundedWrt nα nβ g) :
    RingHom.IsBoundedWrt nα nβ g := by exact hg
