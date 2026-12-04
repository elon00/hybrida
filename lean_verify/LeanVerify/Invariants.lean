import LeanVerify.Transitions
namespace LeanVerify
def hybridaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hybridaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
