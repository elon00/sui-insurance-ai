-- Grounded in sui-insurance-ai (contracts/SuiInsuranceRegistry.sol, src/main.rs, src/sui_actuary_agent.py, tests/reality_check_harness.py)
namespace LeanVerify
def sui_insurance_aiUnitCostWei : Nat := 100000
def sui_insurance_aiMaxCap : Nat := 10000
def sui_insurance_aiDecimals : Nat := 9
inductive SuiInsuranceAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
