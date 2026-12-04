import LeanVerify.Security
namespace LeanVerify
theorem conway_sui_gen_strictly_increases (c : ConwaySuiState) (cells : Nat) :
    (advanceSuiConway c cells).generation = c.generation + 1 := by
  rfl
end LeanVerify
