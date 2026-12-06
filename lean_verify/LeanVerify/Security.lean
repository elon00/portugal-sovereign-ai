import LeanVerify.Invariants
namespace LeanVerify
theorem portugal_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : portugal_sovereign_aiExecute st n c sig = none := by
  simp [portugal_sovereign_aiExecute, hP]

theorem portugal_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    portugal_sovereign_aiExecute st n c false = none := by
  simp [portugal_sovereign_aiExecute]

theorem portugal_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : portugal_sovereign_aiExecute st n c sig = none := by
  unfold portugal_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
