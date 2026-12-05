-- Grounded in lienx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lienx_gateUnitCostWei : Nat := 100000
def lienx_gateMaxCap : Nat := 10000
def lienx_gateDecimals : Nat := 18
inductive LienxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
