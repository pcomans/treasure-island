# Project learnings

Keep this a short, living guide to mistakes worth preventing. Update an applicable lesson when new evidence changes it; preserve uncertainty and useful gains. Routine execution history belongs in `discovery/RETRO_LOG.md`. The orchestrating session's own lessons on running agents, mostly hypotheses, are in [Agent architecture learnings](discovery/AGENT_ARCHITECTURE_LEARNINGS.md).

Retain the current owner-authorized [routing](AGENTS.md#bounded-subagent-execution): since 2026-10-21, every role runs in Claude Code on Opus 5.5 at effort `high`, modeling included, set by each role file's frontmatter. Since 2026-10-23, landmark visual review runs in Codex on `gpt-6.1-sol` / `high`. A DeepSeek V4.1 Flash first pass of a low-detail background building is the one modelling exception, under AGENTS' first-pass rule. This supersedes the 2026-10-10 Codex Astra Low modeling / Sol High review routing. Keep root orchestration, explicit non-ultra dispatch, separate reviewers and existing gates. Earlier model choices and comparisons below are historical evidence, not a universal quality/cost/speed claim.

## Do not promote one facade's finish to whole-building quality

**Observed:** The owner identified B3 material-003/closeup-west.png: a complete but largely blank arched wall with conspicuous repeating grey plaster. The task changed only observed ENE runs27–35 and left other sides unchanged; the independent material003 PASS limited fidelity to ENE and called opposites inference. Generic wall material remained on the west. These records do not establish reference-supported blank western architecture.

The Chapel follow-up owner feedback again exposed missing opening coverage after earlier review PASSes and identified too little direct source comparison while work favored small material/detail refinements. The feedback establishes a review/scope failure; it does not establish absent openings on an unsearched or occluded side.

The owner clarified the work order: basic shape/footprint/ground fit and coarse roof silhouette; complete doors/entrances/windows/roof forms across sides; secondary details; textures/PBR/material finish; then decals/final finishing. Keep source/layout comparison active throughout and redirect later polish to a bounded whole earlier family whenever substantive coverage is missing. Minimal provisional materials may help read architecture, and good existing materials remain; neither excuses an incomplete opening or roof family. This refines scope selection within the existing finite loop, without new phase approvals or surveyed-count gates.

**Cause and prevention:** A scoped facade/finish improvement was promoted to whole quality without resolving the other visible sides. Before choosing scope, compare full target-reference and gameplay originals, using original-pixel crops for unclear architecture/opening/material families. Seek available Street View, Maps place photographs, relevant primary web and owner photos; Apple imagery may clarify layout. A failed black viewer or unread gallery is not a completed source attempt. After meaningful bounded attempts, record useful URL/date/side/context or actual search/access gaps, plus one concise observed/modeled/missing/inferred statement per observed side/unit in the ordinary note. Unresolved opening coverage cannot become acceptable finish inference. Review all actual gameplay sides; a side without a dated photo stays as it is (no invented detail, owner 2026-11-03), and surveyed counts are not required. A scoped PASS or protected art boundary cannot exempt visibly unfinished sides; reopen whole-quality work through bounded scope while preserving source/gameplay invariants and historical credit.

Mariner2026-10-10 exposed the same error in stage bookkeeping: scoped front/end/roof
PASS plus full mechanical/suite success was translated into both units' L2 C.
Actual1219 north and1212 south showed blank rears without reference-backed opening
coverage. Retain supported L1 envelope/site C but keep complete all-side L2 U;
compare each checkbox's full definition with actual side coverage before updating
it. Unknown opening coverage is neither verified absence nor a proven motif defect.
(2026-11-03: stage 2 covers photographed sides only)

On 2026-10-16, the Building 1 follow-up discussion exposed a shared-context gap:
the author, reviewer and coordinator needed to know and focus on the same active
zoom level. Existing coarse-to-fine ordering did not make that current assignment
explicit. The initial proposed fix repeated macro-first prioritization, which the
owner rejected as missing the point. Declare the active level and expected result
in the ordinary task note, carry it through all three roles' prompts/handoffs,
park other-level observations, and make coordinator transitions explicit. This
aligns scope; it does not make plain walls defects, excuse unsafe geometry or
convert in-level completion into whole-building acceptance.

## Judge the whole visible result after a fix

**Observed:** In 1308 fidelity002, ordinary views 06/07 improved roof visibility and lawn coverage, yet the main roof still showed rounded, uneven humps and a heavy pale rim. Junction views 03/04 exposed near-black canopy tops and heavy edges. The dated March 2025 reference showed coherent planar roof surfaces, straight ridge/eave segments and readable gray roofing. The initial review closed the previous two gaps too narrowly; the owner caught the unresolved overall form. A focused sibling check of 1303 fidelity004 views 03/06 found a related uneven crest despite real roof-visibility and apron gains.

**Cause and prevention:** The review treated improvement on the last defect checklist as sufficient quality. That is a review failure; pixels alone do not establish the underlying mesh algorithm's cause. After every visual fix, compare the full visible silhouette, roof planes/ridge/eaves, proportions, material readability and junctions with the actual dated reference in ordinary gameplay. Look for new and remaining defects beyond the previous issue. Visibility measurements diagnose readability; they must not drive exaggerated height, bulk or architecture merely to increase screen coverage.

**Next render:** Use the existing ordinary view and a useful existing near view beside the reference. Check that planes read as planes, ridge/eave transitions are intentional, and roof surfaces and edging remain legible. State what improved and what still fails, respecting different cameras, target identity and unknown/protected faces. Preserve successful lower openings, pale gables, paving and lawn. Scoped finish, source, mechanics or package PASS does not close overall fidelity; do not replace this judgment with an analytic projection, larger pose matrix or new test suite.

Reviews also tune small things while the big form goes unchecked. In the [review-format test](discovery/MODEL_SHOOTOUT.md#review-format-test-opus-only) (housing block, 2026-11-19 to 20) no review and no fixed version caught the upper floor slightly overhanging the ground floor, and every version drifted from the doors' real blue; on Building 1 the cupola's shape passed two reviews until the owner saw it. A later form-first review, given enlargements of the same photos that show the overhang, did catch it, and its fix built it (variant F, one run, not yet judged by the owner). The evidence is one test building and one Building 1 work session. Before any detail, measure silhouette, massing, proportions and base colours from the references and check the model against them. The prevention is a hypothesis, not yet measured to improve results.

YMCA’s 43 isolated dark pixels matched the projected side of a valid 14cm-deep pilaster only 0.234–0.236 pixels wide; the source wall was more than 1.16m behind those hits. Localize persistent marks against actual native faces before removing valid closure geometry. Keep this subpixel face shading separate from shadow-dependent stippling: the later combined sampling candidate improved edges but left hatching. Stored AA configuration is not an observed viewport getter, and a completed rendering API request is not GPU-state readback. See the completed mark-localization and diagnostic entries in [RETRO](discovery/RETRO_LOG.md).

Northpoint1239 closure-only PASS filled a roof aperture but left broad flat infill beside detached narrow banks; it did not establish L1 whole shape. The subsequent joined full-depth gable study passed a fresh whole-roof/reference comparison. Name the accepted scope explicitly, and require the complete visible assembly before promoting its stage.

## Make visual critique actionable

In the first two-case blind taste comparison, the owner preferred Reviewer X (Astra Medium) over Reviewer Y (Astra Light/low) in both cases: Case A because it gave instructions for improvement, Case B because “nearly indistinguishable” was the most useful feedback. This is limited evidence about those critiques, not proof that all art tasks need Medium. Lead with a direct pixel-grounded judgment of meaningful visible change and one concrete highest-value next change explaining how to improve. Plainly call an imperceptible change “nearly indistinguishable” when the shown pixels support that judgment. Feature inventories and caveats should not displace actionable direction; retain honest uncertainty without implying unsupported confidence.

In the separate one-building creation study, the owner found both options good, slightly preferred Option 2 (Astra Light/variant-y) aesthetically and found its shrubs more natural; Option 1 was Astra Medium/variant-x. This contrasts with Medium's two critique preferences and supports task-dependent evidence only: no universal routing, speed or fidelity conclusion, and no verdict on self-review benefit because the owner did not specify first pass versus final. The independent source check found slatted enclosure motifs in the references, but Option 2's regular alternating placement and dimensions were inferred; some panels visibly cross direct door approaches, with an open side remaining. Check reference-supported placement and a clear door approach, not motif presence alone; visible overlap does not establish impassability.

In the subsequent Astra/Sol blind comparison, the owner called Case A a tie: both were overly verbose, though Astra Medium was better structured. Sol High won the replacement material-study critique for less unnecessary prose. Astra Low won the reference-inspired modeling comparison “by a wide margin”; Sol's tree still looked broken after its one visual revision. Keep owner-facing critique to a concise verdict, pixel-grounded reason and one next fix. Representative references and matched first/final images made the comparison useful; material-only panels still cannot establish installed building fidelity. Judge the whole final silhouette, including vegetation, rather than assuming a self-revision resolved it.

The owner explicitly retained existing routing: Astra Low modeling and Astra Medium judging. This small sample separates taste, execution reliability and elapsed workflow: Sol needed two mechanical repairs (19 seconds of recorded repair work), Astra none; all final renders were clean. Six render attempts totaled about 17 seconds, while end-to-end times included substantial other work, coordination, serialized waiting and human review. Do not assign unmeasured time to inference or infer general model quality, speed ratios or cost. Preserve separate source, mechanical, visual and release gates. See the benchmark outcome and provenance in RETRO (RETRO_LOG, 2026-09-23).

In the 2026-10-01 full-set vote, GPT-6.1 Sol High won both critiques: the roof defect outweighed the sidewalk issue, and precise direction beat vague feedback. Housing was a tie, with forced preference for Astra Low; Mersea favored Astra Low for artwork approximation and layout, while neither was fully correct. This sample favors Sol critique and Astra modeling without changing routing or promoting production work. Prioritize substantive architecture over ancillary detail; inspect first-pass and final results separately (the housing eaves criticism was explicitly pre-fix). Treat owner examples as evidence, not an exhaustive motif checklist.

## Inspect the early coherent render before extended proof work

Bring the first coherent actual source render to the separate visual reviewer before extended refinement, proof collation or release packaging. Resolve visible form and composition problems while the change is small. Keep required independent gates and batch delivery checks; reuse unchanged evidence with its original scope.

**Measured capture-survival experiment:** after identity, construction and world readiness pass, existing planned stills may continue despite explicitly nonfatal post-load diagnostics. In 1412 source002's repaired native run, all 5/5 planned originals survived the two framing diagnostics in that one failed run, with zero capture retries. Keep the complete diagnostics, `ok:false`, exit1 and visual HOLD; fatal boundaries remain unchanged. This measures retained pixels and avoided capture-only retries in one eligible run, not total workflow speed or universal success. The earlier 006 retry remains separate evidence. See the completed 1412 source002 entry in [RETRO](discovery/RETRO_LOG.md).

## Validate the representation actually consumed

1234 site001 oriented clipped lawn triangles before Float32 conversion, leaving four reversed slivers and four projected collapses in the consumed data. The author checked final winding only for sibling1225. Orient and validate the final converted triangles for every changed target; retain nonzero fragments and handle exact projected collapse explicitly. A shared authoring function or successful sibling check does not establish the other target’s geometry.

The Building 2 first study repeated an older exact-cardinality guard pattern despite
the current rule against snapshot-count assertions. Review rejected wall/roof vertex
counts as validity gates; required indexed facade anchors, complete array strides,
finite geometry and source/receiver identity are the relevant safety checks. During
correction a model-session cap interrupted the edit after deleting the count constant,
leaving a metadata reference undefined. Check removed-symbol references after an
interruption and keep descriptive counts derived from actual data, rather than using
them to freeze legitimate world changes.

1439 mechanics002 falsely rejected133 retained roof0 contact rows because `int(shape_index) in allowed_landing_shapes` compared INT against JSON-loaded FLOAT IDs. Godot4.7.2 Array membership uses type-strict hash comparison. Validate that allowed IDs are finite/integral/in range, then normalize both operands to integer identity; keep the exact contact/source/support gate. A false summary flag is not proof of an absent contact—read the original row before diagnosing physics.

1303 roof005 passed emission, edge and collision-congruence checks despite self-crossing rings and overlapping near-coplanar triangles. Validate final rings after cleanup/grid conversion, then check coverage, overlaps and intended bounds in actual emitted native coordinates. Matching authored triangles or closed edges alone does not establish a valid surface. Distinguish a deliberate height transition with closure from duplicate surface coverage; keep checks focused on the affected geometry and preserve original failures.

Check the exact triangulation input after the last simplification or subdivision. In 1303 roof010, the zero-deviation check used an unsimplified ring while the builder later removed a shared junction; the consumed ring produced overlapping tops. Local polygonization into two components resolved that example, not the whole roof. Preserve shared junctions as topology constraints and bind ring/coverage checks to the final triangulation input and emitted decomposition.

YMCA001 sampled a height formula with a1.8m blend but did not split emitted cells at that breakpoint; native triangle interpolation spread the centerline offset transition over about4.0292m. A sampled function is not the resulting piecewise-planar surface. Check final emitted slopes/offsets at the affected junctions before describing the geometry. Represent a breakpoint only when that exact behavior is required; otherwise retain a valid smooth surface and correct the description instead of adding geometry merely to make old prose true. Independent contact and integrity checks remain separate. See the completed YMCA source001 entry in [RETRO](discovery/RETRO_LOG.md).

The 1202 changed-roof reader repeated the already corrected 1227 cross-run instance/RID equality mistake; 1234 then reused the corrected reader without repair or a native rerun. Use [compare_source_surfaces](tools/source_surface_comparator.py) for this shared decoded-JSON comparison: preserve exact keys, types, values and list order within each run; across runs exclude only direct record fields `instance_id`, `mesh_instance_id`, `mesh_rid` and `body_rid`. Nested fields remain significant. The caller must bind immutable inputs and assert expected source keys/counts; equal empty inputs prove no target coverage. The helper supplies no Float32 conversion, geometry, tolerance or acceptance logic. The first compatible review, M1234, used the exact unchanged helper with zero helper repairs; one external tag-intersection reader correction treated two triangle rows as one eligible surface. That correction was outside this comparator. The second compatible review, 1232 revision002, compared six full records with the same helper, zero helper repairs and no custom exclusions. Record comparator reimplementation/repair counts in the normal RETRO; retain reuse if neither is needed, and stop if broader exclusions or target branches are required. No speedup is established.

1303 material006's first aggregate array FAIL did not identify a channel. Later evidence isolated NORMAL as the raw/runtime difference; POSITION, NORMAL, UV and INDEX all matched when compared in the same runtime representation. In 1410 mechanics002, Godot JSON shortened arbitrary numeric values (for example `-283.86564000000004` to `-283.86564`), causing a strict `deepEqual` failure; string membership had also falsely marked all 28 original roof positions absent until both sides were reconstructed as Float32. Compare frozen source hashes for source identity and values in the representation actually consumed for native geometry/channels, rather than arbitrary serialized doubles or numeric strings. Preserve per-channel results and original failures; a serialization diagnosis cannot certify unrelated topology or mechanics. M1202’s reader later rejected a 15-digit JSON solver value against a Python double; canonicalizing **both** reported quantities to their consumed Float32 values restored the unchanged 4mm/1mm comparison. Do not canonicalize only one side or widen a physical tolerance to fix serialization. Keep the raw 1410 native-checker FAIL separate from any later exact-stream interpretation. Routine receipts and timings stay in RETRO.

1410 study003’s candidate/neutral self-comparison missed original live-builder tangent drift: omitted authored tangent inputs still yielded populated native arrays with different directions and handedness. Check preserved channel values against the actual original live-builder output in the same native representation, including tangent XYZ and W. Nonempty channels or a candidate-derived baseline cannot establish preservation. Reuse existing captured arrays and the affected preservation check; do not add a general audit.

Maceo’s changed-bucket helper compared native PackedVector3Array/PackedInt32Array bytes with ordinary decoded Arrays; Station48’s authority helper compared parsed JSON FLOAT arrays with INT literals. Correct values still failed. Construct expected values in the exact consumed container and element types, retaining strict equality and original failures. Mersea028 temporary pane diagnostic likewise assumed WorldHarness.visual_meshes() yielded nodes, but it yields Array records; property access aborted before capture and required owned-process cleanup. Read the complete helper return contract and an existing consumer before adapting a render loop: visual_meshes yields [Mesh resource, Transform3D, name] for geometry studies, with no scene-instance slot. Material overrides require actual source-bound MeshInstance3D traversal, not record unpacking. Check new comparison boundaries against the actual producer; a prior generic representation lesson does not make a newly adapted assertion correct. M1202 marker captures do not carry every whole-view field: use the actual capture `id` and full site snapshots for the corresponding checks. M1227 placement and saved-marker footprints must each pass; differing pixel corners alone do not invalidate invariant native camera/projector state. Preserve the raw reader failures and their scoped corrections.

1238 readiness001’s source-top-minus-margin test passed while all 12 emitted upper trims intersected emitted fascia by 23.5mm: trim Y/depth envelope was 8.269m and 0.068–0.134m, while fascia began at 8.2455m and spanned 0.015–0.265m. Derive clearance predicates from the complete actual emitters’ Y/depth/width envelopes, including a selected positive gap, rather than a source-top proxy. Preserve the held report and its bounded pre-render scope; this check does not establish a native render or whole-unit result.

1206’s far-right generated road edge lay on the actual aggregate road polygon while the included unnamed `path` centreline was 0.140732m closer than Mariner Drive. The frozen constructor gave `path` a 2m full width and Mariner’s `residential` way 6m: the edge was outside the path ribbon but at Mariner’s constructed edge. Attribute pavement from the frozen class width and constructed geometry, not nearest centreline alone; retain any absent per-triangle source-way label and do not turn a construction association into a surveyed curb claim.

1232 study 002 retained 36 inward closed-strip roof faces because its normals and consumed clockwise fronts agreed with each other; live equivalence preserved that defect. For these bounded closed strips, derive each interior from the actual unique vertices and check both supplied normals and consumed fronts point outward. Verify the sanctioned triangle reversal, render/collision congruence, cull mode and derived UV/tangent changes while keeping unaffected channels exact. Corrected 003 passed those checks; this does not establish roof walkability or invalidate unrelated historical evidence. See the completed three-unit source notes in [RETRO](discovery/RETRO_LOG.md).

1317 material001 replaced `source_color` palette inputs with raw `ALBEDO` constants and changed the intended warm boarding into a pale mineral-looking surface. Preserve color representation and conversion when refactoring shaders; material002 restored `source_color` inputs and actual whole/near renders validated the visual correction. Source intent alone did not establish the rendered result.

On 2026-11-13 the new app icon's size views were first made from the source PNG, but Godot 4.7.2's exporters load an icon through its imported texture (`_load_icon_or_splash_image`). With `process/fix_alpha_border` on, the import filled the master's transparent band from the art's grey anti-aliased rim, and the macOS exporter's Lanczos resize, which doesn't premultiply alpha, turned it into a light rim of up to 28 grey levels on every `.icns` size. The source-file views showed none. Make exporter-derived views through the same loader, check them pixel for pixel against one real export (here the web favicon and touch icon), and keep `fix_alpha_border` off for an image that only an exporter reads. The same round's 360 version lost the outer edge of the owner's outline: its `-channel A -black-threshold 0.2%`, meant to zero only alpha under half an 8-bit step, zeroed every alpha below fully opaque in ImageMagick 7 (one threshold value leaves alpha's at 100%). The review sheets compared the new icon with the old one, whose thicker outline hid the loss; the visual review found it against the owner's picture. Measure what an image step does to its output (here, the count of partly transparent pixels, which went to 0), and put derived art beside its source at matched scale, not only beside the version it replaces.

## Validate the final saved camera state

Maceo’s first SSE captures placed the camera0.310093m below unchanged LAND although the player was grounded: final upward aim followed earlier clearance checks and only process/render waits. Six post-aim physics frames let the stock SpringArm retract and clear LAND by0.159243m. Observe clearance and camera/land relation after final aim, physics response and the last capture waits; an earlier pose is not the saved view. Preserve controls and bad originals. Record small normalization differences as comparison data instead of inventing bit-equality requirements or retaking solely for logging.

w34313525's SSE camera was above adjacent-tile LAND by 1.951693 m, but an inherited player-tile identity assertion rejected that valid camera hit. A separate unfiltered camera-to-target ray hit a neighboring building, so projected target bounds did not establish visible frontage. Resolve the actual saved camera tile/ground from frozen source evidence, retain measured clearance even on identity mismatch, and require the intended first solid independently of projected framing. Keep public-side coverage distinct from whole-building bounds; do not alter terrain or exclude an occluder to make a helper pass.

1317 contact002 hit inside the intended sill face with a7.015µm plane residual but a3.188mm offset from the nominal aim center. The center-distance guard blocked the stock attempt despite valid contact geometry. Nominal mouse-aim precision is not geometry integrity: bind the actual first hit to the intended complete face/region, source and shape ownership, normal and plane, and keep center error diagnostic. Preserve stock camera/range limits and existing numerical geometry checks without adding or widening a tolerance. Retain the raw HOLD: a valid saved contact does not prove the stock rejection that was never attempted.

## Check actual support through the affected motion

Station48 mechanics001 failed stock ascent although the catalog route matched the source flight within7 mm. The first square rise was about0.192 m (later rises0.165 m); capsule deflection is plausible, not a diagnosed collision cause. The corrected visible/native continuous28.6-degree metal access profile stayed inside the existing footprint, and mechanics002 passed actual ascent/descent, four approaches, spray and active released supported REST before SAFE. Preserve the failed HOLD, source route and stock controller; check the complete approach/contact/destination in the actual world before claiming walkability. Native equality alone cannot supply that proof, and a playable continuous incline remains production inference rather than as-built discrete-stair fidelity.

1395 continuation-two review initially elevated an offline 4 mm comparison into a support HOLD for two reconstructed positive gaps of 4.034/4.411 mm. The actual `current_cross_leg`/`_rest` contract required destination arrival, supported released rest, no recovery and the destination predicate; it contained no 4 mm rule. The reviewer withdrew that invented gate without another engine run, preserving the observations, reconstruction precision limits and original failed receipts. Cite the applicable mandatory criterion before turning a diagnostic threshold into HOLD; label narrower diagnostic comparisons explicitly and never silently relax a real acceptance gate. See the corrected continuation-two technical-review clarification and attributed entry in [RETRO](discovery/RETRO_LOG.md).

1397 mechanics005 kept all sampled support valid but failed four door corridors after unrecognized foundation/lower-wall contacts: continuing held-forward input drove the capsule into jambs. Bind the intended closed-assembly stopping surfaces before motion; adding contact identities afterward cannot erase later drift or prove an unperformed retreat. Its two short-connector routes had outside seam midpoints but inside-footprint start extensions. Preflight complete exterior capsule paths, not just midpoint/source identity, and compute spray aim from the actual terrain-settled camera pivot before assigning the route.

1397 mechanics004 reported a29.123 mm capsule-to-LAND gap while its unchanged visible wall-bottom strip supported the capsule within0.170 mm. The helper bound only foundation/rail tops and rejected the real body-qualified wall240 contact. Reconstruct all relevant native local supporting surfaces and preserve body+shape+role identity before interpreting a selected-surface distance as a physical gap. Keep strict tolerances and raw failures; adding the omitted strip qualified current73 samples but did not explain earlier001/002 rail4.271 mm failures. A semantic `wall` role can contain a valid upward top; `on_floor` alone still proves neither geometry nor attribution.

1224 retained raw PASS/on_floor and camera checks while actual node and PhysicsServer transforms showed a 174.535 mm downward displacement and 174.449 mm recovery during the door retreat. The 501 synchronous snapshots corroborate real native motion, not merely a rendered offset; they do not expose the internal snap call or establish its cause. Independent support remains HOLD. Review the affected trajectory, support geometry/contact identities and destinations together; floor/camera flags alone cannot establish sound support. Preserve the stock controller, capsule, terrain and failed records. The separately approved three read-only reconstructed motion queries are diagnostic hypotheses, not an engine-call capture or gameplay fix.

1226’s 925 retained motion rows qualify under the unchanged 4 mm support, route, camera, braking and destination predicates, although its 53-row screen return has zero direct slide-event rows. `is_on_floor` reads floor state; `get_slide_collision_count` reads the motion-result array, and floor snap can establish support without appending a slide event. Retain geometric qualification and wrong-support contact rejection, but do not require a positive event count on every return. The original raw HOLD remains unchanged: corrected DERIVED route qualification and three later actual spray callbacks are separate evidence. Future full movement drivers must retain every route while omitting only incidental `and land_rows>0`; never reuse the spray-only outer schedule as a full campaign. See the accepted 1226 technical review and its bound original HOLD/derived evidence.

## Whole-building quality and bounded visual iteration

The 1232 production review accepted recognizable frontage while explicitly tolerating simplified roof finish, brown terrain and opaque glazing; the winning isolated benchmark instead owned roof, materials and immediate landscape as one composition. Its code was not integrated. This is evidence of a scope/acceptance mismatch, not proof of a global geometry ban or a model-speed cause. Use a whole-building art owner and compare the actual-world result with dated real-world references for believability and recognizability, without requiring one-to-one reconstruction. The owner clarified that the benchmark is a historical experiment, not an author prompt or acceptance target. The owner corrected overly specific door feedback: translate individual defects into broad artistic direction about believable architecture, depth, materials and composition, then let the artist diagnose solutions. Concrete defects are evidence, not a universal door/window recipe or per-house checklist; substantial recomposition may be warranted. Keep texture-only and normal-repair preservation rules local to those tasks. First coherent source pixels precede completed independent review/export within one bounded authorization; focus technical review on changed risk seams and retain independent promotion gates. Report visible quality before historical counts. The owner subsequently deferred bespoke tree modeling to a future vegetation-asset pass. The benchmark’s trees are not a requirement for the current building retry: assess architecture/materials, allow simple ground treatment and retain existing world vegetation without commissioning custom trees. After architectural005, the owner said “yes this is better” and authorized publishing these harness changes. This is a qualitative outcome for one isolated study, not proof of universal causality or speed; study code/art remains unpromoted.

## Settle physical-object association before transferring facade details

The inherited 1410 source notes assigned the nearby 1412 paired-garage/two-stair composition to 1410. D’s first acquisition correctly confirmed only the requested pano/date and explicitly left the address association unresolved. Frozen-footprint/first-hit checks and the corrected 166.5° view separated foreground 1412 from background 1410. Before borrowing facade modules, bind the visible physical object and face to existing source geometry and camera/ray evidence; a panorama’s nearby-address label or architectural similarity does not establish that join. Preserve occlusion and unknown details instead of transferring them from a neighbor. A readable building number may corroborate the result but is not a required gate. A subsequent ENE view independently confirmed two stairs on the actual 1410 target; that later evidence does not retroactively validate the original neighbor pixels.

## Start a new agent turn for every new assignment

New Maceo review requests sent through `send_message` did not restart the completed reviewer. Actual metadata measured 806.169 seconds between completion and restart; ROOT and authors repeated the same dispatch mistake while other authoring continued, so the interval is not whole-team idle time. Use `followup_task` for every new bounded assignment, busy or idle, and `send_message` only for active-work status or clarification. This fixes the observed wake-up failure without another monitoring layer or a claim about total workflow speed.

During the Mersea dining handoff, ROOT interrupted the prior author and revoked its authority, but a subsequent source read found pending furniture/screen edits with a 2026-10-10 01:08:55 modification time. Whether a pending tool finished late or its delivery was delayed remains unknown. Interrupted status alone does not prove writing has settled. Before transferring ownership, inspect the actual source, live process identity and retained tool terminal state; reconcile arriving changes before the replacement writes. Preserve those changes and failures rather than restart or overwrite from agent status alone.

During Station48 closure, repeated followups to busy reviewers did not produce final verdicts; the cause is unknown. Explicit authority revocation, preserved source and process preflight, and a fresh bounded owner subsequently produced the access correction and final independent decisions. Coalesce a written-fix handoff before recheck; if ownership must transfer, verify settled source and terminal/PID state first. Try this as one reversible coordination change and compare duplicate followups at the next checkpoint, without a model-performance claim or automatic retry/escalation ladder.

## Choose the next useful work after a held pilot

During the 2026-10-16 Building 1 work, completed scoped reviews and explicit next-scope decisions repeatedly ended in coordinator holds until the owner prompted continuation, despite authorization to keep completing the building. The reviews were necessary; treating their handoff boundaries as the end of authorized work caused the stall. Consume the actual result, preserve the shared level and mandatory gates, and dispatch the next concrete authorized review, validation or correction before ending. Renew an exhausted finite tranche within existing authorization or redirect; ask the owner only for a genuine unresolved decision/resource boundary. No reminder timer or new approval framework is needed. See [the continuation rule](AGENTS.md#continue-authorized-work-across-routine-handoffs).

The isolated1220 material-finish pilot passed technical preservation but received
a separate visual HOLD: additional microsurface detail did not establish a useful
whole-view improvement. A failed finish pilot does not automatically make another
finish iteration the next priority. Use the owner's current need and the already
ready source/delivery work to select one bounded next step. Keep the pilot outside
accepted batch inputs until its own visual issue is resolved; do not turn minor
material contrast, helper line counts or subprocess seconds into a workflow-speed
claim. Existing shared helpers and dynamic target specifications remain reusable;
no generic refactor is implied by this lesson.

## Individual verification does not require individual authorship

The owner identified that similar housing was being treated as independent building work despite reusable shared structure. Per-building acceptance establishes each instance's identity, fit and quality; it does not require separately authored geometry or copied scripts. Before a new building, compare its observed structure with existing family assets, reuse a suitable shared base with semantic instance variants, or briefly explain the structural mismatch in the ordinary task note. Improve a weak shared base rather than treating older quality as a ceiling. Keep routine status concise and preserve required formal evidence bindings only at their actual contract boundaries.

Northpoint readiness on2026-10-10 incorrectly treated1229 as detached-only/plain and1232 as solely the legacy quality model. The actual WorldLoader → housing_family_live_attachment → housing_site_family chain registers both in live_instances.json;1232 also retains external quality roof/ground. Before authoring, trace the final loader, registration, instance config and post-load attachment together. Catalog adapter or detached-prototype status alone cannot identify the final visible/native producer. The completed mixed-native proof covered retained roof and appended ground/support explicitly; require positive coverage of every actual producer without weakening the regular family guard.

The housing-family A/B extraction initially lost existing story/step trim and screen character across several instances. The final shared correction substantially restored these details and 1221 roof variation, while five regional studies and 1229 roof/apron fidelity remained incomplete. Compare family instances with both their prior art and actual references; preserve semantic variations instead of flattening them to shared defaults. This is one provisional experiment, not universal family acceptance or a new gate.

The targeted reference pilot separated evidence gaps from execution gaps: a new 1204 angle revealed specific left-end openings, while its central motifs and 1229 roof/apron already had sufficient pixels. Direct 1394 imagery confirmed one written family match; extra 1397 views mainly corroborated extent and left attachment/receiver ownership unknown. Ask what architectural decision another view could change, reuse relevant originals, and stop when the question is resolved or information gain ends. Four distinct views and 219.6 seconds of acquisition-through-gallery time support this bounded method, not a per-building quota or a workflow/token-savings claim.

## Preserve required reference standards after browser failures

On 2026-10-07, B2 black captures had been called unavailable without reading Maps state. A bounded same-browser reproduction exposed the explicit “No Street View imagery available here” message for that requested coordinate; known full Station48 and B3 locators rendered dated exterior pixels in the same session. The demonstrated workflow fault was saving before verifying viewer state, not a proven GPU failure. Use `tools/browser capture` to wait for stable panorama/date state and screen out black/flat saved viewer pixels; inspect actual target/side/date afterward. Empty pano IDs, black frames and HTTP success alone do not prove availability or absence. Preserve rejected attempts, distinguish explicit per-view unavailability from unresolved loading, and keep full-locator/UI recovery within the assigned navigation budget.

The hangar comparison substituted 2003 HABS photographs after headless/API-locator Street View pages rendered black. The owner required Street View; a headed browser with the full validated panorama locator immediately recovered dated November 2025 pixels. Because both browser mode and URL form changed, the precise failure cause is unproved. Verify the actual required imagery, resolved date and target association before artist dispatch. A browser loading failure does not establish unavailable imagery or justify a weaker source. Diagnose viewer readiness once, then report the blocker if unresolved. Archival imagery may supplement, but must not replace required contemporary views.

The same failure recurred for the Bulgarian Wall neighbor on 2026-10-03 UTC: coordinate/copied-pano deep links had produced black frames, but a fresh headed session entering Street View from the actual Maps pin and road-coverage UI immediately returned September 2025 imagery. Avenue D and Chinook Court supplied March 2025 opposite-side and complete-frontage views, establishing 1445 Chinook Court / w95934121. This repeats the existing lesson, not a new evidence exception; the precise earlier failure cause is still unproved. Apply the headed UI fallback before declaring imagery unavailable, preserving failed originals and actual resolved panorama/date/location.

For Building 600 on 2026-10-04, the initial headed session returned photometa 500/tile 403; a fresh headed session then returned coordinate metadata and tile HTTP 200 but still showed a black viewer. Navigating that session to the complete resolved `/maps/@lat,lon,3a,.../data=...!1s<pano>...` URL rendered September 2025 exterior pixels, and the normal rotation control worked. No browser package, GPU option, proxy, account or access-control change was needed. The precise cause is unproved because session freshness and URL/initialization state differed. After the required UI fallback, inspect network and actual saved pixels; if coordinate/API startup remains black, try the actual full resolved panorama URL once in a fresh headed session before declaring a blocker. HTTP 200 or a resolved pano ID alone does not prove a working viewer.
A subsequent same-session test also succeeded through the actual Building600 place card: enable Street View, click blue Avenue M coverage, then rotate toward the target; the saved September2025 `L_00cDY02FaeZrVa3MCCsg` pixels confirm that route works. Headless was not tested in this round. Use `tools/browser` for the private headed Weston lifecycle and retain its terminal handle.

## Condition small polygon calculations locally

The housing roof clipper produced thin positive-area triangles at large projected
coordinates. Float32 cross-product area cancellation initially hid them; then
Godot triangulation rejected them. Compute signed area with origin-relative scalar
products and triangulate translated coordinates while applying indices to the
original points. Remove only exact duplicate vertices; retain errors for positive
area failures. Round2 run 004 preserved the pieces and passed; 001/003 failures
remain evidence. Do not label tolerance-based area loss as zero-area cleanup.


## Check winding when reusing source triangles in generated meshes

The finishing-refinement 001 copied correctly placed area triangles into the
shared SurfaceTool builder, but their ordering produced downward-facing ground.
Native execution passed while the parking/walk was invisible. Preserve source
positions and check the destination builder's winding convention before capture;
002 reversed only those triangles and made them visible. Correct visibility did
not settle composition: the rear walk also needed to account for stepped entry
paths, addressed separately in 003.

## Probe exposed geometry and keep completion claims stage-bound

The shared-family live integration retained positive clipping triangles, but its first-face ray sampled a 20 mm² fragment; a later wall centroid was 0.255 mm below actual land while the triangle's upper portion remained exposed. Neither miss demonstrated a usable wall gap. Select stable interior samples against canonical world terrain across chunk boundaries, keep all rendered/contact triangles, aggregate read-only failures, and explicitly leave tiny or unsampled regions unproved. Do not add collision backing solely to satisfy a degenerate probe. Ground overlaps require verification against the actual hit owner's triangles; wall and roof source ownership stays exact.

The same run series exposed two completion hazards: visible MeshInstance nodes can have null meshes, and real reload re-emits world-ready signals. Count empty meshes as zero geometry and make runtime signal connections idempotent. Build a successful final receipt only after its required stages complete; a native exit of zero does not override engine errors. Reuse independently reviewed completed subsets without relabeling their failed parent runs as passes. Keep historical builder topology separate from current visible/active topology after an adoption hook.

When a JSON topology binding is consumed, compare the same keys and exact finite integral numeric values rather than Dictionary representation equality: parsed JSON floats and native integer counters can describe identical counts. Reject fractions and wrong types; do not repair this with truncation or tolerance.

Hawkins mechanics001 exposed lost collection through dictionary/cast `PackedVector3Array` mutation; source review had missed that producer behavior. Collect into typed local arrays, then assign completed arrays into the dictionary, and bind the actual nonempty consumed output. Collector-only002 retained63540/36 face streams and completed its raw scoped cases. This extends the existing producer-representation check, not a new validator/test gate; independent final interpretation remains separate.

The shared-family release adaptation exposed two external-contract assumptions: two physics frames did not establish deferred world readiness, and an editor-mounted full-world loader intentionally required raw source files excluded from the PCK. Wait for actual validated/failure state with a deadline, and check the executable feature boundary before reusing a loader. Preserve failed attempts and distinguish repeat-run native success from an unproved cold-start guarantee.

## Match Godot triangle winding at the actual emitter

Housing expansion004's new draped parking apron passed a conventional positive-cross-product normal preflight but was backface-culled by Godot SurfaceTool. The existing shared roof producer already used clockwise triangles and explicitly reversed positive-Y cross products.005 reversed the new ground triangle order and the apron became visible. For procedural ground, validate winding against the actual producer's convention (Godot clockwise here), not a generic mathematical upward normal; inspect the first actual render before claiming surface coverage. Preserve the failed run and treat visible fit separately from contact verification.

Mersea study002 repeated this failure on an invisible stair nosing ramp: the
mathematical +Y triangle order was emitted into Godot, and the stock player
stalled on supported land before climbing. The second route also placed its
bottom inside a neighboring frozen footprint. Before a ramp run, check the
actual emitter's clockwise front face and compare the full start/flight/end
route with adjacent source polygons; a visually clear platform does not prove
its test approach is on open land. Failed fit002 remains retained.


## 2026-09-29 —1439 collision coordinate representation

In the reviewed1439 experiment, recentering the same LAND body at(-296,0,17), with366 byte-identical world vertices and unchanged filters, resolved the prior retreat dip across the original133-row approach/retreat campaign. World-equivalent collision coordinates can affect an observed native contact outcome; preserve body identity, world geometry, original route and exact teardown when testing this possibility. This is route-specific evidence, not a universal Jolt root cause or approved loader change. See `evidence/building-quality-drafts/2026-09-29/1439-quality/local-origin009/INDEPENDENT_REVIEW.md`.

## Read only the fields needed for measurement and assembly

The 2026-10-02 blind modeling capture/assembly executor over-read broad source files and session metadata. At HTML-ready, its observed uncached input was 124,475 tokens versus 84,479 for both authors combined; this as-of comparison is not billing or proof of cost attribution. Use standard JSON parsing to select only required session identity and token fields, strip embedded base64 before reading HTML template structure, and read relevant source excerpts. Preserve the required evidence without adding a workflow gate or report. See the named shootout_capture_61 entry in [RETRO](discovery/RETRO_LOG.md).

## 2026-10-01 PDT — Review actual reference sufficiency before artist dispatch

The owner found the Mersea images insufficient for the planned modeling assignment. ROOT initially prioritized Street View for this public restaurant; recovered evidence showed only four useful architectural exteriors among twelve official JPEGs, and browser captures included a duplicate panorama, a wrong-target field and a loading frame. Roof/overhead and clear overall-layout coverage remained missing; no Mersea artist had been dispatched. ROOT’s source priority and coverage assumptions failed to establish what the retained pixels supported. ROOT must apply the [reference-sufficiency review](.agents/skills/building-texture/SKILL.md#reference-sufficiency-before-authoring) to the actual image set before artist dispatch or continued authoring, then request targeted better evidence for important remaining structural questions. Choose sources suited to the place instead of equating source choice or image count with coverage.

## Match representation to physical meaning

Mersea's procedural-only 15-minute shootout brief encouraged mesh paint; that restriction is not general quality policy. Owner-authorized material/Decal refinement using authored opaque wall albedo on existing corrugation improved the private visual result. Choose representation by the task and physical meaning: painted art belongs in a material or decal; existing geometry supplies relief.

RGBA presence did not guarantee opaque navy: two transparent generated outputs retained holes. Spatial alpha checks caught v2 before another engine run; opaque RGB resolved this instance. Validate intended asset properties and first-render orientation—the initial projection was upside down. This does not reject transparent textures generally or add a gate, framework or timing claim. Independent gates and pending contract approval remain separate; private visual PASS grants no production integration or release.


## Preserve semantic roles independently of sibling names

The Bulgarian Wall / 1445 Chinook integration classified meshes by `Node.name`. Godot auto-renamed repeated siblings, so later driveway/tread meshes escaped intended exclusions and stair treads became wall contacts. Actual stock ascent stalled on those contacts; descent had long airborne intervals. Preserve an explicit semantic label when constructing each mesh and use that metadata for role selection, with the intended positive coverage checked in the existing source review. The corrected 34-tread exclusion restored supported descents; both upper-landing ascents remained held at that stage, so fixing classification did not establish full stair acceptance. Native ordered geometry equality proves the consumed shapes agree, not that they received the intended role.

## Check junction end planes when combining solid building modules

Building 600's roof edge initially coincided with red portal surfaces, causing
pale slivers in actual gameplay captures. After a full-height classroom return
was added, source review found a second coincident roof-end/return plane. Bury
concealed component ends within their receiving solid or omit concealed faces;
compare both material ownership and exposed planes before capture. Collision
solidness alone does not establish clean visible junctions. The final roof end
was recessed 0.18 m into the existing 0.36 m return without changing passage or
ground-contact geometry.

## Serve remote visual galleries over loopback HTTP

On 2026-10-04, VS Code's integrated browser rejected the Building 600 comparison
at `/tmp/b600-three-model-comparison/index.html` as outside the trusted folder.
Serving that directory on `127.0.0.1:8765` and using a VS Code forwarded-port URL
provided verified HTTP delivery without changing trust settings. Checks returned 200 for
the index and an original image; actual browser inspection confirmed all 15
images loaded. The observed restriction concerned remote-file delivery, not a
broken gallery. For future outside-workspace HTML artifacts, choose an available
loopback port, verify the actual page/images, and retain explicit live-server
ownership until viewing is finished. Port 8765 was this run's choice, not a
requirement. Keep reference privacy intact; do not move photos into Git/game as
a delivery workaround.

## Separate spatial footprint binding from business identity and sign text

During Mersea study004 the owner questioned “Gold Bar” as a separate destination,
then acknowledged the relation after ROOT verified Mersea's Golden Hour Bar
collaboration through official primary pages. The initial wrong-business concern
was not established. A frozen footprint match, a business collaboration and an
exact sign transcription remain separate claims: the authored “GOLD BAR • MERSEA”
text was inferred, not transcribed. Verify readable branding from source pixels
and provenance; distinguish a dated partner brand at the restaurant from its
separate destination, and do not treat the owner's initial question as proof of
misassociation. Preserve completed unaffected evidence while resolving identity.

## Preserve task-specific routing through harness resumption

During the 2026-10-05 Mersea study, the modeler stopped when generic AGENTS Claude routing was re-injected as a newer message, despite the owner's explicit Astra Low modeling and Sol High review override. The canonical routing text lacked that active exception. Record task-specific owner overrides beside the general defaults, including scope, and carry them through resumptions; repeated generic instructions do not imply the owner revoked an explicit override.

## Distinguish reflection availability from convincing glass

Mersea007 matched probe intensity0/1 produced only slight ordinary-glass brightening; one temporary opaque neutral reflective pane showed blurred courtyard colors. Reflection data was contributing, but material opacity/scattering and an empty shell still prevented convincing glass. A shallow backing then removed the through-view but read too dark and opaque. Check a bounded matched optical pilot before wider capture sets; never promote a diagnostic metallic pane as glass or treat elimination of one defect as whole-material acceptance. Rendered-frame waits are not direct probe-ready readback.

Mersea008 incorrectly reversed valid one-sided curtain triangle winding while trying to brighten cloth; the first pilot reduced the cloth to broken edge marks. Independent local-normal/transform review identified the reversal, and restoring the original winding restored visible pale cloth in the second render. Check the exterior normal under the actual positive-determinant facade transform before reversing a one-sided surface; brighter albedo cannot fix backface culling.


## Judge glazing at its actual view angle and reflected context

Mersea study011 measured the actual pilot pane normal and gameplay view: N·V=.588 gives approximately 5.14% Schlick reflectance for F0=.04. Both reflected-direction scene proxies contained architectural contrast, while the bar's surface and probe-origin proxies saw different nearby objects. Earlier review over-weighted a sharp readable mirror image; ordinary glass at this angle can have subtle reflections. Check actual angle, transmitted/backing composition and probe parallax before requiring stronger reflections or tuning gain. Scene-context proxies are not cubemap readback or readiness proof, and a dielectric Fresnel estimate does not describe a metallic bar. A box-projection experiment must be judged in matched pixels; an outdoor proxy box is not a measured enclosure.


Mersea study012 launched the shared driver with `--path game`, but this repository's project root is `.` and its preloads use `res://game/...`; the invocation failed before world load. Copy the maintained complete donor command and cross-check its working directory, project root and script resource path before launching. Mersea031 also lost its first overhead attempt to --overhead=value: the shared user_args parser requires separate --overhead VALUE tokens. Check the actual parser and copy its supported argument form before a new option launch. A wrong-root failure still consumes the bounded invocation budget; retain its log and use a fresh output path for the corrected run.


## Normalize primitive face coordinates before finite material masks

Mersea study016 assumed BoxMesh UVs covered 0–1 on each face. Godot's BoxMesh uses a 3×2 atlas; the resulting glass-edge deposit mask missed right/bottom edges, and the stated brush-band scale was twice the actual front-face count. Check the actual primitive UV layout and physical span before authoring finite edge masks or quoting feature scale. The corrected mask uses per-face coordinates; this fixes semantic coverage, not visual quality by itself.

## Preserve the open/occluded balance when adding window depth
Mersea017 connected shallow backs and inclined returns correctly, but independent gameplay review found the repeated full backs recreated opaque display panels and a closed sectional shutter. Geometry containment and removal of empty-shell sightlines did not establish glass quality. The partial-back revision recovered openness while retaining visible perimeter depth, with finish still unresolved. Compare the complete glass/cloth/reveal/transmitted-view balance in the first front and oblique render; do not default to identical full backing across every bay.

## Light receiver masks do not isolate reflected context
Mersea018's temporary key selected only tagged bar metal with render bit8. Independent A/B still found new gold rectangles in pavilion panes: existing probes can capture the illuminated geometry and apply it elsewhere. Also, observing UPDATE_ONCE after its mode switch does not prove its cubemap had finished capturing before a subsequent light change. Label such a test added incident-light response with possible reflected contributions, not specular-only or guaranteed unchanged context; inspect a neighboring reflective context view.

Mersea019 lost its first bounded capture to a mistyped Environment enum before world load. Check unfamiliar static constants and property names against the installed engine commit API before launching; a correct conceptual plan does not prevent a parse failure. A temporary in-memory PackedScene resource override also needs a retained strong reference until the actual instance loads, plus logging of the live environment; a resource-cache assumption alone is insufficient.

## Check pinned dependencies in the actual worktree

Northpoint suite001 repeated this omission: all49 island fits passed before missing earcut/polygon-clipping stopped Node checks. Pinned repair and full suite002 passed. Copied donor .godot cache also omitted Mersea imported textures; clean island evidence required import repair. Before expensive runs, check required packages and actual imported destinations in the executing worktree, not another checkout or the presence of a cache directory. Preserve target-scoped usable captures and replace only compromised evidence.

Mersea021's full suite passed its Godot stages but failed Node validation/determinism because /workspaces/content-main lacked earcut and polygon-clipping, despite devcontainer post-create running npm ci in its primary checkout. Existing-lockfile npm ci in the actual worktree resolved the prerequisite; the authorized full retry passed. Inspect dependency installation in a new worktree before expensive complete checks, preserve the pinned lockfile, and distinguish missing tools/packages from source-data failures. Building1 Opus005 repeated this on2026-10-16: its isolated art checkout passed all engine/island checks before both Node tasks failed. Check package resolution in the actual study and integration worktrees when creating them; primary-checkout setup does not populate sibling worktrees. The shoreline rollout repeated it on 2026-11-05: a render worktree made for engine runs later served as the suite tree, and all three Node checks failed on a missing earcut after every engine stage passed.

## Update behavioral configuration checks with an approved configuration change

Mersea024 applied the owner-approved procedural Sky but the first full suite still required the previous COLOR ambient source and zero sky contribution. The resulting failure was an obsolete contract, not a missing runtime Sky. Before running the suite after an approved configuration change, inspect the corresponding behavior check and require the new usable resource path (here, actual procedural Sky with active ambient/reflection sources and positive hemisphere energy). Preserve unrelated behavior checks; do not skip a failing case or add pixel/color snapshots to force a pass.

## Check decorative motif height against visible platforms

Mersea025's first lower service rail used the wall-local bottom and was hidden below the existing platform. The source base was3.14m while actual supported platform top was3.9081m; the initial local.225m rail could not appear above it. Before the first render, compare the full detail bounds with both local terrain and raised visible/support surfaces, then check the intended gameplay sightline. Moving the decorative rail above the exposed sheet foot preserved contacts; this was a geometry-visibility revision, not a camera setup repair.

## Preserve thread storage for delegated CLI reviews

Study026 selected `codex exec --ephemeral` for an ad hoc visual review. Required child delegation failed with `invalid thread-store request: no rollout found`; the parent then waited without a reviewer. The authorized persistent replacement produced an actual `SubAgentActivity` started record and named child spawn result. Omit `--ephemeral` for orchestrators that delegate, forward private image paths to the child for actual inspection, and verify spawn identity plus terminal/verdict separately. A role label does not override the root-only orchestration boundary.

## Opaque decoration must preserve visible spray receivers

No longer required (owner, 2026-11-06): spray is not a [building check](AGENTS.md#what-done-means-for-a-building), and a tag hidden behind decoration is accepted. History: Study032's nonreceiver fascia and soffit hid wall-layer2 receiver boards, and Study036 rebuilt that construction as same-source wall geometry. Still useful: mount raised lettering from actual mesh AABB bounds rather than a fixed font-dependent offset.

## Compare site axes and furniture groups directly

Mersea042 owner satellite feedback exposed bocce lanes aligned to the wrong container axis and all long tables on one side of the planter despite prior broad-layout PASS. Compare actual north-up reference/render lane axes and relative furniture groups explicitly, not only roof footprints or regional greens. State image-date/anchor uncertainty; retain frozen building identities, infer reversible site placement, and verify changed furniture-support routes with the stock controller.

## Launch an engine as the tracked background command
Northpoint1227 printed functional PASS but remained alive in futex wait; owned SIGTERM later produced terminal143. Keep the original handle until actual terminal and owned/global process absence, and record functional success separately from shutdown success. A tool timeout or printed PASS is not slot release.

Judge slot capacity by per-job slowdown against solo, not by mismatched pair wall time. In the two-slot trial (2026-10-17) a 1.4× pair-throughput target looked missed (pair wall time gained only 1.15–1.20×) because one job was five times longer than the other, while each paired job ran just 0–7% slower than solo. Measure rather than assume contention: in the three-slot trial (2026-11-03) concurrent `building_shots.gd` jobs ran 9% (2-way) and 14% (3-way) faster than solo. The cause is unverified; GPU clock scaling under light load (DPM on `auto`, CPU `powersave` governor) is plausible. Time each job against a fresh solo run on the same tree before choosing a slot count, and measure the longest timed job (the island test) separately.


Building 3's first baseline wrapped `tools/godot` in `( … ) &` inside an already-backgrounded tool call. The tool reported completion while Godot was still rendering, and the real PID had to be recovered and polled before its EXIT 0 counted. The cause was the double backgrounding, which detached the engine from the tracked handle. Make the engine (plus its exit-status echo) the background command itself, record the actual Godot PID, and treat only that process's exit and absent Godot/Weston processes as terminal evidence.

## Judge code drift from the complete snippet

During the Building 3 first-study review, a reviewer inferred code drift from a truncated excerpt. After inspecting the complete snippet and diff, the reviewer retracted the finding. Before a CODE HOLD claims missing or changed code, read the full function or the actual `git diff` hunk. A truncated tool view is not evidence of absence. Retain genuine findings from the same review.

## Visible MultiMesh checks need actual rendering

Building 3's shared headless fit printed PASS with origin-contaminated bounds,
sparse samples and three remote approaches. The unchanged rendered invocation
restored the local bounds, meaningful surface coverage and four native wall
contacts. This matches dummy-renderer MultiMesh identity readback; the original
run did not log each instance getter, so that individual readback is inferred.
Run these visible-geometry checks with rendering and fail closed on headless
use. A missing source-wall ray hit is not zero distance or arrival evidence;
report required approaches and their actual contacts, retaining failures.

The 2026-10-25 web prebuild's headless source/reload comparison passed, but both
sides shared the Dummy renderer, so that did not establish faithful vegetation
MultiMesh serialization. Bake with actual rendering and compare its saved/reloaded
resources before visual review. This is a proof-scope limitation, not a measured
corruption claim for that bake. Explicitly pair Compatibility with opengl3:
tools/godot otherwise supplies its default Vulkan driver.

## Unsafe test state must survive across units

Independent review found that BuildingFit reset its unsafe flag on every unit
while the island loop continued unconditionally. That could resume movement
after a setup, recovery, active-rest or safe-final failure. Latch unsafe state
for the driver's lifetime, refuse later checks, and stop the caller with the
remaining units explicitly untested. Ordinary fit failures may continue only
after supported, input-released, stopped active REST and safe teardown; a new
unit must never clear an unsafe result.

## Preflight approach starts without weakening actual support checks

Building600's fixed AABB-plus5 m east start landed on a neighboring roof,
not on the target's approach ground. Select a bounded same-cardinal alternative
using native support and stock-capsule clearance before placing the player;
then still require the complete actual approach. The first repair left the last
5 cm of settling unqualified, and a later0.7 contact cutoff omitted floors the
stock48-degree controller accepts. Inspect actual settled native floor contacts
before forward input, deriving eligibility from the real up_direction and
floor_max_angle; any unknown or nonwalkable floor support remains unsafe even
when another ground contact is valid. Keep active rest and safe teardown on HOLD.
The1220 west setup later passed central-land and above-ground capsule queries
but settled on adjacent FamilyContact_ground. Preflight the complete native
body descent and near-rest contacts before placement, including the capsule's
shape offset and safe margin; a clear central ray does not qualify its footprint.
Reject unknown or nonwalkable contacts before trying another bounded candidate,
while retaining the actual settled-support gate as the final check.

## Distinguish collision shape objects from native shape indices

The architectural-route repair passed source review but failed Godot4.7.2 parse
before any fit: KinematicCollision3D.get_collider_shape returns Object, while
our allowed native shape-index map requires int. Use get_collider_shape_index
for that mapping and preserve the per-subcontact index. Check the actual API
return type when connecting physics identity helpers; method names alone are
not sufficient. The failed engine was stopped and remaining cases were not run.
Official API checked2026-10-07: https://docs.godotengine.org/en/stable/classes/class_kinematiccollision3d.html

## Keep predictive floor transport local and identify the actual contact

1394's corridor filter rejected three lanes at native canopy contact points
Y5.575, while local ground plus the stock capsule height is about4.7 m. The
helper extrapolated a local floor-contact normal over the entire remaining
route; missing intermediate pose/slope rows leave artificial upward travel a
code-supported risk, not a proven runtime cause. Bound transport locally and
refresh native support after each short sweep, retaining query pose/motion/travel
and contact point on rejection. A mixed FamilyContact_support shape contains
many meshes: body/shape identity alone did not establish the earlier inferred
post as the corridor obstruction. Preserve actual stock movement and REST gates;
more candidate lanes or a source CODE PASS cannot establish a runtime repair.

## Qualify native ground by producer semantics, not only terrain ancestry

The post-source59 suite rejected every source66 west start before descent because
FamilyContact_ground lacks the nonbuilding parent feature_kind required by the
shared predicate. Its live producer explicitly groups parking, footway and entry
path tops separately from roofs/support. A source-bound, active native ground-role
qualification let focused11384 select the2 m footway start and complete all four
stock approaches with active REST/safe final; the5 m canopy remained rejected.
Require the proven production scope, matching source identity, nonreceiver ground
role and supported native shape, then still evaluate slope, full capsule descent
and every settled support contact. Neither a body name nor a ground label alone
proves traversability; unknown/support/roof contacts remain ineligible.

A separately source-bound rooftop component needs its proven parent support
context rather than blanket roof eligibility. Review43079 found that qualifying
setup, prediction and final REST still left active walking floor subcontacts
unchecked. Trace the same native body/shape/point/normal qualification through
each active physics wait, retaining mismatch HOLD through safe teardown; do not
require incidental slide events every frame.

## Validate diagnostic entrypoint grammar before world loading

The island batch parser and later integrated single-building review exposed the
same failure: recognizing only a diagnostic-name prefix lets malformed flags
fall through to normal movement. Validate each entrypoint's complete supported
flag/value grammar before loading, consuming filenames as values and rejecting
unknown, duplicate, missing or conflicting options. A corrected sibling parser
is not evidence for another entrypoint. Verify rejection stage separately from
valid-argument arrival at the existing renderer guard; those probes give no
movement or fit credit.

## Collect owned nodes before freeing a descendant tree

Chapel study001 iterated a descendant snapshot and freed its StaticBody parent; the later child entry was already invalid when tested with `is`, causing WORLD_FAILED before screenshots. Collect supported owner bodies while all nodes are alive, validate direct-parent ownership/no nested owners, then remove/free them after traversal. Study002 used that order and loaded/captured successfully; this establishes the cleanup repair, not geometry or art acceptance.

## Trace separately scored rooftop support before changing a parent roof

Building1 study003 CODE review found that localizing the parent roof to the exact tower platform outline removed the elevated area used by the separately scored tower’s four local approaches. The unchanged driver proposes starts outside tower bounds and qualifies parent support at the tower base; this was a source-derived integration finding, not an executed fit failure. Before roof recomposition, trace the actual child support binding, native producer outline/elevation and stock start/clearance domain together. Preserve real supported approach space and every existing support/rest check rather than broadening roof eligibility to hide the loss.

## Inspect both tool event forms before reporting inactivity

On 2026-10-07 the coordinator reported no recent B3 image inspection because its rollout filter counted `function_call` but omitted `custom_tool_call`/`exec`. Actual image batches ran15:22–15:36 and the reviewer completed33 originals. Inspect both tool forms and their actual inputs/results before distinguishing child execution from parent-only waiting; model metadata, inbound assignments and elapsed silence alone establish neither inspection nor failure. Never restart a retained live task on that incomplete inference.

## Check the complete placement column, not only wall-foot clearance

Northpoint1227 repeated the overhead omission: its ground-clear spray pose lay beneath an existing carport and setup rejected safely. Source-facet attribution also showed the first approach stood on existing parking, not new lawn. Check the complete overhead column and the actual contact/rest facets against changed geometry; shared ground-body identity alone cannot prove traversal of a new surface. Corrected execution used exposed lawn facets and retained the original HOLD.

B3 all-sides001 fit11333 passed four stock approaches but spray setup rejected “on top of a building” before placement. Its reused wall-foot pose was0.358m outward; new upper relief projects0.60m, while the maintained settle helper starts a downward ray atY300. This supports an overhead-hit explanation, but the actual rejected hit identity was not logged. A previously safe low capsule/target does not prove the highest-hit support/drop/camera column remains clear after facade changes. Trace all native geometry above the proposed standing location and preserve the existing setup/support gates; choose an outward-cleared pose or a proven unchanged donor with explicit coverage limits. Source preflight is not fresh runtime ray or spray proof.

## Subdivide the existing sampled boundary when cutting new facade bays

B3 all-sides002 CODE review found an approximately9.5cm run38 wall/roof gap: new recess cuts resampled an analytic height function while the unchanged roof retained its earlier tessellated boundary. Pass the original per-run wall-top samples into the cut emitter and interpolate within their existing intervals, preserving endpoints and knots. The same independent reviewer passed that narrow repair; later current fit/spray passed its sampled native checks, not exhaustive seam coverage or whole-building visual quality. Before changing subdivisions, compare the resulting shared boundary with its actual neighboring emitted geometry rather than assuming the original formula reproduces it.


### Finite polygon unions must be checked in the actual geometry runtime

Museum canopy source preflight with polygon-clipping/earcut produced one region, but actual Godot Geometry2D union retained seven near-touching pieces and asserted; global-coordinate results contained corner differences around0.0001m. The precise library/rounding contribution was not isolated. Local-coordinate construction with bounded2mm expand/union/contract resolved the actual load while retaining topology assertions. Prefer local coordinates for such clipping, explicitly bound any tolerance, and check actual Godot semantics before trusting external topology calculations. Read assertion/error output as well as exit status: the failing headless run exited0 and printed WORLD_READY. The successful load is not art or movement proof.

## Check newly occupied heights against neighboring source volumes

B3 source003 reused a0.45m upper-relief projection for a ground-reaching bearing. Independent review superseded its initial PASS with CODE HOLD: run26 shares an exact reversed boundary with w1222514686, and the new Y3.058–13 bearing intersects about6.4052m² of that neighbor below itsY9.2 roof; old relief began atY10.7. Unchanged XZ projection does not authorize newly filled lower space. Before extending relief down, trace actual shared boundaries, both sources' bottom/roof elevations, closed visible/native volumes and receiver ownership. Split or clip at the real party boundary/height; do not exempt collisions or edit the neighbor to hide overlap. The subsequent focused party-wall correction received CODE PASS, including legacy west relief; this does not establish exact native zero overlap or exhaustive contact clearance. This is source-derived intersection evidence, not an executed obstruction or visual verdict.

## Include required source context in isolated native validation copies

Native-validation CHECK2 omitted manifest-required data/osm from its private project copy. Actual source_drift/raw_osm failure occurred before the injected producer assertion. Disabled startup and exit1 prove safe handling of that earlier failure only, not producer-assert capture or body-abort/nil-return handling; dependent CHECK3 remained unrun. Read the actual manifest and validator's required path resolution before copying an isolated test world, include the authorized raw context, and require the intended failure marker/backtrace before crediting a negative check. Preserve the early failure and do not weaken validation or add checksum/count gates. The identified missing file was data/osm/treasure-island-2026-08-27.osm; further requirements must be read rather than assumed from this early failure.

## Preserve observed hierarchy when removing facade artifacts

B2 source003 removed nested opaque-head recesses/cap marks, but fresh north pixels compared with HABS2003 A6 exposed flattened projecting broad/narrow piers and roof-edge cadence; all11 author-inspected views retained SELF-HOLD. The source put opaque heads/piers on one host plane. Before extending cleanup, compare the complete pier–spandrel–head unit and silhouette against reference and before/after gameplay: remove seams without erasing supported depth hierarchy. Scale/cadence may remain game-art inference; grayscale historical photos do not establish present hue or exact dimensions. Source CODE and clean fit/spray PASS verify different properties, not fidelity improvement.

## Recover resolved panoramas without treating background text as absence

The Chapel ENE coordinate startup stayed black despite a resolved pano and tileHTTP200; reopening its exact actual full URL in the same headed browser recovered May2011 pixels. The modified helper reproduced this with one explicit `--recover-resolved` call, retaining the first black frame. Whole-body no-imagery text also falsely rejected useful June2026 Chapel pixels: compare actual capture-date UI and saved viewer pixels before declaring absence, keeping contributor dates separate. Default capture does not navigate; use the explicit one-recovery option only within the assigned budget, preserve failures, and stop challenges/unresolved results. This fixes demonstrated initialization/readiness cases, not every Maps request or architectural/date/side sufficiency; no GPU workaround was justified.

## Inspect shared capture framing even when the driver passes

Mariner1219 baseline on2026-10-10 returned screenshot PASS, but closeup-south showed the camera inside/behind the opposite row, with reverse-facing windows and the intended frontage beyond it. The shared center-ray test did not establish a useful complete facade view; the exact camera/collider cause remains unmeasured. Inspect saved pixels before using a default side view for fidelity. Retain invalid originals and use the supported focused-view mechanism with a complete donor manifest when a side needs a clear public viewpoint; do not treat PASS or a filename as framing proof.

The Mariner native adapter initially treated `StudyGeometry.collect`'s transform list as a chain; it actually enumerates separate instances. Independent source review caught this before execution. Mirror the producer's ordered packed-array operations: collect once with the mesh transform, then subtract body origin in the next pass. Also inspect the maintained invocation: shared `building_fit_test` needs rendering and rejects `--headless` before geometry collection. Run its proven rendered `tools/godot` command. The w34313564 integration repeated this rejected headless invocation; before running a maintained driver, check its actual mode requirement rather than inferring headless compatibility from the absence of requested PNGs. Keep dependent capture in a separate command after a successful preflight terminal result; a multiline shell without fail-fast continued Mariner study001 despite an area assertion.

## Bind site corrections to the photographed end before extending a domain

Observed:1240 site study002 expanded the source station-negative lawn, yet its closeup-north still showed brown at the curved-road end identified by visual review. The retained reference camera projects near positive station29.1 and looks toward the positive end near33.25; the first correction instead extended the negative end. The later positive-end correction resolved the visible gap. Prevention: project both frozen end coordinates into the existing capture/reference orientation before selecting signed station bounds; a wider lawn at another end does not close the requested site gap.

## Use broad wall coverage to rank approaches, not to redefine arrival

The2026-10-10 capsule-width same-plane preflight let1236 avoid a retained window jamb but made full-suite001 reject accepted Building3/w34313540. Its articulated pylon legitimately exposes different canonical wall shapes and normals to the centre and lateral rays. Requiring one solid plane across the capsule exceeded the existing1.5m approach criterion. Keep every native capsule/support/centre-wall preflight guard mandatory, prefer broad candidates, and retain the first fully qualified fallback. Focused B3 preference001 then reached native shape17 at1.455811m and passed;1236 mechanics004 retained its broad-anchor PASS. Actual stock approach, released supported REST and final qualification remain mandatory. Full-suite00243732 terminal0 subsequently passed all49 scored fits and validation/determinism; retained suite001 failure is not erased.


## Check live role capacity before retrying a dispatch

On2026-10-10 several fresh/resumed role dispatches failed while root, code,
mechanics and an unused visual role occupied all four active slots. After the
unused visual role was safely interrupted, the existing end-art owner's bounded
followup succeeded. This supports an active-concurrency constraint, not permanent
or lifetime agent exhaustion. Inspect live roles, safely retire an unused role,
and reuse the existing owner before retrying; preserve serialized engine ownership
and independent review. A delivered coordination message is not executor activity.

## Confirm executor activity after a resumed assignment

YMCA study002 review was dispatched after study001 completed, but retained role
history showed no subsequent tool/image call and no live handle or error. The
cause remains unknown. A task-start/message receipt is not execution evidence:
check for the first actual tool result, then resume or transfer the bounded role
without repeatedly observing an unstarted task. Preserve independent review.

Housing61/69/72 repeated this gap: bounded capture/visual-closure readiness
requests produced no new corrected output or live handle despite a running agent
status. Actual output/process checks confirmed no corrected files or engine;
the cause remains unknown. Revoking queued GO assignments, interrupting the old
owner and assigning one fresh bounded executor produced the three captures;
named fit/visual owners then delivered four fit results and explicit REWORK.
The ordinary hourly progress note, capture-closure note and private visual note
retain this sequence. Distinguish waiting on a verified live handle from agent
status or stated intent: inspect actual outputs/processes and normal/custom tool
activity, coalesce or revoke old queued assignments before transfer, then reuse
unchanged preflight and valuable completed partial inspections. Do not infer a
provider failure, replay completed work, or substitute an arbitrary timer for
execution evidence. Preserve independent judging and terminal/slot ownership.

YMCA study001 added every requested entry cue but the pavilion still read as a
small gray box beneath the tall hall. Study002's complete pavilion/canopy/glazing
recomposition passed scoped visual review. Compare the whole entrance-to-hall
composition against dated pixels in the first coherent ordinary view before
spending the remaining capture on detail or finish.

## Distinguish recessed infill from dark openings in the first composition

Building461 study001 modeled full-height dark lower backs, while actual March2025
pixels showed pale recessed infill with short dark heads. Early visual REWORK and
independent progress comparison identified the whole-family contradiction;
study002 changed the complete row rather than polishing isolated edges. Treat
recess depth and surface material identity separately, compare the full observed
family at ordinary distance, and retain occluded door/unseen-side uncertainty.

The461 handoff also exposed an invalid early interruption inference: the visual
reviewer had actual island-image activity after its handoff, although a later
resumed phase had no subsequent tool events. The inactivity cause is unknown.
Check both normal/custom tool calls and actual terminal/process state before
transfer; silence or a task receipt alone proves neither inactivity nor failure.
Do not erase a useful early verdict or invent a completed final review.

## Investigate completeness cues without inventing universal architecture rules

YMCA/Building461 scoped public-side gains coexisted with blank unreferenced rear
surfaces; the retained housing roof before/after also exposed missing roof
coverage despite earlier local detail work. These observations justify checking
whole-building entrances, per-side openings, roof/footprint relationship and side
completion before more polish, not a universal requirement for windows on every
wall or identical roof/foundation outlines. Compare actual dated exterior/layout
pixels, record supported exceptions or unavailable-source inference, and retain
blocking integrity treatment for missing/reversed intended roof triangles.

## Check required sky-facing roof coverage, not only supplied surfaces

The housing attachment hid the source roof, then regenerated raw indices whose
positive crossY faced away from the sky under the producer's clockwise convention;
per-instance reversal fixed only some rows. Existing fit skipped empty visual-ray
columns and native matching compared supplied faces, so both could miss absent
upward coverage. Normalize actual winding without changing source vertices/holes,
and compare eligible source-owned intended roof faces before culling with their
sky-facing coverage after culling. Require a positive projected intended domain;
keep material, transform, ownership and role failures blocking. Finite one-metre
lattice/triangle-centroid sampling is not exhaustive crack or occlusion proof.
Removed, hidden or unclassified whole meshes can escape when another roof remains;
retain source review, supported native expected-positive checks and independent
whole-building visual comparison. No supported native600 mode is implied.

Suite004 later stopped at Isle House parent w1249412094 after43 preceding units:
the collector expected a parent roof key, while the declared composite has
child-owned roof branches w1282547786/787. Five later units were untested;
this is an identity-domain failure, not evidence of absent physical roofs.
Bind the parent to the existing GeneratedWorldContract's exact part keys and
generated singleton child owners, retaining each branch's positive intended
roof domain and rejecting foreign/mixed owners or untagged wall geometry.
Composite contract001 passed ownership/culling fixtures; independent CODE and
actual standard Isle House fit then passed, followed by suite005 ALL TESTS PASS
for all49 scored units. These are distinct evidence scopes, not whole-art or
indexed-native proof. Do not broaden parent membership
to arbitrary descendants or claim an unsupported native Isle House producer mode.

Suite002 exposed Building600 samples inside the frozen generic rectangle but
outside its authored west coping/east fascia. That outline mismatch is advisory;
forcing roof expansion would confuse intended rendering integrity with architecture.
Keep canonical roof/foundation comparison as ROOF_OUTLINE_ADVISORY, investigate it
against actual source/reference pixels, and preserve legitimate insets/courtyards.
The intended-before-cull domain still catches a reversed broad roof even when a
small upright roof survives. Neither domain establishes universal completeness.

Coverage contract001 accepted an unverified `grow_enabled` property and failed
with script errors despite exit0/partial ok. Use installed/official API evidence
for new engine controls (`is_grow_enabled`/`set_grow_enabled`). Contract002 added
Node3D fixtures during `_initialize`, before tree activation, producing transform
errors; defer the unchanged test body into the active tree. Mirror real producer
ancestry/roles in fixtures, retain failures, and require clean runtime output;
source review and nominal terminal status alone are insufficient.

## Tag actual roof-function batches inside mixed wall meshes

The first strengthened coverage suite stopped at Building2;48 other accepted
fits remained untested. Raised pixels showed closed pylon caps, and source
investigation found shoulder/cap triangles mixed into Building2Cream under the
wall owner. The roof-only collector correctly excluded unspecified wall faces,
but lost genuine roof-function coverage. Split/tag those specific producer
batches, preserving geometry/material/collision ownership; never qualify an
entire upward wall/detail mesh. Exercise explicit roof versus identical upward
untagged/foreign-source siblings in the existing live-tree fixture. Source-derived
sample calculations are not runtime readback, and the proposed repair remains
unproven until independent CODE and actual contract/fit/suite pass.

## Recover incomplete image delivery before commissioning another render

During B2 paired review, several second images arrived as tiny gray blocks.
Reopening each same AFTER original singly at original detail displayed the full
frame. Delivery cause is unknown; this did not establish invalid files or bad
source renders. Try one existing-original single-image recovery before requesting
recapture. Do not change source, add checksum proof or rerun the engine solely
to work around an incompletely delivered image.


## Verify Claude file scopes before long authoring

On 2026-10-16, Building 1's first Claude Code 2.1.294 invocation completed
extensive read-only design but could not write source, materials or notes in
`dontAsk` mode. The executor supplied single-slash absolute-looking paths and
`Write(path)` rules. Official semantics instead require `Edit(//absolute/path)`
for all native file writes; a single slash is working-directory-relative in CLI
rules and `Write(path)` is ignored. The corrected same-session launch created the
approved shader at 15:27:35.435 UTC (tool `toolu_01LrPiV8EVmijGE7qGY4GpZ8`,
`author-recovery-stream.jsonl` in the private Building 1 Opus study). Before long
planning, require the first planned in-scope native artifact write and readback
in the same author call. Use the canonical CLAUDE dispatch guidance, preserve
exact file/subtree limits and failed evidence, and resume rather than repeat
completed design. This corrects invocation guidance, not global runtime policy.

## Match whole-island baselines to the whole runtime revision

The w34313564 integration reused Building1 candidate005 island images after checking only Building1 source parity. Independent visual review found widespread unrelated roof differences: the full study-to-main diff included52 runtime files from previously shipped families. A target-only unchanged diff cannot establish an unchanged world baseline. Before reusing island images, compare the complete runtime/world/settings/capture revision; if it differs materially, use a bounded clean-main island-only control with the maintained driver. Keep historical images and their original revision labels.

## Verify the production revision before creating a comparison baseline

The 2026-10-26 Star View video pilot branched from local `main` at `b801c2e` (2026-10-08), while the already available `origin/main` was 381 commits ahead. Its "before" baseline lacked the committed mid-rise-family model and other island work, so matched cameras and passing tests compared the pilot against a world that no longer existed, and the pilot was invalidated. A local branch named `main` had simply never been updated; nothing checks that. Before branching or capturing a baseline, fetch and compare the local base with `origin/main` (`git rev-list --count <base>..origin/main` should be 0) and check for dirty worktrees, then capture the unchanged production art first and judge the proposed edits against it.

## Keep a printed PASS separate from a clean engine exit

Housing61 recovery printed complete native/fit/recess/spray PASS but stalled after its final line; the owned process required TERM and returned143. A later69 capture stalled the same way with `--audio-driver Dummy`, so audio was not the cause. The main cause was later found in Godot 4.7.2 on Wayland: `WaylandThread::destroy()` joins the "Wayland Events" thread, which checks `thread_done` only after its endless `poll`. If the main thread reads the roundtrip reply itself, our headless Weston never wakes that poll. A 30-frame draw-and-quit script hung 2 of 80 times with the unchanged wrapper; `/proc/<tid>/syscall` showed the main thread futex-waiting on an address inside the events thread's stack mapping while the events thread sat in `poll`.

`tools/godot` now closes its private Weston only in exactly that state: the futex address must lie inside the events thread's stack mapping and within ±0x400 of that thread's SP+0x2320. Godot then exits with its own status, and the wrapper prints a NOTE line (160 of 160 runs exited with the script's status). Under `set -e`, every kill in an EXIT trap must tolerate a process that is already gone, or the trap replaces the real exit status with 1. Test status handling with a script that quits nonzero, because a default 0 hides a lost status.

Still unexplained: a rarer exit hang with the main thread in an endless `ppoll` (1 in 400 runs) and the 1223 routes+spray hang, where the main thread spins with no frames drawn. For both, keep a printed PASS or saved PNG separate from a clean exit, preserve the failed run, and verify terminal status and PID absence before starting another engine. Run native+routes and spray as separate invocations until the latter is fixed. Reuse the complete suite-supported invocation.

## Update checklist rows in the delivery that earns them

On 2026-10-17 the stage checklist still showed U or stale L2 for seven Mariner/Bayside units after five recovery deliveries (`a078c63`, `23b2e5a`, `b2acc5a`, `5172811`, `cdcd7c3`) whose independent reviews recorded explicit stage verdicts: L1/L2 PASS for 1206, 1208, 1210 and 1221, L2 PASS for 1212 and 1219, and L2 only for 1220; the running totals had also stopped at Building461. Author tasks correctly excluded checklist edits, but no delivery step picked them up, so the next level choice read stale rows. When a delivery's verdicts change a stage, the integrating executor updates those rows, cites the commit and adjusts the totals in the same commit. Leave a cell U when the verdict is only scoped, and say why in the row.

## Compare shots across commits only through fixed cameras

A 2026-10-17 Gateview B rework recheck showed 9–28% AE on closeups and up to 237k changed pixels on context views between the same units' before and after, although the real change was four reshaped drives. `building_shots.gd` places its closeup and context cameras from the source's visual-mesh bounds (about lines 110–144), so any change to the source's own geometry, including attached drives, pads and canopies, moves those cameras, and the cascaded shadows re-fit with them. The capture drivers hold the sun and clouds still, but the bay's waves, the grass and the trees' sway move with shader time, so two runs of the same code are not pixel-identical: on 2026-11-14 every before/after difference of the day-clock runs lay on them, as between two same-code runs. For a pixel claim, shoot a same-code control pair and count only the change outside its motion mask. Compare across commits with the island views and focused `--views`, which use fixed poses. When the source changed, judge closeup and context pairs by eye, not by AE.

## Inferred non-residential sides still need entrances

**Superseded 2026-11-03** by the [no-invented-detail rule](AGENTS.md#facade-recognizability-policy): a side without a dated photo gets no entrance or openings; it stays as it is. Kept for history:

The 2026-10-17 halls review sent 850 Avenue H back for about 150 m of blank ochre wall with no entrance on any side; its real sides are hidden behind an unmodeled container wall. The 575 Avenue D inferred sides also had no doors. "Plain because unobserved" becomes a blank wall in game. Give every inferred side of a non-residential building a believable personnel entrance and service openings, labelled `production_inference`.

## Track unmodeled inventory by checklist status, including off-tip finals

A 2026-10-17 inventory treated "has a config" as "done" and missed 17 reviewed Level 2 housing finals sitting off-tip on `origin/northpoint-fourth-family-20261010`. List remaining work by the checklist's L2 status, and check older branches for reviewed finals before authoring anew.

## Merging meshes changes what normals, winding and shaders see

The 2026-10-18 housing mesh merge rendered three things differently from the per-part nodes (AE parity against a same-code control that was AE 0):
- Sloped rake beams use a sheared `Basis(t, UP, n)`, so their normals need the inverse transpose.
- One court return per court has a mirroring basis, so merged triangles came out inside-out until the winding was reversed.
- The roof, siding and brick shaders pattern by object-space `VERTEX`, so moved parts shifted their pattern once merged.

Separately, `get_faces()` snaps vertices to 0.0001 in mesh space, so contacts from merged meshes differ from per-part contacts by about one float32 ULP.

Before batching parts, check each basis's determinant and shear. Keep moved parts with object-space shaders separate. Prove the result with AE parity against a rerun control.

Decoding a surface and encoding it again is not a copy. On 2026-11-18 the bake's first merge by material rebuilt joined surfaces from `surface_get_arrays()`: positions, UVs, colours and custom bytes came back exact, but normals and tangents moved by up to 4e-5, a step of Godot 4.7's 16-bit octahedral storage, which truncates as it encodes. `tools/merge_baked_buildings.gd` now joins such surfaces byte for byte from `RenderingServer.mesh_get_surface()` (the position block, then the normal/tangent block, then the attribute buffer, indices re-based) through ArrayMesh's `_surfaces`, and `headless_bake_merge_contract.gd` compares every decoded channel exactly. Re-encode only what a transform has to change.

Check what culls a part before merging it. The web culls each unmerged building part by its size (main.gd), but drew every bake batch at any distance; the same round's widened merge would have drawn 881,000 more vertices of housing support parts beyond 500 m. A batch of culled parts now carries their size (`PrebuiltWorld.DETAIL_SIZE_META`). Shots taken natively don't show the web's culling unless they ask for it (`building_shots.gd --web-distances`). A mesh the merge takes some surfaces from shrinks to what it keeps, and the web measured that shrunk mesh, so measure a part's size, and its centre, from what the web drew before the change, not from the mesh as it is now or was first built. Before calling a far-view difference a culling change, look from inside the distance too: a part that matches at 450 and 620 m but not at 1.8 km is a depth tie (24-bit depth there spans metres), not culling.


## Verify the browser runtime separately from export success

The 2026-10-19 browser export passed its pack audit but actual WebGL rendering
reported an unsupported Mersea premultiplied-alpha shader, and Chrome154 on
headless Weston crashed on a real Resume pointer-lock request. A web-only
existing StandardMaterial glass fallback cleared the observed shader error.
Native content-audit PASS does not establish browser rendering or input support.
Use actual browser console/pixels; preserve environment-specific input failures
and label any test-only browser shim. In the same run, the Vercel connector saw
no projects and denied creation, while the owner's authenticated CLI saw their
projects and deployed successfully. An empty connector list need not mean the
account has no projects; use the prescribed same-team authenticated CLI fallback.

On 2026-10-25, a batched test-only pointer-lock shim installation and Resume click
ended in the known Chromium/Weston process exit before shim readback. The precise
execution order is unproved; the private driver accepted overlapping async stdin
handlers. Serialize commands and confirm the actual canvas method override before
a dependent click. A synthetic lock-change test proves app state handling only,
never real browser/OS pointer capture or the owner's macOS behavior.

A later private HTML test delivered a preloaded `--script` driver to the release
web build, but the driver never emitted its application marker; the exact reason
was not established. Successful bootstrap delivery is not proof that a release
runtime supports or executes a diagnostic entrypoint. Before comparing an
isolation, require actual changed-property counts and a before-draw marker; the
subsequent query-gated game hook supplied both without modifying engine code.

## Drive an exported pack with the editor binary, not the release template

On 2026-11-16 the exported Linux build (Godot 4.7.2's release template), started
with `--script /abs/capture_pause.gd`, ran its own main scene instead: none of the
driver's lines, no image, and its one engine line was the mouse capture the driver
turns off. It was stopped by PID after four minutes (`build-label-20261116`, run
G4). The template holds the string `--script` but did not run the driver; the
silent driver on the release web build (previous lesson) may share that cause,
unverified. To check what an exported pack holds or does, run the editor binary on
it from an empty folder with `--main-pack <pck> --script ...`, as the content audit
does. There `OS.has_feature("template")` is false, so a check of export-only
behaviour must take that branch explicitly and say so. Have a driver print a line
from `_initialize` and stop the run when that line has not appeared within a
minute, rather than waiting out the slot's limit.

## Preserve texture channels that carry shader data

Reviewing the 2026-11-08 VRAM-compression change found that BC3 altered all four
independent channels of `marsh_grain.png`. The alpha-border override preserved
alpha handling, but did not prevent block quantization. Classify textures by
what the shader reads before bulk import changes. For a deliberate lossless 3D
exception, disable Detect 3D as well, since the editor can rewrite the mode.
Check the exported texture against the source channels. `LOSSLESS_DATA_TEXTURES` in
`headless_world_material_contract.gd` now lists these textures and fails when one
isn't lossless; add a new one there.

## Keep block-compressed textures a multiple of 4

Godot 4.7.2 VRAM-compresses in 4 x 4 texel blocks and pads any other size to the next multiple of 4 by repeating the last row and column (etcpak and Betsy alike, `.ctex` header 341 rows, stored 344); the GPU texture is the padded size, so UV 0..1 spans the padding, the image slides on its mesh by up to 3 texels and a tiling texture gets a smeared seam. On 2026-11-11, 40 textures imported this way (28 tree impostors, the chain-link, three murals, the B201 posters, the Aracely sign slab, five 1254 px facade albedos and the Mersea gravel) and 18 more only under the Web build's 512 px cap. `headless_world_material_contract.gd` now fails, naming file and size, on any block-compressed texture whose imported or Web-capped size isn't a multiple of 4, and on any `.import` with Detect 3D on; `tools/generate-texture` refuses other sizes. Fix one by resampling the whole image (per cell for an atlas of pixel-exact cells, wrapped where it tiles) or, for the Web alone, a smaller cap on its line in `tools/web-texture-cap-512.txt`; cropping or padding shifts its UVs.

## Keep browser emulation attached through verification

On 2026-10-22, a CDP setup connection enabled touch emulation then closed before
Godot loaded; the ready page reported `navigator.maxTouchPoints=0` and selected
desktop controls. CDP emulation was scoped to that connection. Keep one session
attached through navigation and gestures, and verify the actual capability
value before interpreting a touch test. A screenshot timeout during synchronous
world loading is not a browser exit; inspect the existing process and console.

The 2026-10-25 DPR comparison repeated this ownership mistake: a second CDP
connection changed DPR from 2 to 1, then disconnected; the backing canvas reverted
from the requested test size to the native window size. That invalidated a
same-view resolution comparison. Apply emulation changes on the same retained
controlling connection through resize and sampling. After the resize has taken
effect, read actual DPR, CSS viewport, canvas and WebGL drawing-buffer dimensions
before interpreting performance; requested values or immediate readback alone
are insufficient.

On 2026-11-11 `agent-browser set device "iPhone 16 Pro"` (0.38.2) set the user agent, the 402 × 874
viewport and 3× scale but no touch: `navigator.maxTouchPoints` stayed 0 and the game started with desktop
controls. Holding `Emulation.setTouchEmulationEnabled` from the check's own CDP session, attached to
agent-browser's page before it opened the game and kept alive to the end, gave 5 touch points through the
load and a later `set viewport` turn to landscape.

On 2026-11-16 (`home-screen-20261116`) Chrome 154's `Emulation.setSafeAreaInsetsOverride`, held from that same
session, gave the page an iPhone's `env(safe-area-inset-*)` (the shell's `--safe-*`). One turn went ahead before
the new insets reached the page, and the touch controls, which read the insets only on a resize, kept the old
ones: the pause button sat under the emulated status bar. A phone's rotation brings both at once, so set the
insets, wait until the page itself reads them, then change the viewport.

A new worktree may lack Git author identity even when prior bot commits exist.
Before a build that requires a committed tree, check `git var GIT_AUTHOR_IDENT`;
if absent, use the established bot identity on that commit command with `git -c`
rather than changing global configuration. The web build's dirty-tree refusal
on 2026-10-22 prevented an incorrectly named export after a failed commit.

## Touch emulation does not establish device ergonomics

The 2026-10-22 custom touch adapter passed bounded Chromium gesture/release
checks and independent layout review, but the owner described actual iPad
controls as "pretty jaznky". Emulation proves event routing, not comfortable
thumb reach, camera sensitivity or combined-input feel. Keep device feel
acceptance separate and use the owner's specific problematic gesture before
choosing tuning or a joystick plugin; a plugin alone does not prove Safari UX.

During the 2026-10-25 responsive test, a held joystick survived a context
transition and moved the player much farther than intended. Release immediately
after resumption and verify grounded, stopped stock-controller state. Queue each
bounded press/hold/release together in the retained serial harness, so model or
transport pauses cannot prolong an input; inspect motion before accepting it.

## Check per-finger camera deltas with simultaneous touch input

On 2026-10-22, both custom and upstream-derived swipe handlers using the event's
relative delta jumped sharply during a Chromium four-finger move, although the
look finger moved only8CSSpx. Single-finger tests missed it; the physical iPad
cause remains unproven. Derive camera displacement from that claimed finger's
previous/current logical positions and reset its history on release/cancel and
lifecycle boundaries. Test another finger moving far away and a misleading
relative value; an8logicalpx look stroke at0.1degrees/pixel must remain0.8degrees.

For upstream UI art stored with Git LFS, inspect the downloaded file type before
import. Raw GitHub links can return pointer text. On this port, replacing pointer
bytes with the authorized PNGs did not clear Godot's generated `valid=false`
sidecars; remove only the newly failed sidecars and import again, then check
runtime loading as well as the import log's exit status.
## Measure the glass fraction before re-cutting openings

On 2026-10-22, Isle House r1b and Hawkins r2 both got an L2 HOLD for the same reason. The row counts matched the photos, but the window shapes did not. Hawkins r2 had about 27% glass by geometry, and the reviewer read 15–20% in the renders. On one plane of the hk07 reference, window units cover about 48% of each bay and clear glass about 36%. Hawkins r3 was fixed in one round after measuring it: a narrow plus a wide unit per bay, with units at about 47% and glass at about 40%.

Before re-cutting openings at L2, measure on one reference plane:
- the share of each bay that is glass or window unit;
- the unit's width and height relative to the storey;
- the pane layout.

Compare those numbers with the model's geometry, and record both, before spending a render. Matching opening counts alone does not establish the opening family.

## Put every new opaque collision body on the spray layer

No longer required (owner, 2026-11-06): spray is not a [building check](AGENTS.md#what-done-means-for-a-building), and a tag hidden behind decoration is accepted. History: spray rays use only the spray layer (`1 << 2`), so on 2026-10-22 they passed through solid bodies added on `PHYSICS_WORLD_SOLID` only and tagged hidden walls behind: the Isle House massing volumes (fixed in 9f7fdeb) and the Hawkins stoop platforms and planters (fixed in the Hawkins review fix). New bodies need no spray layer and no refusal check.

## Distinguish engine tracing integration from the installed binary

On 2026-10-25, a blanket claim that Godot had no built-in tracer was wrong.
The official 4.7 profiling documentation and 4.7.2 source include event
instrumentation for Tracy, Perfetto and Instruments; the source build defaults
to `profiler=none`. Android has official Perfetto-enabled templates. Neither
stripped browser WASM nor absence of a generic trace CLI switch establishes
absence of engine tracing support. Before recommending a profiler, check the
versioned profiling docs, `SConstruct` and `core/profiling/SCsub`, then verify
the installed binary's selected backend. Distinguish script/visual profiling,
compiled native tracing and external Chrome/CDP traces; existing trace zones
do not promise coverage of every startup operation or browser-driver wait.
Source checked 2026-10-25: https://docs.godotengine.org/en/4.7/engine_details/development/profiling/index.html

## Do not edit a shell script while it is executing

On 2026-10-25, inserting a source-cleanliness guard into the running native Tracy
setup script shifted Bash's subsequent read offset. Both Tracy tools completed,
but the wrapper then exited with a syntax error before Godot compilation; the
saved script itself passed `bash -n`. Finish or stop the tracked invocation
before changing its file, or execute an immutable temporary copy. Consume the
terminal result and resume only the uncompleted phase after checking actual
outputs; do not rerun successful downloads/builds for bookkeeping.

## Keep measured runs quiet and stream large trace analysis

The 2026-10-25 native Tracy capture contained 60.5 million zones. An unanchored CSV
filter matched duration columns as well as timestamps; materializing its output
with `list(csv.DictReader(...))` grew to about 13 GB RSS while a comparison run was
active. That run's timing was rejected and the analysis process stopped. Freeze
edits and bulk analysis during active measured/build commands; after their terminal
result, use summary/filtered fields and streaming aggregation with bounded memory.
The final quiet comparison reused the same invocation and fresh-cache policy,
without another export or instrumentation change. Retain contaminated measurements
as failures, not as valid overhead estimates.

Native release stdout can be buffered and interleaved with driver stderr. In the
2026-10-25 stock native bake check, a postdraw marker carried engine tick11.658s
but reached the reader around32.8s at shutdown; a Vulkan warning split another
marker across lines. Use embedded monotonic event timestamps for phase durations,
and label stdout arrival as an observation boundary rather than event time. Keep
unrecoverable timestamps unknown; do not silently combine clock origins.

The subsequent native baked trace placed a6.637s reflection-probe pipeline wait
in the draw AFTER the first post-ready frame. A successful first-postdraw marker
cannot establish that startup freezes have ended. Follow the immediately following
frames when locating a reported stall, then distinguish trace boundaries from
function attribution: here main-thread pipeline waits, simultaneous RADV pipeline
creation stacks and a warm-cache comparison supplied that attribution. Do not
transfer the native Vulkan diagnosis to browser WebGL without browser evidence.

## Keep optional UI review separate from building-art acceptance

On 2026-10-25, an optional two-screen loading-UI review repeatedly failed to return despite bounded requests, delaying an already code- and runtime-reviewed reversible change. Cancel and explicitly release a stalled optional handoff early; root can review the actual UI outputs without inventing a building-art gate. Record the missing verdict honestly. This does not waive the independent visual/reference acceptance required for building art.

## Paint browser startup status before entering synchronous game startup

On 2026-10-25, the completed download bar remained visible for roughly15s before the first captured game-owned Preparing graphics frame; a game HUD cannot announce work before its canvas paints. The stock startGame promise combines init/preload and synchronous game startup, and its resolution is not PLAY_READY. A project-owned shell using public init+preloadFile→DOM status/rendering opportunity→start produced an actual status frame before heavy game startup. Verify captured frames and terminal ready/error ordering, not rAF timestamps alone; Engine.load resolves at response headers, so it is not completed-download proof. This changes feedback timing, not the amount of graphics work.

## Keep the generic winding when copying generated wall triangles

Generated records store counterclockwise triangles; the generic wall builder takes each triplet as (first, third, second) so faces point outward for Godot. Isle House r3 (2026-10-23) rebuilt its low wall record and copied the untouched runs' triangles in record order, so those receiver faces pointed inward: fit-001 failed with walls 5/20 ("visible wall the player walks through") and walk-up 0/4 ("no qualified native wall crossing"), with no other symptom. When a producer copies generated wall triangles into its own record, keep the (first, third, second) order, and check every run with front-face rays from outside before the fit run.

## Metallic glass tints its reflection by its base colour

Isle House c10 (2026-10-24) got a REWORK because its glazing merged with the charcoal piers at street angles. The glass was metallic (0.5–0.7) with a dark albedo. In Godot a metallic surface tints its reflection by its base colour, so the dark glass mirrored a darkened sky; the ortho views hid this. c12 fixed it with material parameters only, and the c14 review raised only the Garden Walk base: light, mirror-like upper glass (light albedo, metallic 0.8, roughness 0.05) and dark non-metallic storefront glass (metallic 0, Fresnel sheen only). Judge glass in street-angle views, and check that it separates from neighbouring dark solids before a review.

## Fit each Street View camera before a matched review

Isle House b1 (2026-10-23) assumed a 96° field of view and its walls filled the frame. Offline corner projection then found the default-zoom focal length at about 387 px on 1018x795 screenshots (fov50 about 800 px). Hawkins r1–r5 (2026-10-24) assumed the +8° default tilt for every screenshot; fits against projected corners gave 14–21°, so the renders showed mostly lower wall and ground. The architect's shift-lens photos (cav-4, cav-7) could not be matched by any tilted pinhole (cav-4 rms 55 px) and needed a level camera with a crop. Before any review batch, fit tilt and heading per screenshot from projected corners at the right focal length, use a level camera with a crop for shift-lens photos, and check the overlay of render on photo.

## Model photographed window groups as assemblies

Isle House c2 (2026-10-23) aligned its openings to the rectified grid, and the Codex review still sent it back: the photos show connected glazing and spandrel stacks, curtain walls and a base composition, not punched holes. c4 built one complete WSW frontage from ground to roof as an assembly, had it checked, and only then propagated it (c5, c6). Before propagating windows, build one complete ground-to-roof frontage with its glazing/spandrel groups, curtain walls and base, and compare it with the photos.

## Check rooftop outlines separately from rooftop rooms

At Hawkins r6 (2026-10-24) the NNW penthouse existed and had plausible room dimensions, but its outline was wrong: the photos show a broad thin roof slab over a smaller glazed room. A corroborated stair box had also been deferred as detail. For each rooftop volume, compare the silhouette outline against the photos as its own check, not only the room's size.

## Use fixed matched cameras for regression comparison

At Hawkins r8 (2026-10-24) the automatic close-up and context shots differed by 4–9% from r6, while the fixed matched views differed by 0–1.5% and only where the changes were visible. The automatic framing follows the building's bounds, which grew with the new rooftop volumes. After adding volumes, compare fixed matched cameras as the main regression check; treat automatic-framing pixel diffs as framing changes until shown otherwise.

## Walk the spawn's facing line after adding solid street props

On 2026-11-02 the street-objects pilot placed a plaza lamp 17 m in front of the ferry spawn, 0.3 m off its facing line. Every render, the route QA, the island test and the fits passed, because the shared clearance mask covered the spawn radius and the QA corridors only; the real web build's scripted walk (W held from the spawn) stopped against the pole. The mask now includes the walk straight ahead (`spawn_forward`, 40 m by 1.5 m half width), so generated items keep off it. When a change adds collision elsewhere along a first walk or a scripted path that no corridor covers, walk that path (or add its corridor) before review.

## Check sampling before rebuilding apparently broken window grids

Building 1 study013 (2026-10-09) still showed missing central sash segments after repeated aperture rework. With geometry, materials, lighting and poses unchanged, the grids became continuous at 4320x2700, and at the stock 1440x900 with temporary 4x MSAA: the 65 mm members project to less than a pixel in the ordinary view. That shows sampling contributes; it does not explain every earlier artifact or approve a permanent AA setting. Before diagnosing occlusion and rewriting architecture, compute the feature's projected size in the gameplay view and make one discriminating comparison at higher resolution or AA.

## Keep to your own subdirectory of the shared session scratchpad

The session scratchpad `/tmp/claude-1000/<project>/<session>/scratchpad` is shared by every subagent of the session, not owned by one agent. On 2026-11-02 the tmp-cleanup agent treated it as its own and began a fixture test with `sudo rm -rf` on `scratchpad/fixture` and `scratchpad/decoy`; only a search of the session's 125 transcripts showed that no other agent had used those names. Work in a subdirectory named after your agent or task, and never delete generic names (`fixture`, `out`, `tmp`, `decoy`) at the scratchpad's top level or in another agent's subdirectory.

## Write edits atomically when the disk is near full

On 2026-11-02 the shared overlay disk swung between about 1.4 GB and 0 bytes free while parallel agents generated worlds and web exports. A Python `open(path, "w")` edit of `generated_world_contract.gd` hit ENOSPC after truncating the file, leaving a 0-byte GDScript source, and the agent harness lost tool output when its own temp directory filled. Check `df` before edits, world generation and engine runs; write edited files through a temporary file, fsync and rename; and re-check the size and syntax of every file touched in a low-space window before committing. Give the temporary file the original's mode before the rename (Python's `shutil.copymode`): on 2026-11-12 such a rewrite of `tools/test.sh` dropped its executable bit, which only the commit summary's `mode change 100755 => 100644` showed. Free only your own regenerable files (scratch worlds, your worktree's `.godot` cache); other agents' files are not yours to delete.

## Refresh Godot's class cache before tests after a merge

On 2026-11-02 the shoreline branch merged main, which added `class_name StreetFurnitureBuilder`. The next tests slot ran the headless tests straight away and every test that loads `world_loader.gd` failed with `Identifier "StreetFurnitureBuilder" not declared` (and route QA timed out), because the global class cache in `.godot` predates the new script. The same tests passed once `tools/godot --headless --path . --import` ran first. Start every engine slot after a merge, checkout or rebase that adds or renames a `class_name` script with that import step, and read a `not declared in the current scope` parse error as a stale cache before suspecting the code.

## Scale MultiMesh instances uniformly

In the shoreline rework (2026-11-02) the first boulders were one unit prototype stretched per instance (size, height and depth scaled separately). They shaded like smooth eggs, and the flattest ones (the cobbles, about 4:1) smeared into streaks. Baking the proportions into more prototypes and scaling each instance uniformly gave shading that matched the silhouettes in the next render, though the shapes changed in the same round, so the cause is not isolated (the likely one: instance normals transformed without the inverse transpose). Prefer uniform per-instance scale for instanced rocks and props; use per-axis scale only where it cannot tilt a normal (a cylinder scaled along its axis, an axis-aligned box).

## Settle an instanced asset's form at close range before tuning its layout

In the shoreline pilot (2026-11-02) three rounds tuned the rock pile's layout (rows, overlap, crest height, the waterline) on smooth, sphere-based stones. The re-review and then the owner rejected the stones themselves: rounded loaves read as river rock, and the shore's riprap is quarried blocks with sharp corners. Every layout view inherited that wrong form. Replacing it (fractured polyhedra resting on random faces) changed every placement rule, and one of the fitted camera poses ended up below the new, taller crest. Before tuning the layout of a repeated asset, put one close still of a few instances beside the closest reference crop, and settle the form there. When geometry near a fitted free-camera pose grows, check the pose still clears it before spending an evidence run.

## Rest props on the surface the player sees, measured per instance

In the street-clutter pilot (2026-11-02) the owner saw parked cars sink into the road on the first car sheet. The showroom cars stood on a ray hit against the player's collision, which is the bare terrain: the road, paint and lot surfaces are visual records draped 7.8 cm above it, with no collision. The generated cars were tilted from terrain samples at approximate points, on grades up to 11 % and folds in the terrain, leaving up to 9.1 cm of sink and 10.9 cm of float. Neither showed in my own 6 m views. Measuring every car's four tyre contacts in Node against the visible chunk records (the highest surface under each patch) found both causes before any render. Settling on that surface (plane through the tyre centres, suspension twist for what a plane cannot take, a raise for anything reaching into the round tread) brought the worst case to 0.3 cm and 1.4 cm. For anything that stands on the ground, measure the contact numerically for every instance against the visible surface it is drawn on, not collision or terrain. Put low close-ups of the worst instances in the first sheet.

## A queued engine slot runs the tree as it is when it takes the lock

In the same pilot I edited and regenerated the tree while a slot ran a car sheet before a web build. The build refused the now-dirty tree (`commit or stash your changes first`), and that half of the slot was lost. The car sheet had loaded the world while its files were being rewritten. A slot queued behind another agent's lock had to be cancelled before it started, so that it would not run a commit other than the one its receipt named. Hold every edit to a tree from the moment its slot is queued until the slot's terminal line and lock release. Work on scratch copies in the meantime, and let the run's own printed head and dirty count, not the queue receipt, name what ran.

## Compare the other layers' rows when a pass joins a shared placement generator

On 2026-11-03 the street-vegetation pilot added planting rules to the shared street-detail generator. Run before the street furniture, the planting moved a stop sign and a lamp. Run after it, the planting still took 8 of the avenue's 51 parked cars when merged with the clutter pilot, because grass at the curb edge of the planting strip claimed space the cars' footprints reach into. Every check passed; the loss showed only when the merged rows were compared with the clutter branch's. Running the planting after the furniture and keeping each plant's whole footprint inside its bed restored the cars. When a pass joins a shared placement generator, diff the other layers' placed rows against the branch without it before review, and explain every row that moves or disappears.

## Check that a packed atlas image fills the cell its mesh maps

In the same pilot the Canary Island date palm's fronds were packed into 256 x 2048 atlas cells with an aspect-preserving fit. Each generated frond (about 1:3) therefore filled only the lower third to half of its cell, while the frond ribbon mapped the whole cell. Every frond drew at about half its modelled length and twice its relative width. The crowns read small, stiff and leaf-like beside the Building 1 photos, and two rounds of crown tuning went to the geometry instead. Stretching each frond to fill its cell made the crowns full and arching in the next kit sheet. When a mesh maps a whole atlas cell or UV rect, check the packed image's alpha bounds against it before tuning the geometry it is drawn on.

## Stand ground-contacting visuals on the visible surface

The first chest-avatar render (2026-11-03) planted the shoes on the stock player's collision ground; on every road and path they sank about 8 cm and showed as flat red discs. The world generator drapes visible roads and paths 0.078-0.08 m (`ROAD_SURFACE_BIASES_M`) and areas 0.02-0.05 m (area `elevation_m`) above the land collision the capsule stands on, so the player itself has always stood inside every path; the capsule hid it. Anything meant to touch the visible ground (feet, props, decals) must use the visible draped surface, not the collision hit. `WorldChunkBuilder` now records each draped record's footprint and lift on its root (baked with the static world), and `game/scripts/world/visible_ground.gd` indexes them once per loaded world; add `lift_at(x, z)` where the hit is land. The first version instead built a triangle tree per mesh with `generate_triangle_mesh()` on first touch, which reads mesh data back from the renderer mid-play; the code review rejected it. This applies the ground-contact preflight in [AGENTS](AGENTS.md#authoring): check one gameplay still on a path before judging grounding.

## Rendered runs used to stall at Weston's 300 s idle timeout

Fixed on 2026-11-08: `tools/godot` now starts its private Weston with `--idle-time=0`, as `tools/browser` does, so a rendered run no longer stalls at 300 s and needs no 280 s cap. A checkout from before that fix still has the stall. The fix landed together with the whole-island test drawing nothing while it walks, because the same timeout had been hiding that test's drawing cost (next lesson). What happened: on 2026-11-03 a chest-avatar capture run stopped producing frames at about 300 s after engine start, exactly when it reached a new capture set, while Godot kept running at full CPU; the driver was waiting on `RenderingServer.frame_post_draw`. `tools/godot` then started its private Weston without `--idle-time` (Weston's default is 300 s). Every earlier run of the same driver finished before 300 s, and the stalled steps completed in a shorter rerun. The cause was first inferred from that timing; the next lesson traces it through Godot's Wayland backend. Until the fix, a rendered run that waited for drawn frames (screenshot drivers, `building_shots.gd` with many views) had to stay under about 280 s of engine time, split into several invocations if needed; a run that only waited on physics frames did not stall, but it stopped drawing too. It happened again on 2026-11-05: a gallery plan that had grown to 125 views started its engine at 23:01:50, wrote its last PNG at 23:06:50, exactly 300 s later, and then sat until its 420 s limit killed it with exit 124; the same plan at 105 views had finished in 255 s. On a checkout from before the fix, an exit 124 from a run past 300 s is this stall, not a slow run: compare the last output's time with the engine's start before raising a limit, which would only wait longer. On 2026-11-08 drivable-cars capture runs stalled the same way three more times, each about 300 s after its Weston started; signalled for a backtrace, the stalled Godot showed only whichever physics code was running, which sent the debugging the wrong way. Splitting the runs under 280 s then failed once too: under a shared GPU the world load alone took 196 s.

## Count the frames a long rendered run draws

Weston's old idle timeout had been hiding most of the whole-island test's cost. Weston 14 has no FIFO protocol, so Godot 4.7.2's Wayland backend paces vsync itself: before each frame it waits for the compositor's frame callback, and after a second without one it stops drawing until one comes (`try_suspend()` and `can_any_window_draw()` in `display_server_wayland.cpp`). An idle Weston sends none, so every rendered run stopped drawing 300 s after its Weston started. Capture drivers waiting on `frame_post_draw` stalled, while the island test, which waits only on physics ticks, sped up, because under `--fixed-fps` each of its ticks had also drawn a frame of the island. At `fb250f3a` (2026-11-08, sampled every 5 s) its generated-world step walked at about 28 drawn ticks a second until the 300 s mark and about 1,300 undrawn ticks a second after it, and passed in 448 s with 97 % of its 193,000 walking ticks undrawn. With Weston kept awake it drew every tick, about 28 a second, and was on building 17 of 174 when its 900 s guard stopped it; drawn throughout, its walks take about two hours. Probing one building's check split a drawn tick: 39 ms with the emulated vsync, 23 ms without it (still 20 ms at a tenth of the resolution), 25 ms with only the HUD drawn under vsync, which is the pacing alone, and 0.5 ms with nothing drawn. So neither hiding the bridge and Yerba Buena Island nor a tiny viewport could have fixed it. The checks read collision and the renderer's mesh data, never pixels, so `island_test.gd` now walks with `RenderingServer.render_loop_enabled` and vsync off (with vsync on and nothing drawn, the backend still stalls a second at a time) and prints a NOTE with its load and walk times, ticks and frames drawn. The frames it still counts (338 on the generated world, 36 on the baked one, at e0267099) are Godot 4.7.2 processing freed RenderingDevice resources: for a few frames after one is freed it draws without presenting, render loop on or off (`has_pending_resources_for_processing` in `main/main.cpp`). Since 2026-11-11 `building_fit_test.gd` walks undrawn too (`world_harness.gd`'s `stop_drawing`), which took one building's checks from 30 to 54 s to about 1 s; that needs `--fixed-fps 60`, as without it physics keeps to the wall clock. With Weston kept awake the step then passed in 251 s and its prebuilt-world variant in 145 s, printing the same lines as before. When a rendered test reads no pixels for long phases, stop drawing for them. When timing a long rendered run, sample `Engine.get_frames_drawn()` beside the physics ticks: a tick rate that jumps while drawn frames stop means something stopped the drawing, and the earlier rate is the real cost. When a change removes a throttle, a cap or a timeout, time the longest rendered runs again on the heaviest world before merging it.

## Render a part on a moving parent at the parent's extremes

The chest avatar's fix round (2026-11-03) turned the lid's eyes back upright as the lid opened, so they stayed readable. It was checked only at moderate lid angles. The visual re-check found that, from about 44° up to the lid's 68° peak, the counter-rotated eyes cut through the lid and showed on its inside face, in about 6-tick episodes many times per run. The eyes are bulbs half sunk into a 3 cm lid, so spinning them in place drove their front through the wood. The fix keeps them seated on the lid's outer arch and slides them toward the raised front edge as the lid opens, and the eye shader draws nothing inside the lid. Before handoff, when a part is attached to a moving or sprung parent, render it at both ends of the parent's real range (for the lid, a landing and a hop, every tick through the peak), with the camera on the side that exposes the junction.

## Prove an unchanged cycle at matched phases, not matched frames

The owner-feedback walk fix (2026-11-03) slowed the chest's walk cadence below 7.4 m/s and had to leave the run exactly as it was. From a standstill the run's cadence (5.00 cycles/s), stride (4.00 m), duty and steady lid matched to two decimals, yet frame-by-frame strips differed and a per-tick metric moved: the last swing tick before each touchdown moved the foot 5.5 cm before and 16.3 cm after. The cause is the phase each tick samples: the run advances exactly 1/12 cycle per 60 Hz tick, so which 12 phases a run shows depends on the phase accumulated during the speed ramp before it, which the slower walk changed. An offline model of the old gait put the same metric anywhere from 0 to 15 cm, depending on how long the chest walked before running. Comparing the feet's positions relative to the chest at equal gait phase (from the MOVE_TICK telemetry) found them within 2.6 cm, and closest-phase frame pairs showed the same poses. When a change must leave a cyclic motion unchanged but alters what happens before it, compare at matched phase (telemetry or phase-paired frames) and report frame-aligned differences as sampling, not as a change.

## Read a recurring engine error once before carrying it forward

The Mersea glass shader has failed to compile in Compatibility since at least 2026-10-19, when a web-only glass fallback hid it in the browser. On 2026-11-02 and 11-03, three retro entries recorded the 18 `premul_alpha` compile failures of each native Compatibility run as pre-existing. Any one of those logs held the dumped GLSL and its first error, which named the cause. Godot 4.7.2's GLES3 compiler renames `PREMUL_ALPHA_FACTOR` to `premul_alpha` but keys its usage define as `PREMULT_ALPHA_FACTOR`, so the declaration is never compiled in ([source](https://github.com/godotengine/godot/blob/4.7.2-stable/drivers/gles3/storage/material_storage.cpp), checked 2026-11-03). Meanwhile native Compatibility runs simply did not draw that glass. The shader wrote the factor's default, 1.0, so deleting the write fixed it, and Forward+ stayed pixel-identical. In a shader that must run in Compatibility, don't write `PREMUL_ALPHA_FACTOR` (`blend_premul_alpha` itself works there). When an engine error recurs across runs, read its first dumped error once and record the cause before carrying it forward as pre-existing.

## Confirm a background-task event against its source before acting

While the CI Mac build pipeline was being set up (2026-11-03), a monitor polling run 41584183972 delivered events saying the build step had failed, followed by `RUN COMPLETED: failure`. The monitor's own output file held only the first seven step results. The GitHub REST API still showed the build step running, and the run later passed. The cause of the extra events is unknown. Before you report, retry or "fix" anything on the strength of a background-task event, especially a failure, read the task's own output file or ask the source directly (API, job log, process) and act on that.

## Script web flights so a pause or a recovery fails fast

On 2026-11-03 a keyboard-driven capture of the web build flew nowhere twice. First, Space pressed without Shift left the game paused until the driver's deadline. The likely cause, from the code: Space alone is also `ui_accept`, which presses a focused "Click to look" button, and its pointer-lock request fails outside a user gesture, which pauses the game; with Shift held first, as the previous push's driver did, no pause occurred. Second, a diagonal flight from the spawn plaza crossed the playable boundary (the shoreline polygon in `generated/world/manifest.json`) near (-158, 723), and the recovery controller put the player back on its last safe ground every 10 s. In the logs both looked like a slow flight, because the driver's position polls checked neither. Movement keys follow the camera rig, which faces about 6.8° east of north at spawn. Before scripting web movement, hold Shift for every Space keydown, fail any poll that reads `paused`, treat a jump of more than 30 m between polls as a recovery, steer in the camera frame, and check each leg against the playable boundary. Since 2026-11-05 leaving the boundary lifts the player 5 m where they are instead of returning them to safe ground, so also treat a sudden 5 m rise at an unchanged x and z as a recovery.

## When a Decal needs a web fallback, build it as a surface mesh

Godot's Compatibility renderer, the web build's only renderer, does not draw `Decal` nodes. The Mersea mural, a Decal, was missing from every web build until 2026-11-03 while desktop showed it, and no web check had looked at it. By the owner's policy (2026-11-03, AGENTS.md "Approved implementation approach") a Decal needs no web fallback by default, and desktop is where the look is judged. When one is specifically wanted, as for the mural, give `gl_compatibility` (the renderer the web world is baked under) a decor mesh that copies the receiving surface under the Decal's footprint, with the image mapped as the Decal projects it. Pull it toward the camera along the view ray in its vertex shader (`POSITION = PROJECTION_MATRIX * vec4((MODELVIEW_MATRIX * vec4(VERTEX, 1.0)).xyz * 0.999, 1.0)`), rather than offsetting it: the pixels stay put, it stays in front of the surface at any range (checked from 5 m to 108 m), and there is no gap to see at grazing angles. Keep Forward+ on the Decal so desktop stays pixel-identical. Check such a fallback in a native Compatibility capture or the web build before calling it done.

## Read what a "massing only" or "plain" unit actually builds

On 2026-11-03 several units recorded as massing only (1447 and 1442 Chinook, 1105 Bigelow, w96698650) still built generic windows and doors from the producer's default scheme. A checklist label does not show what a config builds: read the config's schemes, or the render, before recording a side as plain.

## Count "no bound photo", not "no photo"

An evidence inventory built from incomplete photo bindings overstates gaps. On 2026-11-03 a draft inventory counted sides labelled "unbound" or "none (inherits)" as unphotographed; many of those rows were only "unbound", 4 of 5 spot-checked unbound photos clearly showed the side, and "none (inherits)" meant no retained photo was linked in our notes, not that none exists (the recapture found new end-wall views easily). The owner withdrew it as misleading. Label such counts "no bound photo" and verify unbound sides before publishing.

## Check placed footprints against the ground drawn over their layer

Owner feedback on the live web build (2026-11-04): plants stuck out into the sidewalk along the Avenue of the Palms. Cityside Park's mulch layers ran on under the raised west sidewalk, and both the planting bed index and the street-detail surface query (`surfaceAt` returns a park layer before the raised street ground) counted that sidewalk as bed: about 760 plants stood on it, and other crowns spilled over sidewalks, the cycle track and the park's paths. The visual and code reviews passed it. Their views were inside the park or raised, where plants over the sidewalk read as a lush bed edge, and every check compared plants with the bed index rather than with the visible ground. When a placer works from a layer index, have a validator compare every placed footprint with the visible ground (the top surface the player sees), and put eye-height views from the paved edges beside new planting in the first review sheet. I first left `surfaceAt` alone as harmless once planting no longer used it; the code review found two barricades it had sunk 0.128 m into the same sidewalk. Before calling a wrong shared query harmless, check what it returned for every other consumer's rows.

## Preview procedural meshes offline before the first engine run

The yard kit (2026-11-04) builds about 80 meshes in Node. A small z-buffer rasterizer that painted back faces magenta, plus a check of every triangle's winding against its normals and of coplanar overlaps on the flat sides, found four real bugs before or between engine runs: swept-body bands wound inward, the rounded side edges built the wrong way round (roof and side faces swapped across the edge), earcut holes touching each other or leaving their outline (overlapping coplanar triangles), and wheel arches drawn below the sill when the sill stood above the wheel centre. The first engine render had none of them. A winding check alone missed the swapped edge, because there the normals and the winding were both wrong; only the magenta in the preview showed it. For any procedural mesh, render a quick offline preview from two or three sides and run a winding and overlap check before spending a slot.

The first scratch driver of that work failed to parse: `var x := callable.call()` infers a Variant, and the project treats that warning as an error. Give every `.call()` and untyped dictionary read a declared type before an engine run. Later a new `hinge` parameter of a fence-kit function clashed with a `var hinge` already declared in its loop. Godot reported only "Could not resolve script" in every dependent script, never the line. Running `tools/godot --headless --path . --check-only --script res://<changed script>` on each changed script under the slot lock takes seconds and names the error. Do it before a long capture run and before any push that others merge.

Print every mesh's bounds beside the plan it declares, too. In the same kit the first excavator's reach poked 0.7 m past the front of its 10 m plan while 2 m of the plan behind it stayed empty, and the material piles overran their plans by up to a third. Yard rows pack props by their declared plan, so packed neighbours would have run into each other; nothing in the preview or the winding check showed it. Fitting each outline to its plan (and printing bounds against the footprint after every mesh change) did. Review a side-specific feature, such as a food truck's serving window, from both sides: a gallery that shows each prop from one side can hide it entirely.

Measure a collision claim on the collision shape, then walk it. The yard kit claimed its heaps' convex hulls were walkable; measured, rubble faces reached 87 degrees and berm ends 80, so the kit now builds each hull over the visible mesh with a 45-degree slope down from every high point (no supporting plane can be steeper), and the validator checks every hull's slope and that it holds the visible mesh. Even then the stock player stopped dead twice in a walk test (the kit sheet walking straight up and over each heap, E13 to E15): on a hull whose top was a single vertex, and where a 40-degree cone met a flat top at one vertex, both times with the walk line through that vertex; no face was steeper than 45 degrees. A small flat top on every single-peak hull and rounded crowns fixed both. For any convex collision a player walks on, walk the stock player along exact centre lines as well as off them, and avoid sharp peaks and abrupt slope breaks at single vertices.

Check a tolerance in both directions, and at the largest scale the prop takes. Those hulls held the visible heaps (nothing above them) but stood up to 1.3 m above rubble and tarp piles, over hollows and steep feet a convex shape cannot follow, and nothing measured that direction (delta review of cb5929b1). The kit now lays a height-field floor over each heap, settles the visible heap to an angle of repose under the walk limit so the floor can lie on it, and the validator checks the float on a grid at the heap's largest scale beside the containment. The same review found the rest check sampling a 400 m wall at its four corners; sample a long prop at its module spacing. A few-line synthetic probe (a raised floor, a sunken visible mesh, a dip under a wall) shows whether a new check catches what it claims.

## Keep gaps between solid street props clearly open or clearly shut

The yards (2026-11-04) failed the shut-in flood check five times, and every pocket was a gap in the trap band. These were gaps of about 0.45 to 1.3 m between vehicles in a column, between a column and its fence, or a missing slot in back-to-back columns. The check grows each prop by the capsule radius plus its strip margin. A gap under about 0.45 m closes, a gap over about 1.3 m stays walkable along its length, and anything between leaves slivers or dead-end bays. A pilot zone also builds every OSM fence that reaches it in full. Extending one over a fenced plot sealed a mapped pen that has no gate. Make each gap 0.45 m or less, or 1.3 m or more, and back rows onto fences with an anchor instead of leaving a strip. Before extending a pilot zone, list the OSM fences it will start building.

## Overlap terrain-override scope bands across the edges they meet

On 2026-11-04 the #12 construction site's levelling left a tent-shaped spike and a ridge near its west road: the traced band added to the scope stopped about 0.5 m short of the OSM area's edge, the sliver between them was outside the scope, and the correction faded to nothing on both sides of it, leaving the raw raster stockpile standing. The new 48 degree invariant then failed on it. Give every traced scope band a strip that straddles the edge it meets (1.5 m either side), never an edge drawn along it; a 0.25 m sweep for points covered by neither shape but surrounded by covered ones finds the slivers before a generator run. The 32 m land grid also smears a raster stockpile up the road and wall lines beside it (Avenue M at the recycling yard rose 3 m, Avenue H at #12 2 m): level those strips too, with 1 m leaves under long props such as container walls, whose rest has no roll. Near standing buildings, leave out of the scope every 32 m cell a footprint overlaps and its four neighbours, and keep level regions about 12 m from those cells, so the foundation guard has nothing to split (a refined cell beside 516 Avenue H re-cut its foundation and its bespoke panel hall then failed at world load) and the ramp to the kept ground stays under 48 degrees.

## Sample a new ground material against the dated aerial before review

On 2026-11-04 the first complete yards-b render (B05) laid out every yard correctly but its new pale grounds were wrong in colour: in a top-down capture the #11 pad and #13 sand square rendered at luminance 232 against 189-199 in the May 2026 aerial, bluer as well, so the pad read like snow; the pale gravel was 10% too bright. The textures had been judged by eye in perspective shots. Before the first review, sample each new ground material in an ortho top-down render beside the dated aerial at the same world points, with a known ground nearby as the reference (the construction ground matched within 5%). A material's tint multiplies the texture in sRGB, but the Filmic tonemap compresses the bright end, so derive the tint from the measured texture-mean to render pairs of materials already in the scene rather than from the ratio of the two colours. The island ground cover (2026-11-05) had the same gap at scale: its palettes, tuned on sunlit March street photos, rendered the lawn 40-50 % brighter and yellower from above than the aerial's lawns and the dry straw 1.2-1.5x, while the roads in the same frames matched the aerial within 0.8-1.0. Mean colours per ground class over the same 2 m cells of a top-down render and the aerial, with roads as the neutral reference, set the new palettes; flat straw is kept about a tenth over the aerial, because real dry grass self-shadows from above but reads lighter at eye height.

The fix round (2026-11-05) showed that matched mean tones are not enough for a patch layer: phase 1's bare soil matched the aerial on average, but one noise octave made blobs of one size, soft-edged, spread evenly and pale, which read as desert camouflage in every raised and island view and as spilled flour at eye height, while the aerial's bare ground lies in whole graded lots, along tracks and in a few patches. Judge a noise-driven layer's pattern at overview distance and at eye height before tuning its colour. Check what a heuristic class selects before calibrating to it: the inventory's "bare" class starts at luminance 145, so a soil palette set from its mean comes out pale; sample hand-picked dirt patches instead.

## List every source a remapped material key reaches

Phase 1 of the island ground cover (2026-11-05) moved `major_area_landuse` from the old residential family to `field` for the residential relation's sake, and so restyled 18 `landuse=grass` strips (mostly Avenue D medians) from about 78 % green to dry field with no evidence for them; it also routed `terrain_marina` to bare ground while the piers branch was giving the same yard concrete, a conflict no textual merge shows. Before changing the family of a material key, list every generated source it reaches (the chunk records' `source_keys` with the coverage ledger's tags) and route or justify each one by its own evidence; `git grep` the key across the open branches and agree one owner for it.

On 2026-11-04 the first complete yards-b render (B05) laid out every yard correctly but its new pale grounds were wrong in colour: in a top-down capture the #11 pad and #13 sand square rendered at luminance 232 against 189-199 in the May 2026 aerial, bluer as well, so the pad read like snow; the pale gravel was 10% too bright. The textures had been judged by eye in perspective shots. Before the first review, sample each new ground material in an ortho top-down render beside the dated aerial at the same world points, with a known ground nearby as the reference (the construction ground matched within 5%). A material's tint multiplies the texture in sRGB, but the Filmic tonemap compresses the bright end, so derive the tint from the measured texture-mean to render pairs of materials already in the scene rather than from the ratio of the two colours. The same holds for foliage: on 2026-11-05 a short HSV mean of each crown beside its dated crop showed every generated leaf at saturation 0.4-0.7 against 0.2-0.45, in rounds judged by eye since the first. Measure in the first round, and compute the grade from the source image's mean instead of tuning it: three shrubs then landed within about 5 sRGB levels of their crops.

## Give every overlapping pair of draped surfaces its own height

The yard #2 stripes (2026-11-05) were a parking lot on the Job Corps campus. `areaStyle` drapes each area class at one bias (amenity=parking and every other amenity at 0.05 m), so an area nested in a larger one of its class lay in the same plane, and the depth test striped the two wherever their materials differ. A scan of the emitted chunk records (the plan overlap of each triangle pair, with both planes compared over it) found 9 such sites, 35,166 m²; the largest, a construction parcel inside residential landuse, had gone unflagged. Biases that separate classes do not separate members of one class. `planAreaSurfaces` now lifts an overlapped area 2 mm per larger same-class area under it, and the validator rejects draped areas that overlap less than a step apart. The same check, widened to every draped surface, then found two yard zones whose polygons overlap, each drawing its ground at 0.09 m, and street-ground lifts that coincided: the parking lane on the road base, the gutter on the wear, and the gutter 1 mm over the pedestrian skin. Zones now share the ground the way layers within a zone already do, and the street layers lie a step apart. When you add a draped layer or a lift, scan the emitted records for overlapping surfaces within a couple of millimetres instead of reasoning from the configured constants. A step separates layers that overlap, not layers that only touch: lowering the parking lane 2 mm under the road beside it opened a riser under the road's edge, which showed the land as a dotted line at eye height. Cut touching coplanar layers apart instead, and check an eye-height view along every changed edge.

## Stop your own processes by PID, not by a pattern in your command

In the street-clutter rollout (2026-11-05), `pkill -f "world-w6"` and later `pkill -f "world-w10"` were run to stop a scratch world generation. Each also matched the shell running it, because that shell's command line holds the same pattern. The tool call died with exit 144, and a background waiter whose command named the same run died with it. Both times the generation itself survived and had to be stopped again. Note the PID when you start a background process (or look it up with `pgrep -f` in a separate call), then stop it with `kill PID`. Never `pkill -f` a pattern that also appears in the calling command.

The same trap caught a wait loop, the second occurrence. On 2026-11-06 `until ! pgrep -f "scripts/suite.sh S2-test-sh"; do ...; done` never ended, because `pgrep -f` matched the waiting shell, whose command line holds the pattern. The suite finished at 01:01, the finish was noticed at 01:12, and six waiters had to be killed by PID. Wait on the PID you noted (`while kill -0 PID`) or on the receipt's `exit` or `lock_released` line. If a pattern is unavoidable, bracket a letter so the text cannot match itself (`pgrep -f "scripts/[s]uite.sh"`).

A third time, through a script, on 2026-11-13: one tool call wrote a probe script with a heredoc and ran it, and the script stopped its Weston with `pgrep -f -- "--socket=wl-probe"`. The heredoc had put that text in the tool shell's command line, so the probe killed its own caller (exit 144) and left its Weston and two busy loops running. A pattern inside a script is no safer than one in the command. Stop what a script started by the PID it noted, and that process's children with `pgrep -P PID`; write a script in one call and run it in another.

## Keep solid street props out of the walk-up the fit test takes, not out of every lane

In the street-clutter rollout (2026-11-05), fit runs on the accepted units within 6 m of the new parked cars all passed, but the suite's island test failed. The building fit test (game/tests/shared/building_fit.gd) walks each scored side from the first open start in a fixed order: lanes square to the side, at margins of 5, 2 and 10 m beyond the box. Bay cars 6 to 8 m in front of a Villages block closed every usable start on one side. The island test stops at the first such unsafe failure.

The first fix cleared all five lanes on every side for 10.5 m. It passed, but it cost 23 cars against the aerial counts, emptied Flounder Court of most of its cars, and only the audit showed the cost.

A second attempt predicted the start the test would take and cleared only that walk. The prediction disagreed with the test on 178 of 696 sides: the test also closes lanes on the building's own stoops, on missing walkable ground and by its native-wall rules.

The kept fix doesn't model the test's choice. The test already closes a lane whose start or corridor a street-detail solid occupies, and walks the first lane that is open. So the generator places the island items as the evidence says. Each scored side then keeps at least two of the lanes its site leaves open free of street solids. Only where fewer are free does it bar the island cars in the lanes that need the fewest moves (walkUpLanes and walkUpOccupancy in tools/lib/street-detail-generation.mjs). The lane geometry lives in tools/config/walk-up-lanes.json, which both the test and the generator read.

Two free lanes alone failed the island test. On w96215672 north, cars stood in three lanes, and the two "free" ones were closed by the building's own stoops, which are runtime family meshes the generator can't see. A flat three lanes would have cost 5 curb cars. So past two lanes, only lot and bay cars move, clearing a side down to two occupied lanes: another stall or bay takes them and their count holds. The island test then passed all 691 sides, with every aerial lot and bay count held and 322 cars placed.

When a test failure is fixed in a generator, fix the failing condition with some slack rather than modelling the test's choices. Report the fix's cost against the evidence, and run the island test before the suite rather than fits sampled near the new props.

## Release and arrival rays must sample the same height

The fit test's walk-up let go of forward on a chest ray and then judged arrival with a fresh chest ray from the rest point. At w96215662 west (2026-11-05), a window sill's top sits 1.0 m above the ground, exactly chest height. The release ray hit the sill at 1.485 m, the arrival ray ran 2 mm higher and passed over it to the wall at 1.556 m, and the side failed as "stuck without hitting anything". A stock walk held forward reached the wall with no recovery, so it was the measurement. Arrival now uses the release ray's height. When "stuck without hitting anything" follows a WALK_NEAR_WALL line, compare the two rays before suspecting the ground.

## Walk at a fixed step, in a process apart from timed views

On 2026-11-05 the street-ground curb walks (`building_shots.gd` street views with `moves`) ran without `--fixed-fps`, in the same Forward+ run as frame-time views. At about 15 fps each MOVE_TICK spanned up to 8 physics steps (0.53 m between samples at 4 m/s). So 90 held ticks walked about 20 m, not the planned 6 m, and two walks overshot the sidewalk and never came back down the curb they were meant to test. Run with `--fixed-fps 60` in a process of its own, every sample was one physics step, and all four walks went up and back down. Frame-time views need the opposite, a free-running clock, so give walks and timings separate processes. Before reading a walk, check its largest per-sample step against walk speed / 60.

The same run lost two more views to harness details. A street view camera within about 2.6 degrees of vertical (|dot| > 0.999) fails the straight-above check, and the views after it never run, so tilt a top-down view at least 3 degrees. `--overhead` asked for 110 x 170 m saved a 647 x 404 image: the window could not grow to 1000 px tall, and the camera kept its 170 m height, so the image showed 272 m across. Check a saved overhead's size against the requested aspect before cropping it.

## Subtract overlapping parts, not parts cut against each other

On 2026-11-05 the street-ground review found a full curb with gutters on both sides running down the middle of Bruton Street's right lane. The widened asphalt had been made by subtracting the frozen road ribbon from the widening strip, and the carriageway was then the union of the ribbon and that difference. The two shared an edge exactly along the old ribbon edge, and floating-point snapping left a hairline crack between them. The raised band was then cut against the carriageway, so a sliver of band survived along the crack, and the generator gave it curb faces, gutters and ramps on both sides. Every check passed, because a road-on-both-sides curb is still a valid mesh. Build a union that later cuts something from overlapping pieces (the widening strips reach 0.5 m into the ribbon) rather than from pieces cut against their neighbours. Then add a generator check for the impossible result: here, any curb face longer than 0.25 m with carriageway on both sides now fails the build.

## Judge paint on full-resolution crops, and clip a stretch rule along what it paints

On 2026-11-05, checking every dated photo for red curbs, I read three curbs as grey at contact-sheet size (660 px wide): 13th Street's right side, Gateview Avenue's left past 13th and Avenue B's right. Crops at full resolution showed faded maroon paint with a pale NO PARKING stencil. Sun-faded red on a shadowed curb face loses its hue when downscaled, so a colour call needs a crop of the curb itself. The 0.25 m aerial cannot help: the known red and grey curbs sampled within a few levels of each other. The same round found that stretch rules tested each curb edge's midpoint, so a stretch inside one long straight edge painted nothing, and a stretch overlapping its middle painted all of it; the earlier per-side fix had only appeared to work where edges were short. When a rule gives a range along a line, clip the geometry to the range, and test it with a range shorter than the longest edge.

## Don't let a check report the number its own correction just set

On 2026-11-05 the mature date palms' far level showed a hard black shape over the lower crown for three rounds: a new shadow mesh cast onto the flat impostor quad. The bake's automated check rendered the same shadow, its tone gain evened out the mean against the near level, and it reported tone +0%. It was caught only by opening the sheet and comparing the baked PNG (clean) with the render (not). A step that corrects a value and then reports that value is always green. Report something the correction can't reach (here tone by side and by upper and lower half), and when a number and a picture disagree, compare the stage before with the stage after.

## Prove distance behaviour from frames at that distance, unforced

Vegetation rounds R02 and R03 (2026-11-05): levels forced at one 30 m pose looked matched, while at the real switch the impostor was 5-15 % narrower, because LOD1's grown cards swell the outline; and forcing a level clears the visibility ranges, so a forced frame cannot show whether a shadow survives the switch. Render each hand-over as a pair at its switch distance, and one unforced frame past it. An impostor that picks a baked view also needs one pair on a baked view and one halfway between two. When a LOD1 keeps fewer cards of each clump, grow them by the square root of the card ratio so leaf area holds: on the Job Corps trees (2026-11-06) a flat 1.5 filled the crown, 8-15 % more covered pixels than LOD0 at the switch, and the root halved that.

## Build a big tree from its limbs and check its outline before its colour

On 2026-11-05 two Job Corps trees went through three rounds of tone and foliage pads, and a final review still called them a dense cedar and a garden willow. The crowns were closed shells: pads over a dome hide any limb and let no sky through, and no grade can open them. Sky inside the crown outline read 6-18 % in the owner's photos and 4 % in the model; the same simple measure on height over width, set beside the photo, would have shown the fault in the first round. Grown from a skeleton instead (long limbs, boughs to scattered ends on an irregular shell, foliage only at the ends), the same budget gave a tall open crown with limbs and sky showing. Measure proportions and sky against the photo first, and only then colour. When a card's own shape is the fault, as a comb of parallel strands was, change the card, not its placement.

## Preview a form offline when the fault is the form

After the 2026-11-05 review called the residential pine a round oak, a Godot script dumped the kit's meshes and a small Node rasterizer drew them with sun shadows from four sides, about 2 seconds a sheet with no engine slot. It showed five forms before one render: stacked masses that read as topiary, then boughs and plumes, then a wave of reach turning twice round the tree that made the crown an ellipse, narrow from two sides. Its light is not the game's, so it settles shape and outline, never colour; the mesh dump must not depend on loaded textures, which are null between a re-pack and its import.

A preview must model what removes pixels, or it flatters. The first version skipped the foliage shader's edge fade and sampled a fixed mip, so the Job Corps trees looked sound offline and came back from the engine as a lollipop of pale clumps and a flat lampshade: a wasted run. With the fade and the mip for the distance added, it reproduced those faults, and the next forms held up. Before trusting a preview, check that it reproduces a known fault in a real render.
## A lot's total can hide cars on the wrong side

The Mersea lot reported 29 of 29 cars while the May 2026 aerial's east row of the Avenue A strip had none (2026-11-05, final visual review). Ground had moved the strip's rows about 5 m out, so the stalls ran into the planters; rejected stalls silently pushed cars into the field and the west row, and the total still held. Stalls in different rows of one lot also shared cell ids, so a stall tried for one focus point was skipped for the next. When a lot has named clusters, report placed cars per cluster, and read built positions against the config's `observed` text rather than the count. After another layer moves a row, re-check what stands at its end.

## After merging a layer that moves a shared edge, diff placed rows against the last reviewed world

On 2026-11-05 the merge of the island-wide street ground regenerated without an error and lost much of what the rollout had been reviewed on. Roads widened with no curb were missing from `site.kerb_roads`, so island rules fell back to the frozen ribbon and 32 stops found no curb. Bruton's lamps, set back from the old curb, fell off the sidewalk. Three stop bars stood 10 to 17 m up their approaches, behind a driveway or a same-named way. Crosswalks had changed key from crossing node to crossing way, so a once-per-key guard dropped masts. Each cause was a value that still had a sensible default. Prevention: after such a merge, diff placed rows by id and position, per prop, against the last reviewed world, and read each bar or sign against the crosswalk ahead of it before any engine run. A listing that holds only some roads needs its fallback checked, and a once-per-key guard needs its key checked when the source of the key changes.

## Measure a pile's height above the ground beside it, not its plan coverage

The shoreline rollout's first look (r2, 2026-11-05) covered about 90% of the crest band with stone footprints, yet the review read most sections as one sparse row of low stones with water between them. The stones were bedded into an underlay that fell away right behind a flat shoulder: the highest stone within 3 m of the land edge stood a median 0.27-0.38 m above the verge (57-88% of each segment under 0.4 m) against the photos' 0.5-1 m, and from eye height the gaps between them opened onto the water. A raised core under the crest (r4) lifted the median to 0.68-0.74 m with the same coverage, and the gaps now show dark core instead of water. For any heap or row seen from eye height, compute the highest top per metre against the photographed height, and check what a sight line through a gap meets, before the first render.

## Slide a matched camera to the photo's subject distance

In the same first look, cameras set at the panoramas' own coordinates stood 1.4-3.7 times farther from the riprap than the photos did (contributor bike panoramas with drifting GPS, and an OSM land edge 3-5 m seaward of the real crest), and two panoramas resolved onto the slipway head; four rows could not be judged. Estimate the photo's distance to its subject (here the first stones), measure the game's along the photo heading, and slide the camera along the heading by the difference; where the panorama's own point cannot show the subject, fit the pose from the photo's framing on the path it was taken from. Put the slide in the row's label.

## Take a visual strip's edge height from what is drawn beside it

Joining two shore segments across a small land jog (2026-11-05) left a thin dark line along the land edge there: the shoulder strip outside the outline sat at the riprap overlay's height (6 cm over the land), but inside that stretch no overlay was drawn, only the land, so a 6 cm open step showed the void under the strip. Where a visual strip continues a draped layer across an edge, set its edge height at each station from what is actually drawn on the other side (the overlay or the bare land), not from a constant bias.

## Cull a thinned batch only after its last instance has gone

The shoreline's stones thin out one by one in the vertex shader (each drops out at its own share of a reach set by its size), but each 60 m MultiMesh batch also had a fixed visibility range, which Godot measures from the batch's bounds centre. A batch whose centre passed 165 m vanished together with stones as near as 135 m, which still had to be drawn. From a raised camera this left an abrupt step: past about 145 m the heap became the flat, lighter stand-in slope. The first look flagged that step, the stones' thinning did not remove it, the re-review passed it, and the owner then read it as a second, different wall (2026-11-05). The stand-in's tone, about 1.5 times brighter than the heap, made the step worse. Now each batch's range is its stones' farthest reach plus their farthest distance from the batch centre, so culling only removes empty batches. The stand-in also brightens with the share of stones already thinned out, fitted to the actual stones, at the heap's measured tone. When instances thin out in a shader, never let a coarser cull cut them first. Before calling a fade fixed, measure the band's tone along a long raised view or a set of distance strips.

## Fail a render step on the first shader error

A riprap shader edit read `MAIN_CAM_INV_VIEW_MATRIX` in `fragment()`, but it is a vertex-only built-in in Godot 4.7. Import and `--check-only` both passed; only the rendered step logged `SHADER ERROR`, and every frame of the run was spoiled. Watch the rendered step's log for `SHADER ERROR` and stop the step at once. When stopping a run, signal the innermost `timeout`, which takes the Godot wrapper, Godot and its Weston with it. Killing the outer one released the slot lock while the step's Godot kept running.

## Check a distance fade's outline, on the lightest and darkest stretches

The shoreline's far band passed two reviews on tone and texture crops from one charcoal stretch, yet the owner still saw a second wall (2026-11-05). Line fits of the waterline either side of the step found what side-by-side viewing hid: a 9 px offset at about 145 m in r6, still 5 px after the batch-cull fix. It had three more causes. The underlay's own waterline dipped 1.5 m at that spot, where the land's height and the DEM gradient wandered. The stones stood 1.2-2 m past the underlay's waterline, so the outline retreated as they thinned out. And the wet underlay's low roughness mirrored the sky as a pale foot along the water. That sheen also made up most of the dark underlay's brightness, so it ignored the segment's tone and the far band went dark on the palest stretch. Solving each cross-section's fall to a waterline smoothed 40 m either way left 2 px, under the noise; stones now show at most 0.4 m past it; and a matt underlay lets its albedo carry the tone, with band L 62-68 on the darkest stretch and 74-83 on the lightest from 60 to 180 m. For any level-of-detail change, fit the silhouette as well as sampling the tone, on the lightest and darkest stretches. If a dark surface's brightness barely answers its albedo, suspect specular. Smooth such a line in plan and read it where each section's ray crosses it: smoothing the distance along the sections kept a 36-degree corner where the outline jogged at the Sailing Center, a 15 px offset that showed once the stones past the waterline went. After removing anything, re-check the joints next to it.

## Run npm ci in a new worktree before queuing the suite

On 2026-11-05 shore-reset's one budgeted `tools/test.sh` waited 1 h 46 min for its locks, passed every Godot stage, then failed its last three stages at once with `ERR_MODULE_NOT_FOUND` (earcut, polygon-clipping), so that commit has no single clean suite run. An earlier review worktree and its author hit the same snag. `git worktree add` copies only tracked files, and `post-create.sh` runs `npm ci` only in the main checkout. Run `npm ci` in a new worktree before queuing the suite, and confirm `node_modules/earcut` exists.

## Run the short contract tests on a merged tree before spending a suite

Each rollout passed its own suite, then the first suite on the merged rollouts (2026-11-06) failed `headless_world_material_contract.gd` in its first minute: vegetation had added a route row saying `terrain_breakwater` keeps the builder's own material, while the shoreline had routed that overlay to its bare-rock material. Git merged both without a conflict, because neither branch had the other's line. A rule held in a test and a rule held in the code it tests can diverge across branches. After a merge, import and run the seconds-long headless contracts in the merged tree before queuing a suite with a fixed budget; a suite that fails in its first minute still runs to its end.

The two contracts that scan every script under `game/scripts` fail on any new script that makes or writes materials or drawables until it is classified there: `headless_shader_warm_up_contract.gd` (CLASSIFIED) and `headless_material_sharing_contract.gd` (BUILDS, OWN, WALKS). The far stand-in's first release suite (2026-11-21) failed both after its focused checks had run only the hall's own contracts. Run them, about a minute each, whenever a change adds such a script.

## Take a stand-in's shape from what it stands in for, section by section

Building 1's far stand-in (2026-11-21) ran its hall zone from the north annex's end at the hall's full ceiling, floor + 13.05 m. The Shell there is the annex, under its own ceiling at floor + 8 m and the west wing's two-storey roof at 14.75 m, so in the far state 4.8 m of the stand-in's east and end walls stood above that roof. It showed on every high jetpack approach for 77 to 40 m, yet the author's motion sheets and the owner's stills looked only through the door; the visual review found it by differencing whole following frames against held ones. The cause was a proxy sized from the plan's extents rather than from the detailed part beneath each section. `headless_interior_far_stand_in_contract.gd` now looks at every interior with a stand-in from all round and above, far and then near: whatever it draws on the interior's layer must be seen only through the spec's declared openings. A single exact sight line can slip between two hiding faces along their shared edge, so it counts a point only when sight lines 2 cm around it are clear too. When a stand-in, LOD or proxy is added, run that kind of outside check before any capture, and difference each following frame whole against its held twin.

## Caption an Esri aerial with the date of its zoom level

Esri World Imagery serves a different capture at each zoom level. Over Treasure Island, levels 12 to 19 (about 0.24 m per pixel or coarser) are the Vantor capture of 2026-05-26, and level 20 (0.12 to 0.15 m) is 2025-08-29, checked with the service's identify call on 2026-11-05. In the clutter rollout a reviewer took the finer crop for the newer one and an August 2025 lot count reinforced that, until the metadata was checked: recounted on May 2026, the Mersea lot has 29 cars, not 36. Check the date for the exact level you use, caption each aerial with that date and its scale, and cite May 2026 only from level 19 or coarser. Resolution says nothing about date.

## Measure a card at the mip the view uses

On 2026-11-06 a new shrub card with seed heads about 6 px across in a 512 px cell passed by eye at full size. At 25 m (mip 3) the alpha test kept 2 % pale pixels where the old card kept 66 %, so pale shrubs read as a dark hedge across the owner's view. Box-filter the card down its mips, apply the shader's cutoff and boost, and read the kept coverage and mean colour before a render. Put fine detail in patches that survive: the next card's sprays of fine heads kept 59 % pale at the same mip.

## Project what a rule plants into the matched pose before a run

Two rounds of ditch planting looked fine in plan and came back as a wall of stems and a hedge line, because a band by height is a straight row from the bank. Drawing each plant's base and top through the pose's camera over a flat ground takes seconds, and the share of the view's width it covers, with its longest unbroken run, says whether a row will show. A band that follows a contour needs its height to wander.

## A shader tint marked source_color is sRGB, not a percentage

On 2026-11-06 a dull shrub material took a tint of 0.42 as if it meant 42 % brightness. The foliage shader's `tint` is a `source_color`, so the engine converts it to linear and 0.42 multiplied the card by 0.147. The mound's shaded side came back at sRGB 22 and read as black blobs in two matched views, worse than the green it replaced. Before setting a tint, convert it to linear, multiply it by the card's linear mean, and compare the result with the neighbouring plants on the sunlit and the shaded side.

## Name an aerial mark from its shape and a ground photo

Five bright 2 m marks in the Johnson St lot (2026-11-06) were first reported as cars and then as pole heads; at full zoom they had two lobes, and the owner's photo showed four of them were aisle arrows. An aerial at 0.24 m can't name a small mark on its own. Look at the shape at full zoom and find one ground photo before reporting what it is; until then call it a mark.

A species named from an aerial alone must be checked against a dated street view: the 4th Street lot's young trees were traced as star-shaped palm crowns on the May 2026 aerial, and Sep 2025 photos showed open deciduous broadleaves (2026-11-06).

## Test a traced edge against one photographed distance

The same lot's outline followed the aerial's dark edge, but a photo put the arrow 1.5 m from the curb where the trace had 2.2 m: the dark band behind the curb reads as asphalt from above. Where a photo shows an edge and a painted mark together, compare that one distance with the trace before building on the edge.

## Give every join of a new surface a framed view

The first lot was cut round a road's rounded end cap, and no sheet framed that join, so only the reviewer's raw top view caught it. The aerial's joint was straight. List each place a new surface meets existing ground in the first views file, from above and at gameplay height, and when a new surface counts as road, apply that everywhere the code asks what an edge faces.

## Diff a shared map per surface after adding a rule

The paving-edge wear rules (2026-11-06) named land and two area surfaces and drew a band about 5 m wide. The ground-cover map then gives every drawn cell off the ruled ground the weights of its nearest ruled cell, so the band spread up to 29 m across whatever had no rule of its own, in Voronoi patches. On roofs and yards that never shows, but Cityside's event lawn reads the map: 556 m² of it went tan, in a straight-edged wedge. None of my road-side views framed it and I missed it in the overviews; a per-surface diff of the map showed it at once. After adding a rule to any shared map, tally the changed cells by top surface and distance from the rule's own ground, and shoot one ground view on each protected lawn.

## Set a tint from two rendered samples

The shoulder's gravel at tint 0.91 rendered 215 and at 0.40 rendered 105, far darker than the ratio predicts, because the renderer's tone curve steepens. Two renders of one material give the curve; fit it, then pick the tint.

## Binding the same method twice is one signal connection

On 2026-11-06 Mersea's two reflection probes were settled with `ready.connect(_settle.bind(probe))` in a loop. Godot compares the method without its binds, so the second connect failed with "already connected" and that probe never settled, which would have stopped startup on the generated path. The bake still exited 0 and passed its reload check, and only its log showed the line. Connect once and loop inside the callback, and read a run's `^ERROR` lines even when it exits 0.

## Carry material colour in vertices as sRGB bytes

The bake merge moved each surface's base colour into vertex colours (2026-11-06). Linear values rendered far too dark in Compatibility (`#808080` came out at 70 where the material gave 143), so store sRGB and set `vertex_color_is_srgb`. A vertex colour stores 8 bits per channel and the engine truncates, so 0.5 becomes 127: round to the byte and aim a quarter step above it. Measured on 240 real material colours at the same pixels, the result differs from `albedo_color` by at most one level in both renderers.

## Compare embedded resources between bakes by content

A geometry proof between two bakes showed 11,431 triangles with a different material, all on Mersea and Building 600. Their embedded noise textures get a new scene-unique `resource_path` in every bake, so a path comparison reported a change that wasn't there. Describe embedded resources by their stored properties.

## Don't gate on a short timed sample in a browser

The web smoke's run-speed check took two position reads 550 ms apart (2026-11-06). The merged build read 24 m/s against a limit of 21 while the player's true speed was 20: Chrome stalls for about 330 ms twice during a run, on main too, and the first read landed either side of the physics catch-up burst. Main passed only by that order. A replacement timed between the stalls failed when one reached its window. Gate on something a stall barely moves, such as distance over a hold, and say what the limit means as a true speed. Before naming a cause, log frame timestamps into a preallocated array, which changes nothing, and compare with the known-good build. Prove a new check can still fail.

## Read the endpoint's reference before designing around a reported limit

The first Mac publish job (2026-11-03) kept one fixed tag and swapped the zip inside it, because a community report said GITHUB_TOKEN can't move a tag past a `.github/workflows` change. The owner then couldn't tell a new build existed. The [Create a release](https://docs.github.com/en/rest/releases/releases#create-a-release) reference, read on 2026-11-07, gives the wider rule: a release whose commit adds or modifies files under `.github/workflows/` relative to the default branch gets a 404 or 403 unless the token may change workflows, which GITHUB_TOKEN never may. So the limit follows the difference from `main`, not the commit's own change: by that rule a new tag at the head of `main` is allowed, and a commit behind a later workflow change is not. Before a reported platform limit shapes a design, read that endpoint's reference and the client's source, and put the rule and its link in a comment beside the code that depends on it.

## Rectify the aerial into the building's frame before planning its massing

For City Building 201 (2026-11-06) the brief estimated a 15 m market and a single flat mass. Resampling the May 2026 aerial into the footprint's own axes (metres along and across, grid every 10 m, OSM outline drawn on it) took a few minutes and showed the rest: four parallel roof strips with a dark monitor, a 19 m sign roof standing 5 m forward of the OSM line, and canopies whose outer edge, not the wall behind them, is what OSM traced. Fitting each photo's camera against the footprint then gave tier heights to within about 0.3 m, and the first engine render overlaid the photos within a few pixels. Before planning a large building, rectify the aerial this way, and read which physical edge each OSM line follows before deciding where walls go.

## Check a fitted camera against where it could really stand

For City Building 201 (2026-11-06) the fitted camera for two Street View crops sat in the far parking strip with their headings swapped, and it still matched the building corners to about 2 degrees. The tan container placed through that camera landed on the Avenue H lane, which the visual review caught. Two container corners on the rectified aerial put the camera in a traffic lane, and the next render lined up with the photo at once. A fit to a few distant corners can look right from an impossible spot. Before placing anything through a fitted camera, check that it stands where a Street View car or a person could, and check the placed object against the aerial as well as the photo.

## An emission image adds to the emission colour

On 2026-11-06 the Aracely storefront's dark glass came back flat grey after plain-colour emission was added for string-light bulbs. The new branch set `emission` to the albedo colour, white for an image material, and StandardMaterial3D's default operator adds the image to that colour, so every pixel gained the whole emission strength. Keep the emission colour black when a material has an emission image, and sample the glass in the next render rather than the bulbs that prompted the change.

## Count a family's openings against the bays you wrote

On 2026-11-06 midrise_family dropped windows on four faces of r133351 without a word: `_placed` returns nothing when a bay is narrower than the window plus its piers, and a neighbouring wall inset had moved one face's start by a metre. The build stayed valid and the first render was the first sign. After authoring a scheme, check each face's windows in the offline preview or dump before spending a render, and widen the bay or the window, never read a valid build as all openings placed.

## Prove a ground-cover rule changed the map before you render it

On 2026-11-06 a `within_sources` lawn rule for the school frontage named the relation the ground sits around, not a source that owns that ground, so the rule matched nothing, the generator ran clean and a full render showed the same dry grass. Read the map's channels at a point inside the rule's box after a generator run (`convert map.png -crop 3x1+x+y txt:-`; ImageMagick `compare` called the fixed map identical because the map's alpha is 0), and pick `surfaces` or `within_xz` by what the ground under the rule actually is.

## Keep sun out of a texture; a shadow belongs to geometry

On 2026-11-06 the owner set the direction for a future time of day: no sun-direction shadows or highlights painted into textures. An audit of the Aracely set found four images with light in them although their prompts said "even flat lighting": a louvred grille with a bright top and a shadow under every blade, blinds lit from above slat by slat, ledgestone with a dark band under each stone, and plants with sunlit tops. Say what the light must not do in the prompt ("no darker band under a stone, no bright top edge"), zoom to each image at full size before packing it, and build anything that should cast a shadow, such as louvres and wall planters, as geometry. Dark joints and weathering are fine.

## Read a heavy feature off two photos before composing it

On 2026-11-06 the Aracely mural's disc chain had been composed from one matched view and sat a metre too low and three metres off, hidden by planting, while still reading as "a chain" on the sheet. Zooming both dated photos showed it runs at 1.2-2.5 m with its largest disc at the wall's middle, and that the two steel heaters stand off the wall: the same heater lands on different stations in the two views. Take stations by cross-ratio against the wall's vanishing point, calibrate one photo with the features common to both, and use parallax between them for anything off the wall.

## A dark shape on a card surface may be the core poking through

On 2026-11-07 hard-edged wedges hung down the Aracely hedge, and I reported them as tree shadows because they survived a neutral-light render, though that switch keeps the sun's direction. The reviewer read them correctly as a layer showing through: the hedge core swells with height by its `lobes` and `bulge` terms, while the leaf cards sit at a fixed lateral, so wherever the swell passed 1.03 of the half-depth the core came out in front, wide at the top and narrowing down. Check a suspect by the shapes that made it: compare the two surfaces' offsets before naming it a shadow, and keep any core inside the layer that clothes it.

## Compare every face a shared colour touches

On 2026-11-07 a note to turn a cream corner olive went onto the gym's whole `fascia_edges`, and the cafe's upper tier, white in the entrance photos, came back khaki at 204,203,178 against 238-247. The corner seen from the west and the tier seen from the east are the same surface. Before editing a shared material, list the faces it covers and the photos that show each, and take a fixed-pose sample of each after the render.

## Read HDR phone footage through its transfer, and anchor colours to it

The owner's iPhone video of the ditch (2026-11-06) is HLG in BT.2020 with Dolby Vision. A plain ffmpeg frame came out flat and grey; tone-mapped by hand it looked right, but the curve still lifted the darks: the same lot asphalt read (96,88,86) in a frame and about (65,65,68) in the owner's SDR photo. Check `color_transfer` with ffprobe before extracting a frame, and set a material from the ratio to something the game already draws (here the lot's asphalt), not from a frame's raw values.

## Measure a colour complaint's hue and grain before changing the colour

The owner called the ditch "too red", and the first reading blamed an over-red palette. At native resolution the real floor was the redder of the two: about half its pixels crimson and red, against 1 % in the game, with mean colours almost equal. The game's fault was a smooth orange stain with 2-3 times less fine contrast. A mean colour would have hidden that, and desaturating would have made it worse. Compare hue histograms and local contrast at full resolution, and report what a complaint really means before tuning.

## Ray-cast a ground shader through the matched pose before spending a render

Porting the marsh branch of the ground shader to a short Node script, over the land's height raster and through the frame's pose, took minutes and ran in two seconds. Its first picture showed what no palette could fix: on land heights alone the floor began 30 m from the camera where the real water stands 12 m away, because the 32 m land grid smears a real bank. That led to a level floor in the terrain and a signed-distance map of the OSM outline. For a procedural ground, preview the form through a real pose before the first engine run.

## A zone's ground, fences and yard rules run only when it is a pilot zone

The Mersea promenade zone (2026-11-06) passed every schema check with `pilot: false` and would have drawn nothing: `streetGroundSettings` skips a zone that isn't a pilot, and fence and yard rules run over the pilot shapes alone. The first sign was an OSM fence row still reserving ground after a rule had cut it. A fence row with no `prop` is data, not a built fence: it holds its footprint in placement while nothing stands in the game, so read `prop` before saying a fence is built or unbuilt. Turning a zone into a pilot also starts building the OSM fences that reach its polygon, so keep the polygon tight or cut them by rule.

## Solve a walking video's camera from known objects, not one assumed height

Every ground projection of the Mersea video (2026-11-06) assumed the phone 1.15 m up, and it placed the poured slab's end 3 m short, drew a wide buff wedge where the frame shows a narrow band, and put the frame's B1 camera on a plaza the frame doesn't show. The check was a chair: 55 px tall at the distance its feet gave was 0.6 m. At 1.4 m, and 6 m further along the road, the same pixels put the joint, the baulks, the crossing and the bank's edge within a metre of where three other frames had them, and the plaza fell just below the frame, as it does in the footage. The height wasn't constant either: two later frames still fitted 1.15 m. Before tracing an outline from a frame, test the camera against an object of known size and a feature another frame has already fixed.

## A rough surface's colour can be its specular

The promenade's mulch, seal and verges (2026-11-06) wouldn't take their tints: blue stayed about 80 whether the albedo asked for 29 or 62, and warm asphalt read mauve. Plotting render against albedo across materials gave about 60 + 0.75x, an offset no tint could reach: StandardMaterial3D's default specular of 0.5 was reflecting the sky at a walker's grazing angle. Dropping it to 0.2 gave the tints back. If a tint moves a channel less than it should, measure two or three materials before changing the colour again, and set the specular for what the surface is.

### Measure a mixed surface by its distribution, and look at it full size

The Mersea floor took four render rounds (2026-11-06 to 07) of mean-colour tuning toward "a fine crimson stipple", which blended to a flat brown at any distance. Cropping the 4K frames at full size showed something else: ragged crimson drifts over dark litter, with lenses of straw and green. The numbers agreed: the footage's floor was mean sRGB 88,62,49 with luminance p10-p90 of 47-91 and a reddest tenth of 105,61,54; the render was 100,73,59 with 63-96 and 109,75,61. A mean can be right while the surface is wrong, and my eye was no better: the footage looked far more saturated than its mean. For any stippled or mixed ground, crop the reference at native size before designing, and compare mean, percentiles and the extreme deciles at the same box, the same scale.

## List a zone's trees before the plants under them

On 2026-11-07 all three tree rules of the new Garden Walk zone placed 0 of 8, twice, at 7 minutes a regeneration. Scatter rules run in the zone's order, and a tree's 0.8 m footprint overlaps the low plants already placed; the audit's rejection reasons are island-wide, so nothing named the cause. Put tree rules first in a zone's list, and after a regeneration read each rule's `placed` in `street_detail.json`'s `zones`, not the island totals. A tree in a bed narrower than its footprint also needs its rule's `surfaces` left out. Trimming a zone's polygon can bite too: a way with under half its ribbon's vertices inside no longer counts as the park's own, so it bars plants as a road again, which is the likeliest reason two island trees vanished until the zone's end moved back.

## Check a new surface name against the loader before a run

A surface material added to the generator's list generated cleanly, then failed the world load with a bare `record_schema` (2026-11-07): `generated_world_contract.gd` allows `surface_bias_m` only on `park_*` names and its yard list. Name a new draped surface `park_*`, or extend that list in the same change.

## Move a fixed view's target when a wall moves

A focused view's target must lie inside the building's bounds. Pulling one wall back 0.8 m on 2026-11-07 left seven targets outside, and the run stopped after loading the world, on the third view. Compare every target with the bounds the headless build prints before an engine run; a target further along the same ray keeps the pose.

## A pilot zone cuts the street ground under it

The Garden Walk zone (2026-11-07) was drawn past both ends of the walk and over the Cravath sidewalk. A pilot zone with `kerbs: false` removes the rule streets' kerbs, ramps and sidewalks inside its polygon, so the sidewalk stopped in hard diagonals against grass and the code review, not the render, named the cause. Stop such a polygon at the back of the street's sidewalk: plot the baseline `street_kerb_concrete` and `street_kerb_verge` triangles first and trace their back edge.

## Frame every side of a neighbour the changed ground touches

Garden Walk's wider terrain raised one block of accepted 490 Avenue of the Palms and tore the surface at the walk's north end (2026-11-07). The pack framed the sides under study, so arithmetic found the block's step at its far end and a reviewer's crop found the tear. Before the first review, list each neighbour side and junction inside the terrain diff and frame each one, and look again at every join the wider ground moved.

## Bring a zone's ground under the street's back slope

A rule street stays its back slope's run plus 0.2 m clear of a pilot zone, so paving drawn to the zone's outline leaves land, an OSM path ribbon and a grass slope between it and the sidewalk. At Garden Walk's ends these read as torn edges and dry-grass strips (2026-11-07). Set `surfaces.reach_m` and draw the layers on under the sidewalk's top. A top-down map of the generated records, coloured by material, shows such gaps after a regeneration without an engine run.

## Check a raised neighbour's floor when terrain moves

The same override lifted the ground 1.6 m above the floor of accepted neighbour 490, and the fit test and the family A/B could not see it: walls still met the ground and the build was unchanged. When an override reaches a neighbour's wall, compare its floor with the new ground along that wall, and read a dated photo of its base before choosing between tapering the ground and moving the floor.

## After merging terrain edits, compare the surface, not its triangles

The 2026-11-07 release merged two terrain sites, Mersea's and Garden Walk's. Against the parents 40 chunk records matched neither side, some by hundreds of triangles, and land cells near the Johnson St lot looked changed. The two edits never touch: the adaptive land mesh re-cuts cells where they near each other, so the same surface gets different triangles. Sampled at 0.5 m over the whole island (13.7 million points), the land and the top visible surface followed the one side that changed them, with no miss over 2 cm. When two sides edit terrain, rasterize land height, top visible height and top material in all four worlds and compare three-way before reading any triangle residual. It takes seconds. Count a change both sides made once, or the residuals double.

## Time a draw-on-demand viewport while it draws every frame

On 2026-11-07 `viewport_get_measured_render_time_gpu` read 0.0 for both ground captures three frames after each `UPDATE_ONCE` draw, which looked like a free capture. Drawn every frame for a moment (`UPDATE_ALWAYS`, read after 30 frames) they read about 1.0-1.9 ms and 0.2 ms. Read a viewport's time while it is drawing, and treat 0.0 as no reading, not no cost.

## Send an engine run only after the step that prepares it has returned

On 2026-11-07 a prep command and the engine run that needed it went out together as two parallel tool calls. The prep was refused (it held a force-push), and the run started anyway with no plan and no bake, and spent one of a fixed budget of runs on nothing. Wait for the prep's result, or chain the two with `&&` in one command. A second commit would have done what the amend and force-push were for.

## Vary detail at the scale the gameplay camera resolves

The first grass (2026-11-07) varied blade by blade. In close crops it looked right, but from the normal camera at spawn the owner saw softness, not grass: variation finer than a pixel at 10 m averages away. Tuft-to-tuft colour, a few much taller tufts and patches a metre or so across are what survive at gameplay distance. Judge detail from the stock camera before a close crop, and put the variation at the size that camera resolves. Any one new feature can overshoot just as fast: seed heads on every tuft read as a wheat field until they went on about one tuft in ten.

## A rough reflection fades at grazing angles; give the sun its own roughness

The bay water's first render (2026-11-07) put each layer's averaged-away wave slope into ROUGHNESS (about 0.4 far out), and the far bay came back a dark slate band under a pale sky. Godot 4.7.2's sky reflection weight is Karis' env_brdf_approx: at roughness 0.4 it is about 0.24 at a grazing view, against about 0.65 at roughness 0.15, so the sky's reflection, which carries water near the horizon, collapsed. Keeping ROUGHNESS low (the sky reflection's own sheen plus a tenth of the lost slope) and passing the full lost slope to a custom light() through a fragment varying for the sun's GGX brightened the far water toward the sky while the glitter path still widens with distance. For any shiny surface seen low (water, wet stone, glass), check the reflection weight at its grazing angle before raising roughness, and split the sun's lobe from the sky's if they need different widths. In the same pass a contract checked `is Texture2DArray` on an imported wave array; the importer gives a CompressedTexture2DArray, which is a TextureLayered, not a Texture2DArray, so the check failed: test an imported layered texture with `get_layered_type()`.

## Unproject with each renderer's own depth convention

The water's outer ring had to reach a share of the camera's far plane (2026-11-07). The suggested way, unprojecting NDC depth 0 and 1 and taking the farther, works on Forward+, where RenderingDevice reverses depth into 0..1 (far at 0; servers/rendering/renderer_rd/storage_rd/render_scene_data_rd.cpp, Projection::set_depth_correction's defaults). Compatibility reverses depth without remapping it (`set_depth_correction(p_flip_y, true, false)` in drivers/gles3/rasterizer_scene_gles3.cpp), so its far plane is NDC -1 and depth 0 is a point about 2 near planes out: the web ring would have been about 16 cm wide. Pick the far NDC with `#if CURRENT_RENDERER == RENDERER_COMPATIBILITY` and check both paths in the first render. In the same change a hash that wrapped its input at 289 met cells that wrapped at 300, so cells 11 apart came out identical; give a periodic pattern a hash whose own wrap (if any) is a multiple of the pattern's period, or a sine-free hash with no wrap.

## A respawn spot must be stable, not merely on the island

On 2026-11-08 the owner watched cars that went into the bay come back on the sloping verge above the east shore's riprap, roll back into the water and come back closer each time. The car noted a "safe" spot every 0.25 s whenever it was inside the outline, on three wheels and upright, and the return took the newest one at least 2 s old: by the shore that was a spot on the slope a few metres above the stones, and the car rolled down it, coasting, as soon as it was put there. The contract's own plunge passed with the return 2 m inside the edge, because it checked only "on land, upright, facing inland". A spot to come back to must hold the car by itself: note only spots on four wheels, level (under 4 degrees), turning slowly and well inside the edge (12 m, measured when noted), prefer a road among them, hold the car on its brakes once it is put there until the player drives off, and test that it stays put for several seconds with nothing pressed.

## Orient a fan triangle from the quad's diagonals

The street-clutter kit's wheels (2026-11-08) were invisible from the inside and the middle of every rim face was see-through from outside, on every parked car since the kit was built. The rim face's centre is a fan of quads whose first two corners meet at the axis; the builder chose each quad's winding from cross(b - a, c - a), which is zero there, so the `>= 0` test kept whatever order the quad came in, and those triangles faced inward. Wherever an edge of a quad can be zero (a fan, a lathe profile starting on its axis), orient it from (c - a) x (d - b). Then check a mesh that should be closed by casting rays at it from all round: the first triangle each ray meets must face it (here 28-33 % failed before, none after).

## Key session state by its owner, not by a key that repeats

Broken fence bays were kept by their bay key alone ("0:8", run and index), which every fence row reuses, so once one fence lost bay 0:8 no other fence's 0:8 could break: the car passed through it while it stood drawn and still stopped a player on foot (found by the athletic-fields author, 2026-11-08). Key such state by the owning row's id and the local key, and in the test break the same key on a second row.

## A packed array taken out of a Dictionary is a copy

The cars' ground over the riprap (2026-11-10) filed the outline's edges into grid cells with `(cells[cell] as PackedInt32Array).append(edge)`. Every cell stayed empty, so no shoulder vertex found the outline, the ramp up to the lifted crest was never built, and a car met the lifted shoulder's edge as a 0.55 m step: crept at it, the car hung there; fast, the step launched it. In Godot 4 a packed array read out of a Dictionary or an Array is a copy, and appending to it leaves the stored one unchanged. Keep per-key lists that grow in an `Array`, which is held by reference, or write the packed array back. Before the first gameplay run on a new collision surface, probe it with rays along a known line and compare the hit heights with the intended profile; one probe run found this, where three contract runs had only shown its symptoms.

## Read a stalled vehicle's body contacts, not only its wheels

On the cars' ground over the riprap (2026-11-11) a car crept at the crest at 2 m/s slowed to 0.44 m/s in one contract run and to 1.3 m/s in a probe run of the same code. Wheel readings (compression, wheels down) suggested lost traction. Logging the body's own contacts each tick (`contact_monitor`, then the direct body state's contact normals and impulses) showed the cause in one run: the front bumper riding a 30-degree climb and the belly dragging on the slope up to a sharp crest, both with normals tilted back, while the front wheels hung in the air. A level or falling top with no rise just before the crest fixed it. When a car stalls or slows on a surface, log its body contacts first, and run a few lateral offsets and speeds in one probe, because single runs of a car on rough collision diverge.

## Hold a raycast-wheel car against its springs' push along the ground too

A car put back on land and held on its brakes crept 1.6 cm in 4 s on a 4-degree verge (2026-11-11), failing the contract's 1 cm drift limit, while it held still 0.3 m away. The held tyre force cancelled gravity's pull along the ground under each wheel, but the wheel's spring pushes along the body's up, which is not square to the ground triangle under that wheel, so part of that push ran along the ground unchecked. Cancelling the along-ground part of both the weight and the wheel's own spring force held it at 0.000 m on every spot. A probe that put the held car down at the failing spot and a good one, at several drop heights, showed in one run that the spot mattered and the drop height did not.

## Count frames, not seconds, in a --fixed-fps test

The pause check written for grab-bag-20261111 (2026-11-11) first waited two seconds of wall clock while the game was paused in `headless_gameplay_contract.gd`. Under `--fixed-fps 60` headless every frame advances game time by 1/60 s however fast it runs, and a paused game runs thousands of frames a second, so those two seconds were minutes of the contract's frame-counted 240 s guard timer, which fired. Under `--fixed-fps`, wait a number of frames (180 for three seconds at 60); keep wall clock for rendered runs at real speed.

## A shortened test settle can land without a floor contact

The first direct settle in `world_harness.gd` (2026-11-11) put the stock player 2 cm above the ground its fall would land on. It had stood on a floor before the move, and a `CharacterBody3D` keeps `is_on_floor()` through a teleport and `set_gameplay_enabled(false)`, so its first `move_and_slide` snapped it down (`floor_snap_length` 0.35 m) and reported `is_on_floor()` with no slide collision, and the fit's start-support check, which reads the slide contacts, failed. A start 0.4 m above the swept landing then passed one building's fit (w95934125) but failed the suite's whole-island test at w95934106 west with the same signature, and the 2 m fall was restored. A per-tick trace the same day (a 10 s fit with `--street-detail on --use-prebuilt-world`) found why: the landing came from one `body_test_motion` swept 3 m down, which Godot Physics casts as an eight-step bisection, and there its fourth step, at 2.06 m, reported no collision with the capsule 6 cm into the land 2.0 m below. So the start was 0.34 m up, inside the snap. Don't place a body to within centimetres with one long test motion: a capsule swept straight down is a taller capsule, so query that statically (`intersect_shape`), or sweep in short steps. Trace a new settle with a player that last stood on a floor, as the fit's second side does. The settle now skips the fall down to 0.4 m only once the player is off the floor and that static query is empty; a player still on the floor from its last walk first ticks at the 2 m drop, which clears that state. The island test walks a quarter fewer ticks with the same verdicts. Its arrival points are not bit-identical to the old ones, though the base was across two runs: at 5 or 6 of 691 sides per world the walk-up chose another start. The likely reason, read from the 4.7.2 source rather than traced: Godot Physics culls a test motion's candidates by the moving body's cached shape AABB, which its recent motion stretches, so the start preflight's results depend slightly on how the player moved before. Compare verdicts, not exact positions, across a change to an earlier walk or settle. One building's fit does not prove a change to the shared settle or walk-up code: run `island_test.gd`, which walks every scored building, before spending the suite.

## A slanting run-up curves aside

The stock controller speeds each world axis up apart (`move_toward` per component), so a run from rest along a slant first goes off at 45 degrees and ends about 1.1 m to the side of its line after 4 m. A goal test's kick aimed along a goal's slanting axis missed the ball that way (2026-11-11). When a test needs a stock run-up to hit something, run along a world axis or line up from far enough back.

## An Area3D reports a fast mover a tick late

The pitch's ball pushes a character its touch area overlaps, but the area's overlap list is the last physics step's: at the stock full run, 20 m/s or a third of a metre a tick, the capsule was already past the ball's centre when the ball read it, so the push's closing test refused every full-speed kick (found 2026-11-11; the contract's run test started 4 m back and reached only 14 m/s). Test a contact at the speeds players reach, and judge an approach against the mover's position a tick earlier when the reach is under a tick's travel.

## A teleported car's body moves a tick after its visual

`DrivableCar.place` (and the vehicle manager's `drive_from`, which uses it) moves the drawn car at once but the body only in its next `_integrate_forces`. The sound integration's first request-log test (2026-11-14) judged the getting-in door sounds "far" because it read the body's position on the tick it was placed, and the engine run was lost. In a check about an event, take positions at the moment of the event, from what is drawn, or wait a physics tick before judging distance.

## A label's scene text is state once its visibility follows that text

On 2026-11-11, acfbab4d made Resume show the HUD's prompt panel whenever its label held text. The label still carried the scene's placeholder `F  Drive`, harmless while only `set_prompt()` showed the panel; after it, every Resume showed `F  Drive`: on a touch screen for good (nothing there sets a prompt; on an upright phone it sat under RUN) and on desktop until the player first walked up to a car and away. The release smoke's own shore-wall shot showed it with no car in sight, and no test looked: the touch case built the touch controls on a desktop-configured world at 1440 × 900 and never paused. Keep no placeholder text in a node whose visibility follows its text. When a change starts deriving visibility from existing state, check what that state holds at startup on every input path. Test a touch change through main's own touch setup (`use_touch_controls()`, which `_ready` and both touch tests call) at a phone size, with a pause and Resume (`game/tests/headless_touch_drive.gd`).

## A paused clock is zero for every node, pause-proof menus included

The pause sets `Engine.time_scale` to 0 (main.gd's PauseClock), so every node's process and physics step is 0 while the pause menu shows, even in a node set to process always. Godot 4.7.2's `ScrollContainer` times its touch fling by the process step and divides by it (`drag_speed = diff / get_process_delta_time()`, scene/gui/scroll_container.cpp), so a finger dragging a scroll view in the pause menu on a phone would compute an infinite or NaN speed; it runs only where `DisplayServer.is_touchscreen_available()`, so headless tests and desktop never show it. The credits screen (2026-11-12) scrolls a finger's drag itself, one for one, and stops the left-button events a touch screen makes from the finger before the container's own drag reads them (hud.gd `_on_credits_scroll_input`). Before putting anything that integrates over time into a paused screen (a fling, a tween, a timer, smooth scrolling), check how it reads delta; drive it from input or unscaled ticks, and test it with the tree paused.

## A NaN resets a running minimum in GDScript

The car stance test (2026-11-12) found each spot's nearest drawn triangle with `best = minf(best, distance)`. One degenerate triangle in the imported mesh made a distance NaN; `minf(best, NaN)` returns NaN and the next `minf(NaN, d)` returns `d`, so "the nearest" became whatever triangle came after it: 0.68 m on hoods the feet stood 3 mm above, while a ray straight down from the same feet read the right height. Skip triangles with no area and any NaN before a running `minf`/`maxf`, and cross-check one such value outside the engine (the same mesh in Node gave 0.352 m) before blaming the geometry.

## Check that a generated mesh puts the right part in the right place

The car rework (2f01bb8b, 2026-11-11) placed the lid's crease column by the median crease over all rows; on a sedan or fastback, whose long hood and deck rows have their creases near the shoulder, that left the side glass a single strip of triangles that no cut reached, so the windows were painted over at every level (and every body's at the far level). Every face check passed (no degenerate, inside-out or folded faces), and three engine rounds went by because the reviewed views were the owner's three. A check of meaning caught it at once: a ray straight in at each side window must meet glass first, for every body and level, and it passed on the owner's committed kit. After a change to how a generated mesh is tessellated, run such checks across every variant (here `tools/check_street_car_meshes.mjs`), and compare them with the last good asset, before rendering.

## A collision hull as round as the body rolls like a barrel

Cars collided as two boxes until 2026-11-11; as lofts of the drawn body's sections (so a player stands on what is drawn) a car knocked over in the vehicle contract kept rolling over its crowned roof and rounded rails back onto its wheels on all three tries, where the boxes had stopped it on its roof. Keeping only each section's corners within 1.5 cm of the outline, symmetric, with the roof flat out to its rails at the drawn height 0.7 of the way out, stopped it on its roof again, with the whole contract passing and the player's feet within 2 cm of the drawn roof. When collision changes shape, run the dynamic cases (rolls, pushes, ramps), not only the stance.

## Measure a pile-up before shipping more detailed collision

The HD street cars (acdf5c88, 2026-11-13) collided as two or three detailed convex hulls a car (up to 85 vertices and 227 edges a piece). Godot Physics tests two convex hulls at a query margin over every pair of their vertices and edges, so the vehicle manager's and the fence breaker's per-tick shape queries cost 1.5 to 13.5 ms a pair of touching cars on the desktop, and a pile-up ran 7 or 8 physics steps of about 50 ms a frame on the web (1 to 2.5 frames a second). One hit looked fine, because a lone shoved car moves off; only a shoved car meeting the next kept cars pressed together. Nobody had crashed into a row in review. When collision gets more detailed, run a pile-up (`game/tests/headless_car_pileup.gd`), keep per-tick queries on simple proxies (the box round a car's pieces, `vehicle_reach.gd`), and let moving bodies meet as simple shapes. Two measuring traps from the same work: `Performance.TIME_PHYSICS_PROCESS` is the largest physics step of the last second, updated once a second, so time a step from the `physics_frame` signal to `process_frame` instead (one tick a frame, as under `--fixed-fps 60`). That window holds the scene's `_physics_process` and the server's step, but not a `RigidBody3D`'s `_integrate_forces`, the cars' own physics script: Godot runs it earlier in the tick, at the physics server's query flush (`flush_queries` before `physics_process` in 4.7.2's `main/main.cpp`; a headless probe in the sound code review, 2026-11-14, found the same). Time from the frame when that script's cost matters; and `ArrayMesh.surface_get_arrays` reads the buffers back from the GPU on both renderers (free in the headless dummy one), so a per-event call costs only in a drawn run: cache it at load. The same day the reworked felled lamp built its collision from its mesh's arrays at the first fall of each lamp type and stalled the hit by 17 to 31 ms in a drawn run (`knock-over-lamps-20261113/runs/L03-lamp-types-after`); kept as mesh metadata where the furniture kit draws the mesh, the same work took 0.1 to 0.5 ms (`L15-lamp-types-slices34`). Before reading a mesh's arrays outside loading, check whether the code that built it can keep what you need.

## Wait for a helper process until it is ready or gone, not a fixed few seconds

On 2026-11-13 the Mac build workflow failed twice in a row (run 43383372838 and its re-run) in the static-world bake, with `tools/godot: Weston did not start:`. `tools/godot` gave its private Weston a fixed 5 s (50 × 0.1 s) to open its socket. The GitHub runner has no GPU, so Weston sets up GL on Mesa's software renderer. Its EGL setup took 4.7 s and then 2.3 s, and both logs end at `dmabuf support: modifiers`, where Weston creates its GL context, with no socket when the wait ran out. The last good build ran on the same runner image and packages, in another region; how long its Weston took is unknown, because the log is printed only on failure. The re-run's runner was slower at every step that can be compared (apt 46 s against 22 s, the ldconfig and needrestart tail 4.2 s against 0.9 s). Locally the same Weston and Mesa start on that software path in under 0.1 s. Starved of CPU (nice 19 on one core beside two busy loops), they stop at the same line for about 4 s and open the socket after 7.8 to 8.4 s, and main's `tools/godot` then fails exactly as CI did. What slowed the runner is not established; one guess is the first read of about 185 MB of Mesa and LLVM libraries that come preinstalled on the runner image. `tools/godot` now waits up to 120 s, stops at once when Weston exits, and prints a NOTE with Weston's CPU time and disk reads when a start takes over 1 s. On giving up it says how long it waited and whether Weston was still running. `tools/check_godot_weston_wait.sh`, part of `tools/test.sh`, checks the slow start and the early exit with stand-ins for Weston and Godot. When a script waits for a helper process, make the bound generous, end the wait when the helper exits, and print how long a slow start took, so the next failure tells a slow start from a hang. To try a slow start for real, slow Weston down rather than mixing renderers: a GPU client on a software-GL Weston makes Weston 14 abort (`Assertion 'gr->has_native_fence_sync' failed`), and the client then fails with a reset connection.

## Give both builds the same route before reading a web A/B's worst frames

The street-lamp work's first web comparison (2026-11-13) drove the same script down Bruton Street on the branch and on 86782d21. On 86782d21 the car stopped at the first lamp, which is solid there; on the branch it knocked the lamps over and drove on 55 m. The branch's drive had frames of 76 to 334 ms, the base's none over 27 ms, so the felling looked costly, and a fix was committed for a cause that turned out not to exist. A drive in the travel lane that hit no lamp then stalled at the same places, on both builds: the street's own first-sight stalls, which the base car never reached. Before you blame a change for worst frames on the web, give both builds the same path past the same scenery, or add a control drive that does nothing new, and compare the times along the path, not just the maxima.

## Check that a sound stops when its cause ends, not only that it plays

The owner heard the chest's footsteps go on after it stopped (2026-11-14). Since 7b070b90 (2026-11-03) the standing gait's duty has been half a stride (`WALK_DUTY` 0.5), which leaves no moment with both feet down, so a settling step begun standing still never ended; nobody saw it until every foot landing got a sound. Four code-review rounds and several browser checks had confirmed only that sounds play and stay bounded; an early web run even recorded 37 soft steps after a 2 s walk, taken for walking steps. The next review wrote down, for every sound, what ends it (getting out, the water, `R`, pause, a hidden tab, a car change) and found a second gap that way (the hidden tab, below). For every looping or repeating sound, give the contract a "stops" check beside the "plays" one (`_check_steps_stop` in `game/tests/headless_sound_contract.gd` does it for the steps), and review a sound change against that per-sound table.

## Pause directly when a web page is hidden

On the web the game paused on blur through `call_deferred`, but a hidden tab draws no frames, so the deferred pause waited until the page was shown again while the browser kept playing the loops (headed Chromium, 2026-11-14: driving with another tab in front for 9.2 s, the engine loops and the wind played throughout and the engine loops restarted twice; `integration/runs/R6-W01-hidden-before`). `main.gd`'s visibility callback now pauses at once when `document.hidden` is true. Web pause and resume work that waits for a frame does not run in a hidden tab; do it in the browser event's own callback, and check it in a headed browser with the tab actually hidden.

## A looping web sample restarts from where it first started

Godot's web sample playback (`register_stream_as_sample`) loops a take in JavaScript: when the source ends it starts it again at the offset it was first started from (`platform/web/js/libs/library_godot_audio.js`, the `ended` handler and `restart`), not at the take's start. A random loop start, a desktop idea, therefore made every web loop repeat only its take's tail: a 28 s wind take restarted every 0.78 s (2026-11-14). Loops now start at 0 (owner: "start all loops at the beginning"). Check a web build's loops by when the browser starts them, once a take length, not only that they play.

## Run the real asset set through the game before calling an integration done

The sound integration's tests ran on a complete synthetic set of takes, so every hook had something to play. The first evidence run on the owner's real takes (2026-11-14) showed what they lacked: the palm's knock and the ditch's wet step asked for sounds with no takes yet and were silent, so both now fall back to their general sound. Before an integration is called done, run the real assets through the game once and list every request that came back silent.

## Count a burst from the calls' own results when the log is bounded

`Sound.requests` keeps only the last 1,024 requests (`REQUEST_LOG_SIZE`). A sound test that counted a flood of about 1,200 requests from that log undercounted and cost an engine run (2026-11-14). When a log keeps only the last N entries, count a burst from each call's own result (`Sound.request` returns what came of it), or size the burst under N and check that the log did not wrap.

## State the number of candidates and the credits before a paid generation

The first ElevenLabs runs (2026-11-14) made 305 candidates for 27,088 credits; the dry run had priced them per tier, but the owner had not been told the count, and was upset to learn it afterward. Before any paid generation, give the owner the number of candidates (rows × takes × candidates per take) and the credits from `tools/generate-sfx`'s dry run, in the same message that asks to spend them.

## Make a build that fetches private assets fail when they are missing

`tools/fetch-sfx` fetches nothing when `TI_SFX_SOURCE` is unset, and the build goes on silent (the build scripts' documented behaviour for a checkout without the sounds). So `tools/deploy-web.sh` run without the variable would have put a silent build on the live site with every check green; on 2026-11-14 only the integrator reading the wrapper before the release caught it (`integrator-batch-20261114a`; a silent pack is about 2.5 MB smaller). When a release ships fetched content, make the release path fail without it, or require an explicit flag for a build without it, and gate on what was fetched (the fetch line's take count, the pack's size) rather than printing it. Check that rule by running the release path once with the source unset and seeing it stop.

## A daemon started under a lock holds the lock

On 2026-11-14 agent-browser daemons left behind by the sound release's web legs held engine locks after their steps ended: two from stage 1 held engine-B for about an hour and blocked another agent's suite until ROOT noticed, and three from stage 2 held engine-D until the integrator closed them (`integrator-batch-20261114a`, stage 2). The cause, shown by experiment under a scratch `flock` (`deploy-sfx-guard-20261114`): a daemon and its Chrome started inside a `flock` step inherit the lock's file descriptor and keep the lock after `flock` exits. `tools/browser` now closes inherited descriptors at start and every live session of its own when stopped (`tools/check_browser_cleanup.sh` checks both). Take locks with `flock -o`, so no child gets the descriptor, and after a step probe its lock with `flock -n LOCK true` rather than trusting the step's own release line.

## Time a real-time clock by the system clock, not a monotonic tick counter

The day clock (2026-11-14) must keep the real time across a MacBook's sleep. `Time.get_ticks_usec()` stops while the computer sleeps: Godot 4.7.2 reads `mach_absolute_time` on macOS and `CLOCK_MONOTONIC_RAW` on Linux. `DayClock` keeps an offset from `Time.get_unix_time_from_system()` instead, so it runs on through sleep and follows the system's corrections, while a pause and `--fixed-fps` don't touch it. Use the monotonic counter for durations inside a run and the system clock for "what time is it now". Make the clock source replaceable (`DayClock.system_clock`) so a test can check a pause, a sleep and a correction without waiting.

## Vector2 and Vector3 hold 32-bit floats

GDScript's `float` is 64-bit, but `Vector2` and `Vector3` store 32-bit components. Building the Sun's rotation through a Vector2 on 2026-11-14 made 180 − 190.32 miss `main.tscn`'s −10.32 by 7 ULPs, and the gameplay contract checks the Sun to the bit. When a transform must match exactly, derive its angles in 64-bit floats (`DaySun.rotation_for` takes an `Array[float]`) and convert to a vector only at the end.

## Test a paid or irreversible step's premise in the cheapest real way first

The Mac notarization work (2026-11-14) planned on the claim that notarizing with an Apple ID and an app-specific password needs no App Store Connect access. A one-minute local `xcrun notarytool history` with the owner's credential answered HTTP 403, which no documentation had settled. Before secrets go into CI, money is spent or a step is hard to undo, find the smallest real check of the claim it rests on and run it, and keep the plan open until it passes.

## At a walker's height a ground texture's own detail is gone by 10 m

The mulch shader (2026-11-16) darkens the gaps between chips, as a share of the tile's height, and uses the gaps' mean once the texture is read averaged. At f_090's matched pose, 1.4 m up and 10 to 15 m out, a pixel covers about 6 mm across the view but 40 to 90 mm along it, and a texture filtered 4x anisotropically reads at the larger of its narrow footprint and a quarter of its wide one: 10 to 25 mm, past eight texels of a 1.2 mm tile. So the gaps, a few texels wide, average away in the sampler itself, and a three-way sweep of the gaps' depth left the darkest tenth there unchanged; up close (2 m) the gap grade darkened and warmed it as intended. A photo at that distance stays darker and more mottled because real chips cast shadows and lie in clumps. Darkness or speckle meant to read at 10 m must sit in structure several centimetres across (clumps, patches), not in the tile's fine detail; check what scale the sampler keeps at the pose before tuning a fine-detail parameter, and check that one sweep step moves the measure there. This is the texture side of "Vary detail at the scale the gameplay camera resolves".

## Build a SceneTree test's fixtures after the root joins the tree

A SceneTree script's `_initialize()` runs before its root is inside the tree, so nodes a test adds there report `Condition "!is_inside_tree()" is true` on every global transform, which `tools/test.sh` fails, while the test's own checks still pass on the identity transforms it gets back. The coverage contract met this in October (see "Tag actual roof-function batches inside mixed wall meshes") and the ground dressing contract's chips-capture fixture again on 2026-11-17 (`procedural-mulch-20261116/runs/R08-round2`). Call a coroutine from `_initialize()` and `await process_frame` before building nodes. Keep the suite's error tokens out of a test's own lines too: the new shader compile check's first PASS line said a failing shader "prints SHADER ERROR", and the suite's pattern failed the passing run (`R08b-round2`).

## Place traced site details against the drawn band, not the aerial's edge

On 2026-11-17 the owner found two "bollards" on the Cityside Park promenade: every car driven into them either stopped dead or was thrown up. They were salvaged-log seat set pieces, placed at nooks traced on the Esri aerial. In the aerial's registration the real promenade's seaward edge lies about 2–3.5 m landward of the band the game draws from the OSM Perimeter Path (offset 1.4 m, 7.5 m wide). So nooks traced at the real edge landed inside the drawn band, and both seats stood wholly on its paving. The set-piece check only kept props off the exclusion mask, which a park promenade is not part of. When a detail is traced from imagery beside a band drawn from OSM, measure its offset from the drawn band in the band's own frame before placing it. `tools/check_street_detail_clearance.mjs` now fails any solid street prop a car cannot knock over whose foot stands on the paving of an OSM footway band a zone draws.

## A loading-screen shader pass proves only what its camera drew

Drawing each group of the world once from the spawn camera (`main.gd` `COMPILE_GROUPS`) left 163 to 169 programs to compile in play (every spike of the drive trace's island drive, WebKit and Chrome alike; `web-drive-trace-20261117`): shaders first drawn behind that camera, beyond their visibility range from it, made per window bay (Mersea's glazing), kept by a node to itself (the street-name `Label3D`'s), or drawn only in play. A line that says a group was drawn is not proof that play needs no more: count the programs compiled after loading. Two Shader resources with the same code are two shaders to the renderer (the per-building `Shader.new()` copies were 41 of 133); share one (`ShaderWarmUp.shared_shader`). Since `web/shader-warmup-20261117` the loading screen also draws every other shader once, the way play draws it (`game/scripts/world/shader_warm_up.gd`); `game/tests/headless_shader_warm_up_contract.gd` and `tools/web_shader_proof.sh` check it.

## Show a node for a frame from a process step, not after a frame's drawing

A coroutine resumed by `RenderingServer.frame_post_draw` runs after that frame was drawn; if it shows a node and then awaits `process_frame` before hiding it, the next frame's process step hides it again before that frame draws, so nothing ever draws it. The shader warm-up's probe pass did exactly that (`main.gd` calls it straight after `_prepare_initial_graphics`, whose last await is `frame_post_draw`): of its two stops only the second was drawn, and the first stop's shader (Mersea's glazing: 5 programs) still compiled in play in both browsers (`shader-warmup-20261117`, the first browser proof). Headless runs cannot show it, as nothing is drawn. Before showing something that must be drawn once, await a `process_frame` first, so the show happens in a process step that a draw follows. The same phase shift miscounts frames: in `building_1_hall_reflections_check.gd` (2026-11-21) a new step that ended on `frame_post_draw` handed over to steps that move the camera and then count `process_frame`s, which then counted one frame late, and a 31-frame fade-out landed exactly on its limit. End a step that watches drawn frames with an `await process_frame`.

## A pause freezes an idle animation part-way through

The web's start prompt pauses the tree as loading ends, so the chest avatar shows whatever its idle breath was doing in that frame. The shader warm-up's extra loading frames moved the pause from the lid-shut to the lid-lifted part of its 1.1 s breath, and every after-run's prompt showed gold under the lid (review of `web/shader-warmup-20261117`, 2026-11-17; a native per-tick log showed the springs at rest, only the breath moving). A change to loading's length changes such a pose: hold animated characters at rest until play starts (`chest_avatar.gd` does), and compare the prompt's pixels before and after a loading change.

## Serve a web build to a phone over HTTPS

Godot's web engine refuses to start on a page that is not a secure context: over plain HTTP at the dev machine's address (`http://<dev-box>:<port>/`) it stopped at "Secure Context - Check web server configuration (use HTTPS)" (`platform/web/js/engine/features.js`; `web-drive-trace-20261117`, run C01). `localhost` counts as secure, so a test there does not show it. A build for a phone needs an HTTPS address.

## Read back what a phone profile really gives before measuring with it

Playwright's WebKit on Linux (WebKitGTK) reports `navigator.maxTouchPoints` 0 even with touch emulated, so the game took the phone profile for a mouse ("Click to play", no touch controls) and the first run's tap did nothing (`web-drive-trace-20261117`, R01). The device scale did hold: at 874 x 402 CSS px and 3x the canvas, its WebGL drawing buffer and Godot's window were all 2622 x 1206, Godot's 3D drawn at 0.67 of that. Before a phone-like run counts, read back the touch points, `devicePixelRatio`, the canvas and drawing-buffer sizes and the game's own window and 3D scale, and label any stand-in that fixes one (the rig defines `maxTouchPoints` 5 for WebKit's phone profiles, in an init script that says so).

## Let a resource go in a function of its own before checking that it left Godot's cache

The pack release contract's control (`game/tests/headless_pack_release_contract.gd`, 2026-11-18, `web-memory-20261118/pack` run G2) loaded a texture in the test's run function, set its variable to null and still found the texture in Godot's cache (`ResourceLoader.has_cached`): the load's result also sat in a GDScript temporary of that function, which kept a reference until the function returned. Load and let go inside a helper function, and check the cache after it returns; a check that something stays cached only because it is held needs that control, or it passes without the hold.

## Count the distinct meshes before promising a batch count

Regrouping street detail into larger cells (`web/street-detail-regroup-20261118`) could not go below one MultiMesh per mesh, detail level and cell: 630 kinds of mesh (153 low-plant and tree LOD0s, 139 furniture pieces, 98 car and yard keys) left 4,065 MultiMeshes at 256 m cells out of 8,488, where "per cell" had suggested a few hundred. A census of the drawing nodes with each instance's position (one rendered run) and an offline re-binning answered it for every cell size before any build. And a MultiMesh's visibility range is measured from its box's centre, so a larger cell moves every level hand-over unless each instance tests its own range in its shader (`vegetation_band.gdshaderinc`). Before planning a regroup, count distinct meshes per level and cell, and list which ranges are hand-overs.

On Godot 4.7.2's Compatibility renderer, a MultiMesh with custom data and no colours still multiplies a shader's `COLOR` by its instance colour slot, which then holds zero or the custom data's own floats (`drivers/gles3/shaders/scene.glsl`, `_multimesh_set_buffer`; read in the source before the first run, so the vegetation batches got white colours from the start). A mesh with no vertex colour reads as white on both renderers, so for such a mesh `COLOR` in `vertex()` is the instance colour, a free channel. `headless_street_detail_batches_contract.gd` fails a vegetation batch whose colours are not white.

## Flood a fence's region before building it

The Job Corps perimeter (2026-11-18) was an OSM fence row already placed as data, so everything nearby had been placed against it; only the clearance check's shut-in flood knows what turning it solid shuts in. The first regeneration found a 0.76 m2 pocket between the hangar pad's plastic berms and the fence (a 0.5 to 1.1 m gap) and, because one 2.1 km row floods its whole bounding box, single-cell grid noise between parked cars and yard props on other streets. The second, after splitting the rule by side and moving the berms 0.8 m, dropped a berm piece that the move pushed into another and still failed the pad's own yard flood at exactly its 10-cell threshold, on single cells between trees and the fence. Setting `prop` on the data row in a copy of `street_detail.json` and running `shutInPockets` over `pocketRegions` (the check's own functions) shows the same failures in seconds, with no regeneration. Before building a placed data fence, flood it that way, list the solids within 1.3 m of its line, and try each neighbour fix the same way, yards and trees included, before spending a regeneration. Also keep the shape of a zone whose rules build only part of an OSM fence off that fence's line: a pilot zone that reaches the line builds whatever the rules leave as OSM's default breakable fence (`reachesPilot` in `tools/lib/street-fence-generation.mjs`).

## Close the bottom of every recessed opening

The owner saw a strip of grass at the foot of the Job Corps doors (2026-11-19, build 2332). Since the mid-rise family was added (2026-10-17) its doors stood 0.3 m back between their reveals, on landings that stopped at the wall's line, with no sill for doors or garages, so the land under the building showed between the step and the door: 217 doors and 26 garages on 58 buildings. Its windows had sills and its porches a floor. The paving now runs from the landing to the door and a garage's recess is paved at its sill, the two edges sharing their vertices, and `headless_midrise_wall_detail_contract.gd` fails a door or garage whose recess shows the land. When a producer recesses an opening that reaches the ground, close its bottom, and put a view straight down into one recess in the first render.

## Set an interior's floor from all the ground drawn under it

The owner saw the plaza's dry grass inside Building 1's hall, along the bar room's front wall (2026-11-20, build 2362). The floor was set 2.5 cm over the highest ground a scan of hand-picked regions found, and those regions missed the south bays' front strip, where the land stood 8 cm and the plaza draped over it 12.5 cm above the floor. The same floor had hairline cracks where rings, bays and walls met on arcs cut at different angles (a 0.035 rad chord sags 4 to 8 mm at 30 to 50 m). `game/tests/headless_interior_ground_contract.gd` now samples every interior with catalog passages over its whole plan and along every wall's foot, against every ground record of the chunks under it: run it before the first render, cut floors that meet at the same angles, and run a floor on under a curved wall.

## Judge a building's site with street detail on, and scan its ground layers before rendering

The owner found a tree trunk standing in 1232 Northpoint's parking (2026-11-20, build 2362) that every pilot capture had missed: `building_shots.gd` takes focused views with street detail off unless told otherwise, and the pilot never turned it on. The same parking also flickered twice over. Its stall lines lay at exactly the asphalt's height, and the street ground's raised grass verge covered the outer half of the stalls, its back slope crossing the asphalt plane along the whole pad. A plan scan of every surface drawn there (the chunk records, plus the building's own strips rebuilt from the same land) named both before any render. The street generators see neither a building's drawn paving nor its runtime ground, so plants and verges ignore it until it is written out for them (`tools/export_building_paving.gd`, as the door landings are). Take a building's site views once with `--street-detail on`. Before adding ground to a building, scan the drawn layers there for surfaces within a few millimetres of each other.

## Match a touch control's hit area to what it draws

Since 2026-10-22 the touch MOVE stick took any finger in its 220 px square while it draws a disc of radius 94 px, so about a fifth of the square, its corners, looked like open screen but moved the player. Under the right-side look nobody saw it; once every drag off a control looks (owner, 2026-11-20), those corners would have swallowed look drags. Probing a grid through the touch controls' own `_input` (one finger down, a short drag, what it did read back, lifted, all in one idle step) and tinting a captured frame by the result showed it at once (`touch-look-anywhere-20261120`: the look covered 47 % of an iPhone's screen before and 94 % after, the stick now a disc 16 px past its ring). When a touch layout or its input rules change, map where a finger lands by probing the controls rather than by drawing their rects, and check each control's mapped area against its drawn shape.

## Give a glossy interior a reflection source of its own

Building 1's hall (2026-11-19) turned "milky", lilac-white, when its terrazzo was made glossy for an SSR trial, and SSR took the blame. Switching one contribution at a time at one pose (2026-11-20) showed the cause: with no reflection probe, Godot's Forward+ reflects the sky's radiance in every surface, indoors too, and SSR replaces that only where its rays find something on screen. The sky's reflection alone made the veil; SSR's hits alone did not; glow, fog and tonemapping played no part. Raising specular from 0.08 to 0.5 had lifted the grazing reflectance from 5% to 100% (Godot: f90 = 50 f0, capped at 1). Before judging a glossy interior or blaming SSR, give the room its own reflection source (a probe that sees and lights only the interior layer), check the probe's box reaches more than its blend distance past every receiver (the floor got 1% of a probe whose box bottom sat 0.1 m under it), and treat specular as the grazing-reflectance control.

## A walked slope's edges read up to 5 degrees steeper than the slope

The owner could not walk into Building 1's hall on a phone without jumping the doorstep (2026-11-21, build 2396). The sill's front was a 45-degree bevel, walked as seen, under the stock controller's 48-degree floor limit. Riding up it, the capsule (radius 0.35 m) also met the flat sill's outer edge: Godot Physics tests each triangle of a concave shape on its own, and within the 1 mm safe margin the edge just ahead reads as a contact tilted up to about 5 degrees past the face the capsule stands on (here 48.6 to 50.1 degrees, past 48 plus Godot's 0.57-degree threshold), so `floor_block_on_wall` cancelled every step and the player stood still pressing forward. Whether a walk stopped depended on where its ticks put the capsule beside the edge: about one walking approach in six did, straight at full stick from 5 m out among them, while runs carried over it and the fit test's one keyboard route happened to pass. A slope's internal edges do the same, coplanar or not. Keep every surface the player walks under about 40 degrees (a steeper look can stay visual over a gentler hidden slope, as the bevel now is), and walk a doorway or step across speeds, stick magnitudes, approach angles and physics step sizes (`building_fit.gd` `_check_passage_ways`: its 30 and 20 Hz ways vary the step and so where each tick lands; the game itself always steps at 60 Hz), not along one route.

## A review round adds objects; removing is a valid fix

In the [review-format test](discovery/MODEL_SHOOTOUT.md#review-format-test-opus-only) (housing block, 2026-11-19 to 20), a free-form prose review's fix took the model from 336 mesh nodes to 781, and the owner judged the result "more like noise and not signal". After a second review round of the same building the owner found it worse: "It looks more cluttered" (bins, AC units, small windows crowding the doors). The four-question review asked for as many additions (3) but more other fixes (5 against 3), and its fixes grew the model far less (421 and 409 nodes). The likely cause, inferred: a free-form review invites the fixer to elaborate beyond what was asked. Default to one review round; treat removing or simplifying as being as valid a fix as adding; read a review that mainly lists additions as a warning sign; use the four-question format. The evidence is one test building with one run per format, and the cause is inferred. In [process shootout 2](discovery/PROCESS_SHOOTOUT_2.md) (2026-11-21 to 22; two buildings, one run per review format), the four-question, form-first and measured-target reviews each asked for at most one addition and their fixes kept the mesh-node count within about a tenth of the start, but the fixes still added what was asked: the four-question and measured-target fixes added rows of roof vents to the housing row, and the form-first and measured-target fixes a brown band under the warehouse's fascia; the owner saw no difference between the formats. The prevention is still a hypothesis, not yet measured to improve results.

## A further review round on a decent first build buys little

In the same test all four reviewed versions "make very modest gains", and the owner: "I don't think the iteration … beyond the starting building is really worth it here". Show the owner the first coherent result early, and spend further rounds only on defects the owner, a mechanical check or a held independent review names. The evidence was one test building with one run per format. It has now been measured blind on two more buildings in [process shootout 2](discovery/PROCESS_SHOOTOUT_2.md) (2026-11-21 to 22): after a build from photos, footprint and description, one review-and-fix round in three formats, and a second round on one building, the owner saw no difference in four of seven pairs, split one each way between the unreviewed and the reviewed build (pairs 3 and 9), and preferred one format once (pair 10) with equal judge scores; the blind judge's checklist scores moved by at most one point. What remained wrong was jank (floating or clipping parts, artefacts under the eaves), which no review addressed. The observation now has a first blind measurement; the prevention (further rounds only for named defects) is the working rule in [AGENTS](AGENTS.md#describe-build-check-show), and its effect is still a hypothesis.

## Settle a look in play, and freeze it once the owner likes it

Building 1's hall floor reflection strength was chosen at 70 % from comparison sheets, then judged "not reflective enough" in the released build and set back to full. The owner also preferred the worn floor "as is" over the version refined from a reviewer's tone-down list. Why the sheets misled is not established (motion, view angle and display all differ in play). For look tuning, the owner's in-game judgement outranks sheets and reviewer preference; once the owner likes a look, freeze it. The evidence is one building (Building 1) in one work session. The prevention is a hypothesis, not yet measured to improve results.

## Give a correction as a measured target, not a direction

On Building 1's passes, "tone down only" made the wall texture invisible, and the correction after it made the board lines read as siding in shade; the piers' fluting was removed at distance, then restored; the door frames were darkened, then returned to brass. A direction has no end point, so each pass overshoots and the next reverses it. Give a correction as a target measured against the reference (a ratio, a size, a colour), not as "more" or "less". The evidence is one building (Building 1) in one work session, and the cause is inferred. The prevention is a hypothesis, not yet measured to improve results. This pulls against the earlier owner correction in [Whole-building quality and bounded visual iteration](#whole-building-quality-and-bounded-visual-iteration) to give broad artistic direction rather than a per-defect recipe. That correction is about what to fix; this lesson is about how far to go. Where they conflict, the owner decides.

## Run the heavy checks once, on the final candidate

Building 1 went through seven geometry rounds and four material rounds, each ending with the full suite, a web build and the shader proof, although most rounds were sent back. While iterating, run focused checks: the building's fit test, the contracts the change touches and the matched shots. Run the full suite, the builds and the shader proof once, on the final candidate. The gate before a game change goes to `main` is unchanged. The evidence is one building (Building 1) in one work session. The prevention is a hypothesis, not yet measured to improve results.

## Work on one building on one branch at a time

Building 1's material study was reviewed three times laid over outdated geometry, so a floating roof edge reached the owner, and four branches touching the same interior file needed hand merges. Keep one building on one branch at a time; an overlay of one branch's work on another's is for a first look only, never for review. The evidence is one building (Building 1) in one work session. The prevention is a hypothesis, not yet measured to improve results.

## Check a building's shell and doorways mechanically, not by eye

On Building 1 the owner, not the reviews, found the rear see-through notch (missed twice by eye; a ray check then found three holes, one of them in the released game), the doorstep that stopped about one walking approach in six, and the camera snap at the door. The evidence is one building (Building 1) in one work session. Stuck doorways are enforced by a test on `main`: the passage walk (`building_fit.gd` `_check_passage_ways`, 96 ways through each catalog passage's door) fails one, so list a new interior's doorways as catalog passages. Shell-visibility rays (`game/tests/headless_interior_ground_contract.gd`) and a steady-camera bound on the passage walk are on `main` too; that they catch future faults is a hypothesis, not yet measured.

## Give a describer or modeller the footprint; don't let it guess depth from photos

In the architect-description test (2026-11-21; six buildings, each described from its photos and scored against a professional description's form facts), both describers got storeys, roof types and bay systems right but were weakest on plan depth and length-to-depth ratio, and one describer split a single building into two. In round 2, with corrected answer keys, the plan-proportion errors without the footprint reached −45 % in depth and +75 % in length-to-depth ratio, and were 0 % (judge 2: 0–2 %) with it, in four cases scored by two judges (judge 1's figures; judge 2 measured up to −59 % and +103 %). Give a describer or modeller the footprint dimensions from the map data up front (every building's footprint is in the frozen OSM data), so depth and ratio are not guessed from photos, and have a description state which views show which side. Details in [the architect-description shootout](discovery/ARCHITECT_DESCRIPTION_SHOOTOUT.md). There is now a first measurement on modelling: in [process shootout 2](discovery/PROCESS_SHOOTOUT_2.md) (2026-11-21 to 22; two buildings, two runs per arm), builds given the photos, the footprint and a description written from the photos with the footprint supplied were preferred blind by the owner on both buildings over builds from the photos and footprint alone. On the housing row a blind checklist judge scored them 24 and 23 of 24 against 19.5 and 20.5, and only they avoided the repeated form errors; on the warehouse the checklist barely separated them, though the judge counted no form errors in the described builds against two in each other. Two buildings and one description each: a first measurement. Describing first is the working rule in [AGENTS](AGENTS.md#describe-build-check-show).

## Give a reviewer few images, not twenty

In [process shootout 2](discovery/PROCESS_SHOOTOUT_2.md) (2026-11-21 to 22), reviewers given about 20 images (ten reference photos and nine or ten renders) did not finish in 5 of 5 attempts: each spent its allowance re-reading images and measuring (57 to 106 tool calls), wrote no review and stopped at the 20-minute or spend cap, costing $25.19, 57 % of the test's spend. A time line in the prompt and a lower spend cap did not make the last one finish. Given eight images (four photos chosen to cover the front, one end, the other long side and a close-up, and four matching renders), the same review formats finished 7 of 7 times for $0.47 to $0.82 each in under five minutes. The blind judge in the same test, given about twenty images per model, was run as parallel copies scoring two models each and finished. Give a reviewer or judge a few well-chosen images that cover the sides in question, split a large set across several sessions, and set a hard time and spend cap so that a stall costs little. The eight-image runs also had the time line, so image count and the time line changed together; this is a first measurement on two buildings. AGENTS applies it at [dispatch](AGENTS.md#bounded-subagent-execution).

## Look at the plan before the model

Building 1's hall front stands about 4.4 m forward of the map's main-body wall (Building 1 aerial-fix rounds, 2026-11-22, on a branch not yet on `main`). The map lists a 4.4 m strip along the front, untagged, as a second outer member of the building, and the photos show it is the entrance canopy; the generated outline merged it into the building's plan, so the hall's front wall was built on the canopy's front edge and the corner blocks' angled faces came from that member's notched end. No 3D render or review showed it across many rounds; a 2025 aerial photo and a top-down drawing from the map data showed it at once, after three sheet rounds had gone into corner shapes that followed from it. The cause is known. Prevention: the [plan-view step](AGENTS.md#describe-build-check-show), a to-scale top-down plan with every map member labelled and the generator's outline over it, shown to the owner with the photos before anything is built, and no member that the photos show is not a wall built as one. The hall's front wall itself is not yet corrected; that is planned as its own round.

## A reflection probe's capture redraws the shared sky with the lights it sees

In build 2460 the whole island in view went darker and cooler for about 31 rendered frames each time Building 1's hall probes captured: shaded walls dropped 16 of 255 levels and turned bluish, sunlit ones 3.5 (1.1 s in the owner's 2026-11-21 recording at about 29 fps; `fix-b1-lighting-shift-20261121`). The probes see only the hall's render layer 6, and the Sun's `layers` are 1. Godot 4.7.2 leaves a directional light out of any render whose visible layers miss the light's `layers` (`renderer_scene_cull.cpp`). Every render whose environment takes ambient light or reflections from the sky, a probe face included, runs the one shared sky's setup and radiance update (`render_forward_clustered.cpp`, `SkyRD::setup_sky`). So each face redrew the island's radiance map without the sun, and the Sky's incremental mode carried that into the frames the player sees. In one run of still-camera variants, the flicker went (0.00 levels) with the probes off, made `interior`, the sky in quality mode, or the Sun's `layers` also on layer 6. It stayed (6.51) with probes that reflect on no surface at all, so it comes from the capture renders themselves. A probe captures only once it is in a camera's view, so a test camera facing away saw nothing. Before adding a probe, check that its cull mask includes a layer the sun is on, or put the sun on the probe's layers. `interior` avoids the sky but captures without ambient light. Then check with a still camera, facing the probe, that an outdoor region does not change while it captures: an Environment property check cannot see this.

## A cheaper modeller matches Opus on form but not on broken geometry

In [process shootout 4](discovery/PROCESS_SHOOTOUT_4.md) (2026-11-22 to 25; a housing row and a warehouse, two runs per modeller), two cheaper modellers (named in the shootout document) built from the same architect description, photos and plan as Opus 5.5, then had one detector-driven fix round. A blind judge's form checklist scored every model 22.5 to 24 of 24 on the housing row and 19 to 20 of 20 on the warehouse, and ranked one cheaper modeller top on the warehouse (20 of 20, four times). Yet the owner, voting blind on the final models, preferred Opus in 7 of its 8 pairs and never picked against it: 3–0 with one no-difference against the cheaper modeller the owner preferred, 4–0 against the other, and 3–1 between the two cheaper ones. Nine of the eleven decided picks cite jank, mostly floating or see-through roofs, clipping and unconnected eaves; three cite invented pads or paths and two swapped doors, which the checklist did not deduct. Where the checklist separated the sides at all, the owner agreed with it four times and disagreed four times; the side with fewer [detector](discovery/PROCESS_SHOOTOUT_3.md) findings was the owner's pick in 9 of 11. The likely cause, inferred: with a description, form is close to saturated, and what the owner sees is broken geometry, which a form checklist does not measure. The saving is smaller than the model prices suggest, because the Opus defect review costs about the same whoever built: Opus's process cost $2.74 per building, the preferred cheaper modeller's $1.24 (79 % of it that review) and the other's $2.31. Two buildings, two runs, one owner and one judge: a direction, not sizes. Prevention: judge or detect broken geometry separately from form, never infer quality from a form score; keep Opus as the modeller for anything seen up close, and use the preferred cheaper modeller only for a first pass of a low-detail background building that is rebuilt, not patched, when it needs to be better and never shapes a harness, shared-code, ground or street decision ([AGENTS](AGENTS.md#bounded-subagent-execution)). A first pass earns no acceptance or recognition credit; only an Opus 5.5 rebuild can be accepted under [What done means for a building](AGENTS.md#what-done-means-for-a-building). Keep owner votes short (twelve pairs of six views was too long) and show only views a dated photo matches; the owner could not judge the warehouse from above.

## Tell a model run in a copy of this repository that it is the executor

In [process shootout 4](discovery/PROCESS_SHOOTOUT_4.md), one of the cheaper modellers, sandboxed with a snapshot of this repository, read the [orchestration rule](AGENTS.md#mandatory-orchestration-boundary) and refused to build: "the project requires a named subagent to author and validate the model, but no delegation tool is available in this session." One line at the head of its prompt ("You are the executing modeller in an isolated study; do the work yourself.") let the next attempt build; the cost was one wasted attempt. The cause is known from its reply. When a session from any model runs inside a copy of the repository, state in its prompt that it is the executing agent for that task.

## Fit-test every scored unit a changed model builds

In the Building 1 aerial fixes (2026-11-22 to 25), round 1 lowered the roof cab's deck by 1.4 m and every later round ran the fit test for the main building only. The cab is its own scored unit, so release batch 20261125a's island test found the failure, after a 33-minute suite run that the cab's own 1.5-minute fit test would have caught. The same review found that the visible-roof check samples an 8 × 8 grid, so the drawn-only cab stair and door hood passed only because no sample point landed on them. The cause is known. Run the fit test for each scored source key a changed model builds, and check every raised part left drawn only against the test's support rule (a visible top 1 m or more above the ground needs solid collision within 1 m under it) from its drawn values; the rule is in [What done means for a building](AGENTS.md#what-done-means-for-a-building).

## Cheaper vision models misread the building; a description guide does not fix it

In the describer benchmark of 2026-11-25 (rounds 3 and 3b of the [architect-description shootout](discovery/ARCHITECT_DESCRIPTION_SHOOTOUT.md#round-3-2026-11-25), where the models are named; three buildings, one run each, blind judges), the current describer at medium or high effort and the strongest alternatives got 85–93 % of the visible facts right. Four cheaper vision models scored 42–58 %, and another vendor's models that our plan offers, its flagship line among them, 35–67 %; more reasoning effort did not close either gap. To find out whether the cheaper models fail at seeing or at the format, a generic template, vocabulary and method guide was written from the current describer's descriptions of two buildings outside the eval set, by an author who never saw eval material; two independent auditors holding the answer keys cleared it of leaks. With the guide, both cheaper models tested scored lower (50 → 43 % and 42 → 37 %): misread facts rose and coverage stayed flat. The inferred cause: the gap is in reading the building from the photos, not in knowing what an architectural description looks like; three buildings and one run each make this a direction, not a size. Prevention: don't try to close a describer gap with a template, vocabulary or method guide; before routing a new describer, run it on the private architect-description eval set beside the current one; and when a guide or example must stay clear of eval content, have it written by an author blind to the eval and audited independently by someone holding the answer keys.

## A stall watchdog must count received data, not only printed events

In the 2026-11-26 modeller trial in the [model shootout notes](discovery/MODEL_SHOOTOUT.md#gemini-4-carbon-as-modeller-2026-11-26), the harness stopped an agent CLI session that printed no event for 600 s. That CLI prints an event only when a step completes, so while one long model request was still streaming it printed nothing, although data was still arriving on its connection (measured at the time). The watchdog killed the first build attempt for both buildings at 600 s, and the retries were stopped by hand once the cause was found: about 16 minutes and both first attempts lost. The cause is known: the watchdog measured the wrong signal. The fixed watchdog treats a session as alive while it prints a new line or receives at least 2 KB more on its sockets; the counted sessions then ran up to about 20 minutes with no stall. Whether an earlier model's no-output restarts in another harness (same notes) had the same cause was not checked. Prevention: before trusting a no-output limit on a new agent route, run one long request and watch both what the process prints and what it receives while the request streams; count received data as progress, and record which signal stopped each session.

## Check cleanup candidates by opening their images, not by their names

In the dev box cleanup of 2026-11-26 (regenerable build outputs, caches, old captures and duplicate sandbox copies; about 36 GB freed), an inventory that sorted folders by their names and paths listed capture folders as old captures, and missed that some of them also held reference imagery or the owner's video frames. Opening the images showed it, and those folders were kept. The cause is known: a folder's name says what it was made for, not everything later saved into it. Before deleting a capture or output folder, list its image and video files and open a sample from each subfolder; keep any folder that holds reference photos, owner photos or video frames, and leave the private reference and eval sets out of every cleanup.

## Check cloud opacity in the Mobile sky pass

On the iPhone 17 Pro the daylight clouds had yellow and black undersides. A sky-only capture with Forward Mobile on an M1 Pro reproduced them. Godot 4.7.2 stores its Mobile half-resolution sky in RGB10_A2. It halves RGB when writing, then doubles all four channels when sampling, so the two-bit alpha can exceed one. Keep continuous opacity in an RGB channel and compare the same cloud view on Mobile and Forward+ when changing this pass.
