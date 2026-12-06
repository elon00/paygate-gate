-- Grounded in paygate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def paygate_gateUnitCostWei : Nat := 100000
def paygate_gateMaxCap : Nat := 10000
def paygate_gateDecimals : Nat := 18
inductive PaygateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
