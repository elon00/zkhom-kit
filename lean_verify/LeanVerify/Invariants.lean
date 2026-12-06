import LeanVerify.Transitions
namespace LeanVerify
def zkhom_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkhom_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
