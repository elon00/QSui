import LeanVerify.Types
namespace LeanVerify
structure QuantumSuiState where
  totalSupply : Nat
  maxHardCap : Nat
  treasuryActive : Bool
  deriving Repr, DecidableEq

structure ConwaySuiState where
  generation : Nat
  activeCellsCount : Nat
  quantumEntangled : Bool
  deriving Repr, DecidableEq
end LeanVerify
