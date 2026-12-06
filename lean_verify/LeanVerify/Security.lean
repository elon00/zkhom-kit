import LeanVerify.Invariants
namespace LeanVerify
theorem zkhom_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkhom_kitMint st amt val = none := by
  simp [zkhom_kitMint, hLock]

theorem zkhom_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkhom_kitUnitCostWei) : zkhom_kitMint st amt val = none := by
  unfold zkhom_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkhom_kit_zero_owner_rejected (st : ContractState) :
    zkhom_kitAcceptOwner st 0 = none := by
  simp [zkhom_kitAcceptOwner]
end LeanVerify
