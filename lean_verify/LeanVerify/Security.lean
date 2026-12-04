import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_governance_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_governance_engineMint st amt val = none := by
  simp [qmoosa_governance_engineMint, hLock]

theorem qmoosa_governance_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_governance_engineUnitCostWei) : qmoosa_governance_engineMint st amt val = none := by
  unfold qmoosa_governance_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_governance_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_governance_engineAcceptOwner st 0 = none := by
  simp [qmoosa_governance_engineAcceptOwner]
end LeanVerify
