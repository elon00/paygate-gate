import LeanVerify.Transitions
namespace LeanVerify
def paygate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= paygate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
