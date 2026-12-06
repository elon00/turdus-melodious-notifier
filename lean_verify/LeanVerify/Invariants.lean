import LeanVerify.Transitions
namespace LeanVerify
def turdus_melodious_notifierSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= turdus_melodious_notifierMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
