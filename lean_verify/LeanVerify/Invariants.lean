import LeanVerify.Transitions
namespace LeanVerify
def beaconSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= beaconMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
