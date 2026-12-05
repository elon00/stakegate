import LeanVerify.Invariants
namespace LeanVerify
theorem stakegate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stakegateMint st amt val = none := by
  simp [stakegateMint, hLock]

theorem stakegate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stakegateUnitCostWei) : stakegateMint st amt val = none := by
  unfold stakegateMint
  simp [Nat.not_le_of_lt hUnder]

theorem stakegate_zero_owner_rejected (st : ContractState) :
    stakegateAcceptOwner st 0 = none := by
  simp [stakegateAcceptOwner]
end LeanVerify
