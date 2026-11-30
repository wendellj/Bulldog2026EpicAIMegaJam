# Knight Quest - Level Specification

**Project:** Bulldog MegaJam 2026 - Directors Cut
**Level Name:** L_KnightQuest
**Platform:** Meta Quest 3 VR (Stationary)
**Date:** 2026-11-26

## Jam Criteria

**Camera:** First Person
**Genre:** Sandbox
**Setting:** Medieval
**Locale:** Rural
**Modifier:** Character Driven
**Modifier:** Walking Sim

**Bonus Prompt:** "A Checkered Blue Knight Pursues a Slimy Cat to a Castle in Search of His Shiny Pink Xylophone"

---

## Core Concept

A contemplative VR horseback experience where a grieving knight slowly explores an open medieval forest, following a mysterious cat to a castle. The player discovers the knight's emotional journey through environmental storytelling while searching for his daughter's pink xylophone.

**Play Time:** 10-20 minutes (5-7 minutes speedrun, 15-20 minutes full exploration)

---

## Player Experience

### The Knight - Sir Aldric

**Who he is:**
- The Checkered Blue Knight
- Widower who lost his young daughter to illness 2 years ago
- The pink xylophone was her favorite toy - his last connection to her
- Has been isolated in grief, unable to move forward

**Character Arc:**
```
Beginning → Middle → End
Grief-stricken → Questioning → Acceptance
"I must recover it" → "Why am I chasing this?" → "The journey healed me"
Obsessed with past → Present-focused → Ready to let go
```

### The Cat

**What it really is:**
- Not a thief - a spirit guide/guardian
- Took the xylophone to draw the knight out of isolation
- Leads him through the forest (symbolic journey through grief)
- Always ahead but waiting - wants him to follow, not catch

**Purpose:** Guide the knight through healing by making him remember, reflect, and ultimately accept.

---

## Level Layout

### Environment Overview

**Play Area:** 200m x 200m open forest
**Starting Point:** Forest clearing (south) - Knight's camp with tent, campfire, empty xylophone case
**Destination:** Castle (north edge) - Tower visible above tree canopy from anywhere

### Sandbox Design

**True open exploration:**
- No defined paths or linear routes
- Ride anywhere through the woods
- Castle always visible as landmark
- Natural terrain variations guide but don't restrict

**Terrain Types:**

| Terrain | Speed | Purpose |
|---------|-------|---------|
| Open glades | 3-4 m/s | Easy riding, natural clearings tend castle-ward |
| Dense forest | 1-2 m/s | Slower weaving through trees |
| Streams/undergrowth | 0.5-1 m/s | Very slow, natural obstacles |

### Points of Interest (Discoverable, Optional)

**Journal Entries (8-10 scattered):**
- Knight's logs revealing his journey and backstory
- Found on posts, rocks, tree stumps
- Read via ISDK poke interaction

**Forest Shrines (3-4 locations):**
- Small prayer sites with candles
- Interactive (poke to light candle)
- Trigger memories/audio when activated

**Cat Sightings (3-4 locations):**
- Cat sitting, grooming, waiting
- Runs when player gets within 10m
- Reappears further north
- Not a linear guide - appears opportunistically

**Landmarks:**
- Ancient tree (massive oak)
- Babbling brook
- Moss-covered ruins
- Natural rock formations

---

## Core Mechanics

### VR Horseback Locomotion

**Hip Posting Control:**
- Track HMD Y-position (vertical movement)
- Detect peaks and valleys (up/down bouncing)
- Calculate posting frequency (bounces per second)
- Map to horse speed:
  - 0 Hz (stationary) = 0 m/s (standing still)
  - 0.1-0.5 Hz (gentle sway) = 1.5 m/s (walk)
  - 0.5-1.0 Hz (moderate bounce) = 3.0 m/s (trot)
  - 1.0-2.0 Hz (vigorous posting) = 5.0 m/s (canter)

**Posting Detection Algorithm:**
```
On Tick:
  CurrentZ = VRCamera Z position
  Detect peaks (up/down motion)
  Calculate frequency (time between peaks)
  Smooth and filter (noise reduction)
  Map frequency to target speed
  Apply terrain multiplier (on-trail vs off-trail)
  Lerp to smooth acceleration
```

**Noise Filtering:**
- Minimum peak height: 0.05m (ignore tiny head bobs)
- Maximum frequency: 2 Hz (cap to prevent flailing)
- Exponential decay if no peaks for 1 second (gradual slow to stop)
- Auto-calibration to baseline height (works sitting or standing)

### Single Rein Steering

**Control Scheme:**
- One hand (player choice left/right) holds rein
- Other hand always free for interactions
- Rein is IsdkGrabInteractable (player grabs at start)

**Steering:**
- Hand at neutral (center, forward) = Straight ahead
- Pull left = Turn left (45°/second)
- Pull right = Turn right (45°/second)
- Release rein = Horse continues straight

**Horse Auto-Stop:**
- If rein dropped for 2+ seconds, horse gradually stops
- Player must re-grab rein to resume

### Visual Feedback

**What player sees looking down:**
- Checkered blue gauntlets (retextured IsdkHandRig)
- Horse mane and neck (visible ahead)
- Saddle front edge
- Rein rope extending from hand to saddle

**Motion Feedback:**
- Horse head bob animates in sync with posting
- Hoofbeat tempo matches posting frequency
- Slight camera bob reinforces rhythm
- Rein sway with posting motion

---

## Character-Driven Narrative

### Environmental Storytelling

**Journal Progression (Examples):**

| Location | Entry | Reveals |
|----------|-------|---------|
| Camp | "Day 1: I begin my search. The cat took what matters most." | Quest beginning |
| North glade | "Day 7: Why a xylophone? My daughter gave it to me. It's all I have left of her." | Motivation |
| Stream | "Day 14: The cat doesn't flee... it leads. Does it want me to follow?" | Cat's nature |
| Ancient tree | "Day 21: I've forgotten how to play. Perhaps that's why it was taken." | Knight's flaw |
| Shrine | "Day 28: If I reach the castle, will I be worthy to reclaim it?" | Self-doubt |
| Near castle | "Day 35: The journey matters more than the destination. I understand now." | Growth |

### Interactive Discoveries

**The Shrine (Character Moment 1):**
- Find knight's prayer carved in stone
- Poke to light candle
- Hear distant xylophone notes (memory of daughter playing)
- Knight's reflection: "I've been afraid to remember..."

**The Ancient Tree (Character Moment 2):**
- Cat sitting at base, doesn't flee this time
- Touch tree with hand
- Vision/memory of daughter teaching him to play
- Realization: "I stopped playing because it hurt too much"

**The Stream (Character Moment 3):**
- Auto-dismount to drink water
- See reflection in water (checkered armor, sad face)
- Realization: "I've been a ghost in armor, not a living man"

---

## Cat Behavior

### AI States

**1. Waiting (Player >40m away):**
- Cat sits in a clearing ahead
- Grooms self (slimy animation)
- Looks toward player occasionally
- Resumes leading when player gets within 30m

**2. Leading (Player 15-40m away):**
- Cat trots at 70% of player's current speed
- Stays ahead, moving generally north/castle-ward
- Occasionally looks back over shoulder
- Repositions to maintain distance

**3. Fleeing (Player 10-15m away):**
- Cat sprints at 120% of player speed
- Takes shortcuts through undergrowth
- Gets ahead to maintain mystery

**4. Hidden (Player <10m):**
- Cat vanishes in puff of smoke/particles
- Reappears 40m ahead in a new location
- Brief meow/hiss sound when vanishing

### Rubber-Band AI

```
On Tick:
  DistanceToPlayer = GetDistanceTo(PlayerPawn)

  if (DistanceToPlayer > 40m):
    State = Waiting
    Speed = 0

  else if (DistanceToPlayer > 15m):
    State = Leading
    Speed = PlayerCurrentSpeed * 0.7

  else if (DistanceToPlayer > 10m):
    State = Fleeing
    Speed = PlayerCurrentSpeed * 1.2

  else:
    State = Hidden
    TeleportToNextWaypoint()
```

**Cat is optional:**
- If player ignores cat, it eventually stops appearing
- Can reach castle without ever following cat
- Cat enriches experience but isn't mandatory

---

## Opening Sequence

### Cinematic Title Card (Option 3 - Selected)

**Timeline (7 seconds total):**

```
0:00 - Black screen, music starts ("You're So Cool" first 6 seconds)
0:01 - "THE CHECKERED BLUE KNIGHT" fades in (1 sec fade)
0:02 - "Pursues a Slimy Cat" fades in below (1 sec fade)
0:04 - "In Search of His Shiny Pink Xylophone" fades in (1 sec fade)
0:06 - All text fades out, camera fades to forest (1 sec fade)
0:07 - Player gains control, forest ambience fully in
```

**Visual Design:**
- Background: Blurred forest photo or dark vignette
- Text: White, center-aligned, clean font
- Each line cascades in independently
- Professional, cinematic feel

**Level Blueprint Sequence:**

```
BeginPlay:
├── Disable player input
├── Play "Youre_So_Cool_Intro" (0:00-0:06 audio clip)
├── Create WBP_KnightQuest_TitleCard widget
├── Timeline animations (text fade in/out)
├── 0:06 - Stop music
├── 0:06 - Start forest ambience fade-in
├── 0:07 - Remove widget
├── 0:07 - Enable player input
└── 0:07 - Trigger cat to stand and start moving
```

---

## Victory Sequence

### Castle Arrival

**Trigger:** Player crosses castle gate threshold

**Sequence:**

1. **Horse auto-stops** (player releases reins)
2. **Cat sits at castle entrance** with xylophone on ground beside it
3. **Camera focus** - Slight zoom toward cat (cinematic beat)
4. **Cat looks at knight with gentle eyes** - moment of connection
5. **Cat slowly dissolves into light particles** (reveals spirit nature)
6. **Player approaches xylophone** (walk forward, auto or manual)
7. **Pick up xylophone** (ISDK grab or auto-collect on proximity)
8. **Victory music plays** - Full "You're So Cool" track
9. **End screen fades in:**

```
THE SHINY PINK XYLOPHONE
RECOVERED

He remembers how to play.
He remembers how to live.

[Press A to Return to Main Menu]
```

**Alternative (If player explored everything):**
- Additional text: "35 days of wandering. The journey, not the destination, made him whole."

**Alternative (If player rushed to castle):**
- Simplified text: "The xylophone is recovered."
- Less emotional resolution (player chose speedrun)

---

## Audio Design

### Music

**Opening (0:00-0:06):**
- First 6 seconds of track only
- Sets tone, introduces melody
- Fades to silence at 0:06

**During Gameplay (Forest):**
- NO music (walking sim atmosphere)
- Silence allows contemplation
- Focus on ambient forest sounds

**Victory (Castle):**
- Full track plays from beginning
- Emotional payoff after silence
- Continues through end screen

### Ambient Audio

**Forest Soundscape:**
- Distant birdsong (varies by time of day)
- Wind rustling through leaves
- Babbling brook (location-based)
- Creaking trees
- Rustling undergrowth

**Horse Audio:**
- Hoofbeats (tempo matches posting frequency)
  - Walk: slow, steady
  - Trot: faster, rhythmic
  - Canter: rapid
- Terrain variation:
  - Grass: soft thuds
  - Dirt: harder impacts
  - Stone: sharp clacks
- Breathing (subtle, increases with speed)
- Snorts, whinnies (occasional)

**Knight Audio:**
- Armor clinking (light, subtle)
- Leather creaking (saddle, reins)
- Breath sounds when posting vigorously

**Cat Audio:**
- Meowing (distance-based attenuation)
- Purring (when stationary/grooming)
- Hissing (when fleeing)
- Paw steps on leaves (very subtle)
- Wet/slimy processing on all sounds

**Interactive Audio:**
- Journal rustle when grabbed/read
- Candle lighting (soft whoosh)
- Water drinking (stream interaction)
- Memory chimes (shrine activation)

### Audio Attenuation

**Cat Sounds:**
- Falloff: 10-40m (silent beyond 40m)
- Inner radius: 10m (full volume when close)
- 3D spatial audio (directional)

**Ambient Sounds:**
- Forest: Global, no attenuation
- Brook: 20m falloff (location-specific)
- Shrines: 15m falloff (subtle draw)

---

## Walking Sim Elements

### Pacing

**Slow, contemplative by default:**
- Default speed: 1.5 m/s walk (slow exploration pace)
- Player can trot (3 m/s) but not required
- 10-20 minute experience if fully explored
- No timer, no urgency, no fail state

**Atmospheric Focus:**
- Dynamic lighting (dawn → golden hour progression)
- Dappled light through tree canopy
- Particle effects: dust motes, fireflies, falling leaves
- Fog in low areas (stream valleys)

**Minimal UI:**
- No objective markers
- No minimap
- No compass
- Just exploration and discovery

### Discoverable Lore

**Environmental storytelling:**
- 8-10 journal entries (knight's logs)
- 3-4 shrines (prayer sites with memories)
- Interactive moments (tree, stream, ruins)
- Cat encounters (reveals its nature)

**Player freedom:**
- Can ignore all lore (speedrun to castle)
- Can find some (partial story)
- Can seek everything (full narrative)
- All approaches are valid

---

## Sandbox Freedom with Guidance

### Gentle Wayfinding (Non-Intrusive)

**Visual Cues:**
- Castle tower always visible (constant landmark)
- Natural clearings tend north/castle-ward
- Light shafts highlight points of interest
- Sun angle shifts to illuminate castle (golden hour glow)

**Audio Cues:**
- Very faint xylophone notes from castle direction (subtle)
- Cat meows from ahead (if following cat)
- Stream flows toward castle (can follow water)

**Terrain Design:**
- Dense undergrowth discourages backtracking (but doesn't block)
- Natural clearings form loose "paths" (but can be ignored)
- Easier to ride toward castle than away (subtle slope)

### Respecting Player Choice

**If player goes straight to castle (5-7 minutes):**
- ✅ This is valid
- Victory sequence still happens
- Simplified end text
- Shorter but complete experience

**If player explores everything (15-20 minutes):**
- ✅ This is encouraged
- Full narrative revealed
- Emotional character arc
- Richer end text

**If player wanders aimlessly:**
- ✅ This is walking sim ethos
- Contemplation and atmosphere are the point
- Discoveries happen organically
- No "wrong way" or punishment

**No forced mechanics:**
- No objective markers
- No minimap with icons
- No "turn back" warnings
- No locked gates requiring collectibles
- Just environment, atmosphere, curiosity

---

## Technical Implementation

### Blueprint Architecture

```
Content/DirectorsCut/KnightQuest/
├── Blueprints/
│   ├── BP_VRPawn_HorsebackKnight    # Main VR pawn with posting
│   ├── BPC_PostingDetector          # Hip motion tracker component
│   ├── BP_HorseBody                 # Visible horse mesh
│   ├── BP_Rein                      # Grabbable rein object
│   ├── BP_SlimyCat                  # Cat AI with rubber-banding
│   ├── BP_JournalPage               # Readable note
│   ├── BP_Shrine                    # Interactive prayer site
│   ├── BP_Xylophone                 # Victory prop
│   └── BP_KnightQuestGameMode       # Level management
├── Components/
│   └── BPC_PostingDetector          # Reusable posting tracker
├── Materials/
│   ├── M_CheckeredBlue              # Knight gauntlets pattern
│   ├── M_HorseMane                  # Animated horse hair
│   ├── M_SlimyCat                   # Wet/glistening shader
│   ├── M_PinkXylophone              # Shiny pink material
│   ├── M_Forest_*                   # Grass, bark, leaves, etc.
│   └── M_GlowingPawPrint            # Cat track decals (optional)
├── Audio/
│   ├── Music/
│   │   ├── Youre_So_Cool_Intro      # 0:00-0:06 clip
│   │   └── Youre_So_Cool_Full       # Complete track
│   ├── Hoofbeats/
│   │   ├── Walk_Loop
│   │   ├── Trot_Loop
│   │   └── Canter_Loop
│   ├── Cat/
│   │   ├── Meow_01-05
│   │   ├── Purr_Loop
│   │   └── Hiss_01-03
│   ├── Ambient/
│   │   ├── Forest_Birds_Loop
│   │   ├── Wind_Leaves_Loop
│   │   └── Stream_Babble_Loop
│   └── Interactions/
│       ├── Paper_Rustle
│       ├── Candle_Light
│       └── Memory_Chime
├── UI/
│   ├── WBP_KnightQuest_TitleCard    # Opening sequence
│   ├── WBP_JournalText              # 3D text panel for journals
│   └── WBP_EndScreen                # Victory screen
└── Levels/
    └── L_KnightQuest.umap
```

### Key Blueprint: BP_VRPawn_HorsebackKnight

**Components:**
```
DefaultSceneRoot (at saddle height, ~2m)
├── VRCamera
├── HorseBody (StaticMesh - mane, neck, saddle)
│   └── HoofbeatAudio (AudioComponent)
├── MotionController_Left
│   ├── LeftHandRig (IsdkHandRigComponentLeft)
│   └── GauntletMesh_Left (checkered blue material)
├── MotionController_Right
│   ├── RightHandRig (IsdkHandRigComponentRight)
│   └── GauntletMesh_Right (checkered blue material)
└── ReinAttachPoint (SceneComponent)
```

**Event Graph Functions:**

```
BeginPlay:
├── Spawn BP_Rein at ReinAttachPoint
├── Initialize posting detector (baseline Z)
└── Enable ISDK interaction on reins

Tick:
├── TrackHipPosting() → PostingFrequency
├── CalculateSpeed(PostingFrequency) → TargetSpeed
├── TrackReinPosition() → SteeringInput
├── MoveHorse(TargetSpeed, SteeringInput)
├── UpdateHoofbeatTempo(PostingFrequency)
└── AnimateHorseHeadBob(PostingFrequency)
```

### GenOrca Automation Potential

| Task | GenOrca? | Method |
|------|----------|--------|
| Spawn forest foliage | ✗ | Manual (use Unreal Foliage tool) |
| Place journals/shrines | ✓ | `actor('spawn_from_class')` |
| Create horse body mesh | ✗ | Manual (import FBX) |
| Wire posting detector | Partial | GenOrca adds nodes, manual wiring |
| Rein grab interaction | Partial | GenOrca adds components, manual ISDK |
| Cat AI behavior | ✗ | Manual (complex AI) |
| Audio tempo sync | ✗ | Manual (testing required) |
| Material shaders | Partial | GenOrca assigns textures, manual nodes |

---

## Asset Acquisition

### Environment Assets

| Asset Type | Source | Specific Items |
|------------|--------|----------------|
| Trees | Unreal Foliage | Oak, pine, birch (built-in) |
| Forest floor | Fab/Megascans | Grass, ferns, undergrowth, logs |
| Castle | Fab Medieval Pack | Tower, walls, gatehouse |
| Sky | Unreal HDRI | Forest/overcast sky dome |
| Water | Unreal Water Plugin | Stream material |

### Character/Creature Assets

| Asset | Source | Notes |
|-------|--------|-------|
| Horse body | Fab/Sketchfab | Only mane/neck visible (can be simple) |
| Cat model | Fab/Mixamo | Rigged cat with animations |
| Gauntlets | Retexture existing | Checkered blue material on IsdkHandRig |
| Xylophone | Custom or Fab | Pink-textured mesh, doesn't animate |
| Rein rope | Spline mesh | Simple cylinder, leather texture |

### Audio Assets

| Asset | Status | Source |
|-------|--------|--------|
| Main theme | ✅ Have | MP3 file |
| Hoofbeats | Need | Freesound (walk, trot, canter) |
| Forest ambience | Need | Freesound (birds, wind, leaves) |
| Cat sounds | Need | Freesound (meow, purr, hiss) |
| Interactive sounds | Need | Freesound (paper, candle, chime) |

### Recommended Fab Packs

1. **Medieval Environment:**
   - "Medieval Castle Pack"
   - "Fantasy Forest Environment"
   - Modular pieces for custom castle

2. **Animals:**
   - "Quadruped Animal Pack" (cat)
   - "Horse Starter Pack" (mane/neck)

3. **Nature:**
   - "Realistic Forest Pack"
   - "Ground Foliage Pack"

**Free Alternatives (CC0):**
- Kenney assets (medieval kit, nature pack)
- Quaternius (low-poly medieval, animals)
- Polyhaven (textures for paths, forest floor)
- Freesound (all audio except main theme)

---

## Implementation Phases

### Phase 1: Core Horseback Movement (MVP)
**Time: 4-6 hours**

- [ ] Create BP_VRPawn_HorsebackKnight
- [ ] Implement BPC_PostingDetector (HMD Y tracking)
- [ ] Map posting frequency to speed (walk/trot/canter)
- [ ] Add horse mane mesh (visible from rider POV)
- [ ] Hoofbeat audio (simple tempo matching)
- [ ] Test posting feels good and responsive

**Success criteria:**
- Player can post to move forward
- Speed responds accurately to posting rhythm
- Horse stops when posting stops
- Comfortable in VR (no motion sickness)

### Phase 2: Steering and Environment
**Time: 3-4 hours**

- [ ] Create BP_Rein (grabbable, single-hand steering)
- [ ] Wire rein pull → turn left/right
- [ ] Create basic landscape (200x200m flat to start)
- [ ] Import and place castle at north edge
- [ ] Add basic forest foliage (trees, grass)
- [ ] Terrain speed variations (glade vs dense forest)

**Success criteria:**
- One-handed steering works intuitively
- Castle visible from starting point
- Can ride to castle and reach it
- Forest feels open but navigable

### Phase 3: Character-Driven Narrative
**Time: 4-5 hours**

- [ ] Create BP_JournalPage (readable notes)
- [ ] Place 8-10 journals throughout forest
- [ ] Write all journal text (knight's logs)
- [ ] Create BP_Shrine (interactive candles)
- [ ] Place 3-4 shrines
- [ ] Add memory audio triggers (xylophone notes)

**Success criteria:**
- Journals readable with ISDK poke
- Text reveals character arc
- Shrines interactive and atmospheric
- Discoveries feel rewarding

### Phase 4: Cat Guide AI
**Time: 2-3 hours**

- [ ] Create BP_SlimyCat
- [ ] Implement rubber-band AI (maintain distance)
- [ ] Add animations (sit, groom, run)
- [ ] Cat audio (meows, distance-based)
- [ ] Vanish/reappear mechanic
- [ ] Slimy visual effects (optional)

**Success criteria:**
- Cat stays ahead but catchable
- Rubber-bands to maintain mystery
- Can be followed or ignored
- Adds to atmosphere without forcing

### Phase 5: Opening & Victory Sequences
**Time: 2-3 hours**

- [ ] Create WBP_KnightQuest_TitleCard
- [ ] Implement opening sequence (music + text animations)
- [ ] Create BP_Xylophone at castle
- [ ] Wire castle arrival trigger
- [ ] Cat dissolve effect
- [ ] Victory music playback
- [ ] Create WBP_EndScreen

**Success criteria:**
- Opening is cinematic and sets tone
- Victory feels earned and emotional
- Music payoff is impactful
- End screen provides closure

### Phase 6: Polish & Playtesting
**Time: 4-6 hours**

- [ ] Lighting pass (dawn → golden hour)
- [ ] Additional foliage density
- [ ] Particle effects (dust, fireflies, leaves)
- [ ] Audio mixing and attenuation tuning
- [ ] VR comfort settings (vignetting, snap turns)
- [ ] Multiple playtests (speedrun and full exploration)
- [ ] Bug fixes and optimization

**Success criteria:**
- Maintains 72Hz on Quest 3
- Comfortable for 20+ minutes
- Both speedrun and exploration feel valid
- All interactions work reliably

---

## Total Implementation Time

**Full Version:** 19-27 hours (3-4 workdays)
**MVP (Phases 1-2):** 7-10 hours (1-2 workdays)

**MVP delivers:**
- Horseback posting locomotion works
- Single rein steering works
- Open forest environment
- Castle destination visible
- Can ride to victory (no narrative yet)

---

## Performance Targets (Quest 3)

**Frame Rate:**
- 72 Hz minimum (sustained)
- 90 Hz target (if possible)

**Polygon Budget:**
- Total scene: <500k tris
- Horse visible parts: <5k tris
- Cat: <3k tris
- Forest foliage: Use LODs aggressively

**Texture Memory:**
- Keep under 1GB total
- Use texture streaming
- Compress appropriately (BC7 for quality, BC1 for performance)

**Draw Calls:**
- <100 per frame
- Batch forest foliage
- Use instanced static meshes

**VR Comfort:**
- No artificial acceleration (smooth speed transitions)
- Optional vignetting during movement
- No forced camera rotation
- Player-controlled pacing

---

## Accessibility & Comfort

### Alternative Control Options

**If player can't do posting motion:**
- Toggle mode: Press button to maintain walk/trot (no posting required)
- Seated mode: Reduce posting amplitude threshold (smaller motions)
- Controller fallback: Left thumbstick forward = move

**VR Comfort Settings:**
- Vignetting during movement (reduces peripheral motion)
- Snap turn option (45° increments instead of smooth)
- Reduce camera bob intensity
- Adjustable movement speed cap

### Seated vs Standing

**Auto-calibration:**
- Baseline Z position set at BeginPlay
- All motion relative to starting height
- Works seated or standing equally

---

## Risk Assessment

### Technical Risks

**1. Posting detection unreliable:**
- **Risk:** HMD tracking noise causes false positives
- **Mitigation:** Aggressive filtering, minimum amplitude threshold
- **Backup:** Controller thumbstick fallback mode

**2. Motion sickness from posting:**
- **Risk:** Up/down head motion + forward movement = discomfort
- **Mitigation:** Smooth acceleration, vignetting option, player-controlled speed
- **Backup:** Reduce default speed, add comfort mode

**3. ISDK interactions fail on horseback:**
- **Risk:** Moving platform + hand tracking = missed grabs
- **Mitigation:** Larger interaction volumes, slower default speed near interactables
- **Backup:** Auto-collect journals on proximity

**4. Cat AI gets stuck in terrain:**
- **Risk:** NavMesh issues in dense forest
- **Mitigation:** Use simple waypoint teleportation, not pathfinding
- **Backup:** Invisible spline paths cat follows

**5. Performance on Quest 3:**
- **Risk:** Dense forest foliage tanks frame rate
- **Mitigation:** Aggressive LODs, culling, baked lighting
- **Backup:** Reduce foliage density, simplify shaders

### Scope Risks

**1. Too much narrative content:**
- **Risk:** 8-10 journals + shrines + cat + UI = lots of writing/setup
- **Mitigation:** Start with 4-5 journals (core arc), add more if time
- **Backup:** Cut optional discoveries, keep core character beats

**2. Cat AI complexity:**
- **Risk:** Rubber-banding + animations + audio = time sink
- **Mitigation:** Use simple state machine, pre-fab animations
- **Backup:** Static cat waypoints (no AI, just placed actors)

**3. Environment art scope:**
- **Risk:** 200x200m forest = lots of asset placement
- **Mitigation:** Use procedural foliage, modular assets
- **Backup:** Reduce to 100x100m, smaller but denser

### Mitigation Strategies

**If over-scoped:**
1. Cut cat AI entirely (xylophone at castle, no guide)
2. Reduce journal count to 3-4 (key beats only)
3. Smaller forest (100x100m)
4. Remove shrines (keep journals for lore)
5. Simplify victory sequence (no end screen, just music)

**If under-scoped:**
1. Add more discoverable secrets (hidden glades, easter eggs)
2. Dynamic weather (fog, light rain)
3. More cat interactions (can pet at shrines)
4. Castle interior exploration (bonus area)

---

## Success Metrics

### Jam Criteria Compliance

✅ **Camera:** First Person (VR)
✅ **Genre:** Sandbox (open forest exploration)
✅ **Setting:** Medieval (knight, castle, forest)
✅ **Locale:** Rural (countryside, nature)
✅ **Modifier:** Character Driven (grief journey, emotional arc)
✅ **Modifier:** Walking Sim (contemplative, environmental storytelling)
✅ **Bonus:** Exact prompt match (all elements present)

### Player Experience Goals

**Core feeling:** Contemplative, emotional, atmospheric
**Pacing:** Slow, player-driven, unhurried
**Tone:** Deadpan serious with underlying warmth
**Resolution:** Hopeful, healing, closure

**Success indicators:**
- Players spend 10+ minutes exploring (not rushing)
- Players read journals (engagement with narrative)
- Players mention feeling calm/reflective
- Posting locomotion feels intuitive and comfortable
- Victory moment feels earned and emotional

---

## Notes & Considerations

### Why This Design Works for VR

**Stationary horseback solves locomotion:**
- No artificial movement while standing (reduces sickness)
- Physical posting feels active (not passive teleportation)
- Seated or standing both work (accessibility)
- One hand always free (can interact while moving)

**Walking sim pacing matches VR strengths:**
- Slow movement = less disorientation
- Environmental storytelling = look around naturally
- No combat = no fast reactions needed
- Contemplative = VR's immersive atmosphere shines

**Character-driven narrative adds depth:**
- Not just "find thing" (emotional stakes)
- Discoveries feel meaningful (reveal character)
- Victory has weight (resolution, not just win)

### Why This Meets Jam Criteria

**Sandbox:** Open forest, go anywhere, discover in any order
**Walking Sim:** Slow, contemplative, environmental storytelling
**Character Driven:** Grief arc, emotional journey, relationships
**Medieval + Rural:** Knight in forest to castle, natural setting
**Bonus Prompt:** Every element present and central to design

### Design Philosophy

**Respect player agency:**
- Can speedrun or explore (both valid)
- Can follow cat or ignore (player choice)
- No forced discoveries (optional enrichment)

**Atmosphere over mechanics:**
- Mood is primary (lighting, audio, pacing)
- Mechanics serve atmosphere (posting feels like riding)
- Narrative emerges from environment (not cutscenes)

**Deadpan serious tone:**
- World treats quest with gravity
- No winking at absurdity of pink xylophone
- Emotional sincerity creates contrast (makes it work)

---

**End of Specification**

*Ready for implementation.*
