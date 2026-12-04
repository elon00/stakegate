import LeanVerify.Transitions
namespace LeanVerify
def stakegateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stakegateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
