-- Grounded in beacon (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def beaconUnitCostWei : Nat := 100000
def beaconMaxCap : Nat := 10000
def beaconDecimals : Nat := 18
inductive BeaconErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
