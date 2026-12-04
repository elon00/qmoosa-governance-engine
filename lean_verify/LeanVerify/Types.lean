-- Grounded in qmoosa-governance-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_governance_engineUnitCostWei : Nat := 100000
def qmoosa_governance_engineMaxCap : Nat := 10000
def qmoosa_governance_engineDecimals : Nat := 18
inductive QmoosaGovernanceEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
