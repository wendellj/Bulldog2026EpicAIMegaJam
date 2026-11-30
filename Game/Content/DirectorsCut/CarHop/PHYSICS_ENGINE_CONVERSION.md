# Converting CarHop to Physics-Based Movement

## ⚠️ Warning: Not Recommended for Production

This guide shows how to convert to physics-based movement **for learning purposes only**. The custom approach is better for VR.

## Step 1: Enable Physics on Capsule

**BP_VRPawn_CarHop → Capsule Component:**
- `Simulate Physics` = True
- `Mass` = 1.0 kg
- `Linear Damping` = 0.1 (air resistance)
- `Angular Damping` = 0.5 (prevent spinning)
- `Enable Gravity` = True

**World Settings:**
- `Global Gravity Z` = -196 (0.2x Earth gravity)

## Step 2: Replace FloatingPawnMovement

1. Delete `FloatingPawnMovement` component
2. All movement now comes from physics forces

## Step 3: Convert Jump Detection

**Before (Custom):**
```blueprint
DetectJump:
  HeadVelocityZ > 0.4 → Set Velocity Z = HeadVelocityZ * 100
```

**After (Physics):**
```blueprint
DetectJump:
  HeadVelocityZ > 0.4 → CapsuleComponent.AddImpulse(0, 0, HeadVelocityZ * 100, true)
```

## Step 4: Convert Air Control

**Before (Custom):**
```blueprint
ApplyHandControl:
  ThrustDirection = HandCentroid - HeadPosition
  Set Velocity += ThrustDirection * AirControlForce
```

**After (Physics):**
```blueprint
ApplyHandControl:
  ThrustDirection = HandCentroid - HeadPosition
  CapsuleComponent.AddForce(ThrustDirection * AirControlForce, NAME_None, false)
```

## Step 5: Handle Landing (Complex!)

**Before (Custom):**
```blueprint
HandleLanding:
  SetActorLocation(CarRoofPosition)
  bIsGrounded = true
```

**After (Physics):**
```blueprint
HandleLanding:
  CapsuleComponent.SetSimulatePhysics(false)  // Disable physics
  SetActorLocation(CarRoofPosition)           // Teleport
  CapsuleComponent.SetPhysicsLinearVelocity(0, 0, 0)  // Clear momentum
  CapsuleComponent.SetSimulatePhysics(true)   // Re-enable physics
  bIsGrounded = true
```

**Problem:** This causes a visible "pop" and 1-2 frames of jitter as physics warms up.

## Step 6: Add Physics Materials

Create `PhysMat_CarRoof`:
- `Friction` = 0.5
- `Restitution` = 0.1 (slight bounce)

Apply to all car roof collision surfaces.

## Problems You'll Encounter

### 1. Unwanted Rotation
Physics actors rotate on collision. In VR, **camera rotation = instant nausea**.

**Fix:** Lock rotation on capsule:
- `Lock Rotation X` = True
- `Lock Rotation Y` = True
- `Lock Rotation Z` = True (but this prevents turning)

### 2. Hand Control Feels Sluggish
AddForce() is affected by mass, drag, and current velocity. Hand movements feel delayed.

**Fix:** Increase force multiplier, but this makes movement unpredictable at different velocities.

### 3. Landing Jitter
Physics doesn't like instant position changes (recentering).

**Fix:** None that works well. You'd need to redesign recentering entirely.

### 4. Performance Hit
Physics solver runs every frame, even when grounded. FloatingPawnMovement is lighter.

**Fix:** Disable physics simulation when grounded:
```blueprint
OnLanding: SetSimulatePhysics(false)
OnJump: SetSimulatePhysics(true)
```
But this causes the pop/warmup issue.

## Comparison

| Aspect | Custom | Physics Engine |
|--------|--------|----------------|
| VR comfort | Excellent | Poor (rotation) |
| Hand control | Instant, precise | Delayed, imprecise |
| Performance | Lightweight | Heavier |
| Tuning | 5 parameters | 20+ parameters |
| Recentering | Clean | Jittery |
| Maintenance | Custom code | Engine handles it |
| Realism | Arcade-style | More realistic |

## Conclusion

**Don't switch unless:**
- You want realistic tumbling (bad for VR)
- You need actual physics interactions (bouncing, grabbing)
- You're willing to sacrifice comfort and control

**Your current system is better** for a VR game focused on precise, comfortable movement.

## Alternative: Hybrid Approach

Keep custom movement, but add physics for **non-player objects**:
- Cars could rock when you land on them (PhysicsConstraints)
- Debris could be physics-simulated
- Player stays on FloatingPawnMovement

This gives visual flair without compromising control.
