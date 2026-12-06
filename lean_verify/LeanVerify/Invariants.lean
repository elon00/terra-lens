import LeanVerify.Transitions
namespace LeanVerify
def terra_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= terra_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
