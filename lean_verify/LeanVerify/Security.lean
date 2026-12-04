import LeanVerify.Invariants
namespace LeanVerify
theorem circle_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : circleMint st amt val = none := by
  simp [circleMint, hLock]

theorem circle_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * circleUnitCostWei) : circleMint st amt val = none := by
  unfold circleMint
  simp [Nat.not_le_of_lt hUnder]

theorem circle_zero_owner_rejected (st : ContractState) :
    circleAcceptOwner st 0 = none := by
  simp [circleAcceptOwner]
end LeanVerify
