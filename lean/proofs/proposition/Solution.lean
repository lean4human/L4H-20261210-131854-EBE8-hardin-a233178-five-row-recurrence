-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.FiveRow.HardinA233178Recurrence

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233178_count_agrees (n : ℕ) :
    hardinA233178Count n = HardinA233178Literal.a n := by
  unfold hardinA233178Count HardinA233178Literal.a
  apply congrArg Finset.card
  apply Finset.ext
  intro x
  simp only [Finset.mem_filter] <;> exact Iff.rfl

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, hardinA233178_count_agrees] using
    HardinA233178Recurrence.result
