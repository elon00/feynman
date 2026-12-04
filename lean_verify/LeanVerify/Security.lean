import LeanVerify.Invariants
namespace LeanVerify
theorem feynman_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : feynmanMint st amt val = none := by
  simp [feynmanMint, hLock]

theorem feynman_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * feynmanUnitCostWei) : feynmanMint st amt val = none := by
  unfold feynmanMint
  simp [Nat.not_le_of_lt hUnder]

theorem feynman_zero_owner_rejected (st : ContractState) :
    feynmanAcceptOwner st 0 = none := by
  simp [feynmanAcceptOwner]
end LeanVerify
