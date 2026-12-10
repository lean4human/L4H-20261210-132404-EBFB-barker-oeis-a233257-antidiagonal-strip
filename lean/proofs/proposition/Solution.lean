-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233257Strip

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233257Count_eq (n : ℕ) :
    hardinA233257Count n = HardinA233257Strip.a n := by
  classical
  unfold hardinA233257Count HardinA233257Strip.a
  apply congrArg Finset.card
  ext A
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, hardinA233257Legal,
    hardinA233257Normal, HardinA233257Strip.Legal, HardinA233175PairStrip.normal]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, hardinA233257Count_eq] using
    HardinA233257Strip.result
