-- Grounded in rtgsclear-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rtgsclear_gateUnitCostWei : Nat := 100000
def rtgsclear_gateMaxCap : Nat := 10000
def rtgsclear_gateDecimals : Nat := 18
inductive RtgsclearGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
