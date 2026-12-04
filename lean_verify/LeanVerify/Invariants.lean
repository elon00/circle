import LeanVerify.Transitions
namespace LeanVerify
def circleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= circleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
