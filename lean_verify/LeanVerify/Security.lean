import LeanVerify.Invariants
namespace LeanVerify
theorem clearing_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : clearingMint st amt val = none := by
  simp [clearingMint, hLock]

theorem clearing_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * clearingUnitCostWei) : clearingMint st amt val = none := by
  unfold clearingMint
  simp [Nat.not_le_of_lt hUnder]

theorem clearing_zero_owner_rejected (st : ContractState) :
    clearingAcceptOwner st 0 = none := by
  simp [clearingAcceptOwner]
end LeanVerify
