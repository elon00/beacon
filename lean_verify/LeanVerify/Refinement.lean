import LeanVerify.Correctness
namespace LeanVerify
def beaconInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (beaconMint beaconInit 2 (2 * beaconUnitCostWei)).isSome = true := by decide
example : beaconMint { beaconInit with locked := 2 } 1 beaconUnitCostWei = none := by decide
example : beaconAcceptOwner beaconInit 0 = none := by decide
end LeanVerify
