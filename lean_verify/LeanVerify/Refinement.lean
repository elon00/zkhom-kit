import LeanVerify.Correctness
namespace LeanVerify
def zkhom_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkhom_kitMint zkhom_kitInit 2 (2 * zkhom_kitUnitCostWei)).isSome = true := by decide
example : zkhom_kitMint { zkhom_kitInit with locked := 2 } 1 zkhom_kitUnitCostWei = none := by decide
example : zkhom_kitAcceptOwner zkhom_kitInit 0 = none := by decide
end LeanVerify
