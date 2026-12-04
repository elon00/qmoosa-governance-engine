import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_governance_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_governance_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
