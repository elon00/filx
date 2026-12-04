import LeanVerify.Invariants
namespace LeanVerify
theorem filx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : filxMint st amt val = none := by
  simp [filxMint, hLock]

theorem filx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * filxUnitCostWei) : filxMint st amt val = none := by
  unfold filxMint
  simp [Nat.not_le_of_lt hUnder]

theorem filx_zero_owner_rejected (st : ContractState) :
    filxAcceptOwner st 0 = none := by
  simp [filxAcceptOwner]
end LeanVerify
