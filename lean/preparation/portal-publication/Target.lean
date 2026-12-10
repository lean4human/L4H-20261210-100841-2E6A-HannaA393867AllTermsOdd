import Mathlib

open PowerSeries

noncomputable def a393867Prime (n : ℕ) : ℕ :=
  Nat.nth Nat.Prime (n - 1)

def a393867IsGeneratingSeries (F : PowerSeries ℤ) : Prop :=
  constantCoeff F = 1 ∧
    ∀ n : ℕ, 1 ≤ n →
      coeff n (F ^ a393867Prime n) =
        (a393867Prime n : ℤ) * coeff (n - 1) (F ^ a393867Prime n)

noncomputable def a393867Term (F : PowerSeries ℤ) (n : ℕ) : ℤ :=
  coeff (n - 1) (PowerSeries.derivative (R := ℤ) F * invOfUnit F 1)

def wishpool_target_prop : Prop :=
  (∃! F : PowerSeries ℤ, a393867IsGeneratingSeries F) ∧
    ∀ (F : PowerSeries ℤ), a393867IsGeneratingSeries F →
      ∀ n : ℕ, 1 ≤ n → Odd (a393867Term F n)
