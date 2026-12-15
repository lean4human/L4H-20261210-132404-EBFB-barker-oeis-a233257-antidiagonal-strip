-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233257Strip

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233257Count_eq (n : ℕ) :
    hardinA233257Count n = HardinA233257Strip.a n := by
  classical
  unfold hardinA233257Count HardinA233257Strip.a
  apply congrArg Finset.card
  apply Finset.ext
  intro A
  have hnormal : hardinA233257Normal A ↔ HardinA233175PairStrip.normal A := by
    unfold hardinA233257Normal HardinA233175PairStrip.normal
    exact Iff.rfl
  have hlegal : hardinA233257Legal A ↔ HardinA233257Strip.Legal A := by
    unfold hardinA233257Legal HardinA233257Strip.Legal
    exact and_congr Iff.rfl (and_congr Iff.rfl hnormal)
  constructor
  · intro h
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ A, hlegal.mp (Finset.mem_filter.mp h).2⟩
  · intro h
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ A, hlegal.mpr (Finset.mem_filter.mp h).2⟩

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, hardinA233257Count_eq] using
    HardinA233257Strip.result
