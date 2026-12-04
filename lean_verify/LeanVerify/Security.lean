import LeanVerify.Invariants
namespace LeanVerify
theorem rebalancr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rebalancrMint st amt val = none := by
  simp [rebalancrMint, hLock]

theorem rebalancr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rebalancrUnitCostWei) : rebalancrMint st amt val = none := by
  unfold rebalancrMint
  simp [Nat.not_le_of_lt hUnder]

theorem rebalancr_zero_owner_rejected (st : ContractState) :
    rebalancrAcceptOwner st 0 = none := by
  simp [rebalancrAcceptOwner]
end LeanVerify
