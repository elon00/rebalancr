import LeanVerify.Transitions
namespace LeanVerify
def rebalancrSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rebalancrMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
