import LeanVerify.Invariants
namespace LeanVerify
theorem kadem_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kademMint st amt val = none := by
  simp [kademMint, hLock]

theorem kadem_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kademUnitCostWei) : kademMint st amt val = none := by
  unfold kademMint
  simp [Nat.not_le_of_lt hUnder]

theorem kadem_zero_owner_rejected (st : ContractState) :
    kademAcceptOwner st 0 = none := by
  simp [kademAcceptOwner]
end LeanVerify
