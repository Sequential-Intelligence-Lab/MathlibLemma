import Mathlib

theorem Finset.max'_map_ofDual {α} [LinearOrder α] (s : Finset α) (hs : s.Nonempty) :
    (s.image (fun x : α => (OrderDual.ofDual x))).max' (by
      -- provide the required `Nonempty` instance for `max'`
      classical
      simpa using hs.image (fun x : α => (OrderDual.ofDual x))
    ) |>.unop = s.min' hs := by
  -- Placeholder proof
  sorry