import LeanVerify.Transitions
namespace LeanVerify
def filxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= filxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
