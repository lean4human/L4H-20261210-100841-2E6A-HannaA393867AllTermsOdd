-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Parity.PrimePowerShiftLogDerivativeOdd

open D5.S1.Recurrence.Parity.PrimePowerShiftLogDerivative

theorem wishpool_solution : wishpool_target_prop := by
  have hgen : a393867IsGeneratingSeries generatingSeries := generating_equation
  have hident (F : PowerSeries ℤ) (hF : a393867IsGeneratingSeries F) :
      F = generatingSeries := by
    rcases hF with ⟨h0, heq⟩
    exact generating_unique F h0 heq
  refine ⟨⟨generatingSeries, hgen, hident⟩, ?_⟩
  intro F hF n hn
  rw [hident F hF]
  exact D5.S1.Recurrence.Parity.PrimePowerShiftLogDerivativeOdd.a393867_odd n hn
