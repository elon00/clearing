import LeanVerify.Transitions
namespace LeanVerify
def clearingSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= clearingMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
