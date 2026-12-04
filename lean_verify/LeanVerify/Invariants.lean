import LeanVerify.Transitions
namespace LeanVerify
def assetxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= assetxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
