import LeanVerify.Transitions
namespace LeanVerify
def feynmanSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= feynmanMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
