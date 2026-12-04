import LeanVerify.Invariants
namespace LeanVerify
theorem qsui_pqc_placeholder_fail_closed (s p m : List Nat) :
    verifySuiPqcProof s p m = false := by
  rfl

theorem qsui_mint_never_exceeds_cap (st st' : QuantumSuiState) (amt : Nat) (pqcFlag : Bool)
    (hMint : mintQsui st amt = some (st', pqcFlag)) :
    qsuiUnderHardCap st' /\ pqcFlag = false := by
  unfold mintQsui at hMint
  split at hMint
  · injection hMint with hEq
    have hSt := congrArg Prod.fst hEq
    have hFl := congrArg Prod.snd hEq
    dsimp only at hSt hFl
    subst hSt
    unfold qsuiUnderHardCap
    dsimp only
    rename_i hCap
    exact ⟨hCap, hFl.symm⟩
  · contradiction
end LeanVerify
