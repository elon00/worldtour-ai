import LeanVerify.Invariants
namespace LeanVerify
theorem worldtour_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : worldtour_aiMint st amt val = none := by
  simp [worldtour_aiMint, hLock]

theorem worldtour_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * worldtour_aiUnitCostWei) : worldtour_aiMint st amt val = none := by
  unfold worldtour_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem worldtour_ai_zero_owner_rejected (st : ContractState) :
    worldtour_aiAcceptOwner st 0 = none := by
  simp [worldtour_aiAcceptOwner]
end LeanVerify
