import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_erase_right {α β} [DecidableEq α] [DecidableEq β]
    (s : Finset α) (t : Finset β) (b : β) :
    s.disjSum (t.erase b) = (s.disjSum t).erase (.inr b) := by
  have h_main : s.disjSum (t.erase b) = (s.disjSum t).erase (.inr b) := by
    apply Finset.ext
    intro z
    simp only [Finset.mem_disjSum, Finset.mem_erase, Finset.mem_singleton]
    <;>
    (try cases z <;> simp_all [Option.inl, Option.inr]) <;>
    (try {
      by_cases h : b = b <;> simp_all
    }) <;>
    (try {
      by_cases h : b = b <;> simp_all [Option.inl, Option.inr]
      <;>
      (try { aesop })
      <;>
      (try { tauto })
    }) <;>
    (try {
      by_cases h : b = b <;> simp_all [Option.inl, Option.inr]
      <;>
      (try { aesop })
      <;>
      (try { tauto })
    }) <;>
    (try {
      aesop
    }) <;>
    (try {
      tauto
    })
    <;>
    (try {
      simp_all [Option.inl, Option.inr]
      <;>
      aesop
    })
    <;>
    (try {
      simp_all [Option.inl, Option.inr]
      <;>
      tauto
    })
  exact h_main