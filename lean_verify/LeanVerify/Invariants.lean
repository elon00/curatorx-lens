import LeanVerify.Transitions
namespace LeanVerify
def curatorx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= curatorx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
