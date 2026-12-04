import LeanVerify.Transitions
namespace LeanVerify
def privxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= privxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
