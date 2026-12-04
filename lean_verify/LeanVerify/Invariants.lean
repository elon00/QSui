import LeanVerify.Transitions
namespace LeanVerify
def qsuiUnderHardCap (st : QuantumSuiState) : Prop :=
  st.totalSupply <= st.maxHardCap
end LeanVerify
