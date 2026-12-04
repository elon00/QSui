import LeanVerify.Correctness
namespace LeanVerify
def initSui : QuantumSuiState := { totalSupply := 0, maxHardCap := qsuiMaxHardCap, treasuryActive := true }
example : (mintQsui initSui 1000).isSome = true := by decide
example : (mintQsui initSui (qsuiMaxHardCap + 1)).isNone = true := by decide
example : verifySuiPqcProof [1] [2] [3] = false := by decide
end LeanVerify
