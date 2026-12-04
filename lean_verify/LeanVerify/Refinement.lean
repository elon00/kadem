import LeanVerify.Correctness
namespace LeanVerify
def kademInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kademMint kademInit 2 (2 * kademUnitCostWei)).isSome = true := by decide
example : kademMint { kademInit with locked := 2 } 1 kademUnitCostWei = none := by decide
example : kademAcceptOwner kademInit 0 = none := by decide
end LeanVerify
