import LeanVerify.Invariants
namespace LeanVerify
theorem beacon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : beaconMint st amt val = none := by
  simp [beaconMint, hLock]

theorem beacon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * beaconUnitCostWei) : beaconMint st amt val = none := by
  unfold beaconMint
  simp [Nat.not_le_of_lt hUnder]

theorem beacon_zero_owner_rejected (st : ContractState) :
    beaconAcceptOwner st 0 = none := by
  simp [beaconAcceptOwner]
end LeanVerify
