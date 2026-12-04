import LeanVerify.Invariants
namespace LeanVerify
theorem privx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : privxMint st amt val = none := by
  simp [privxMint, hLock]

theorem privx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * privxUnitCostWei) : privxMint st amt val = none := by
  unfold privxMint
  simp [Nat.not_le_of_lt hUnder]

theorem privx_zero_owner_rejected (st : ContractState) :
    privxAcceptOwner st 0 = none := by
  simp [privxAcceptOwner]
end LeanVerify
