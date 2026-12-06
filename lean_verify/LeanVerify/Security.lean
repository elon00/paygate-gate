import LeanVerify.Invariants
namespace LeanVerify
theorem paygate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : paygate_gateMint st amt val = none := by
  simp [paygate_gateMint, hLock]

theorem paygate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * paygate_gateUnitCostWei) : paygate_gateMint st amt val = none := by
  unfold paygate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem paygate_gate_zero_owner_rejected (st : ContractState) :
    paygate_gateAcceptOwner st 0 = none := by
  simp [paygate_gateAcceptOwner]
end LeanVerify
