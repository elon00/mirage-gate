-- Grounded in mirage-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mirage_gateUnitCostWei : Nat := 100000
def mirage_gateMaxCap : Nat := 10000
def mirage_gateDecimals : Nat := 18
inductive MirageGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
