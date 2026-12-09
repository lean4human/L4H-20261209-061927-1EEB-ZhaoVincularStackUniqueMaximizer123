import Target

/-- At length two both input letters are pushed and then popped.
The map reverses the two orders, giving each output exactly one preimage. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro conjecture
  have maximizer := conjecture 2 (by decide)
  have otherPerm : Zhao419.isPerm 2 [2, 1] := by decide
  have otherDistinct : [2, 1] ≠ Zhao419.candidate 2 := by decide
  have smaller := maximizer.2 [2, 1] otherPerm otherDistinct
  have otherSize : Zhao419.fiberSize 2 [2, 1] = 1 := by decide +kernel
  have candidateSize : Zhao419.fiberSize 2 (Zhao419.candidate 2) = 1 := by decide +kernel
  rw [otherSize, candidateSize] at smaller
  exact (Nat.lt_irrefl 1) smaller
