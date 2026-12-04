import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_governance_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_governance_engineMint qmoosa_governance_engineInit 2 (2 * qmoosa_governance_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_governance_engineMint { qmoosa_governance_engineInit with locked := 2 } 1 qmoosa_governance_engineUnitCostWei = none := by decide
example : qmoosa_governance_engineAcceptOwner qmoosa_governance_engineInit 0 = none := by decide
end LeanVerify
