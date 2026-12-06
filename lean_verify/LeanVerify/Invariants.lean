import LeanVerify.Transitions
namespace LeanVerify
def worldtour_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= worldtour_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
