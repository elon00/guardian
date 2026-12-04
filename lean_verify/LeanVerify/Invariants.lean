import LeanVerify.Transitions
namespace LeanVerify
def guardianSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= guardianMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
