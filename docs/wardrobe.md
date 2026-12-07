# Wardrobe - character looks

Single source of truth for portrait variants (outfit + pose). A look is one outfit worn in one pose, with 4 emotions (neutral, pleased, worried, angry):
`assets/characters/variants/<char>/<outfit>/<pose>/<emotion>.webp`.

Rules for every image of a look:
- Copy the outfit and pose text below word for word into the prompt. Do not add, drop or restyle garments.
- Identity comes from the base neutral portrait (`assets/characters/<char>_neutral.webp`): same face, age, hair, eyes, skin, build, jewellery, accent colour.
- The look's neutral is the look master. Pleased, worried and angry are edits of the master: identical clothes, accessories, pose, hands, framing, light and background. Only the face changes (brows, eyes, mouth, a slight head tilt).
- Props of the base outfit (lanyard, backpack, mug, tablet, folder, headphones, glasses on the head) appear only when the look lists them.
- Waist-up, vertical 2:3, 1024x1536, plain light warm-grey background, whole head and both hands inside the frame.

## marta
- `evening/wine` - Outfit: black silk blouse with a soft collar, top button open, long sleeves down; black slim trousers; the thin silver watch on her left wrist; small silver earrings; hair down; no glasses. Pose: holds a red-wine glass by the stem at waist height in her right hand, left hand tucks hair behind her ear.
- `weekend/tote` - Outfit: charcoal-grey hoodie, hood down, under her olive field jacket (four flap pockets, unzipped); dark-blue jeans; beige canvas tote on her left shoulder; the thin silver watch; no glasses. Pose: half-turned to the right, glancing back over her shoulder, right hand on the tote strap, left thumb hooked in the jacket pocket.

## dana
- `evening/hands_on_hips` - Outfit: fitted black knee-length dress with a square neckline; cropped burgundy leather biker jacket, zip open; thin gold hoops. Pose: both hands on her hips, weight on one leg, chin slightly up.
- `weekend/stretch` - Outfit: burgundy running windbreaker zipped to mid-chest, hood down; black leggings; black running watch on her left wrist; hair in the usual braided ponytail. Pose: pulls her right arm across her chest with her left hand, stretching after a run.

## ollie
- `evening/explaining` - Outfit: charcoal button-down shirt, top button open, sleeves rolled to the elbow; dark jeans; no headphones, no hoodie. Pose: right hand drawing a shape in the air at chest height, left hand in his jeans pocket.
- `weekend/cap` - Outfit: faded teal crew-neck tee; open brown-and-grey flannel shirt, sleeves rolled; black cap worn backwards; over-ear headphones around his neck. Pose: right hand adjusting the back of the cap, left thumb in the front pocket.

## teo
- `evening/pitching` - Outfit: the sky-blue linen shirt open at the collar under a charcoal unstructured blazer; dark trousers; steel watch and blue braided bracelet on his left wrist. Pose: both forearms raised, palms open and up at chest height, as if pitching an idea.
- `weekend/rubbing_neck` - Outfit: white crew-neck tee under a mid-blue denim jacket, sleeves pushed to the forearms; same steel watch and blue braided bracelet. Pose: right hand rubbing the back of his neck, left hand holding his phone at hip height.

## sam
- `default/asleep` - Outfit: the base office outfit (mustard sweater, game-pad lanyard). Pose: head resting on his folded arms on the edge of a desk at the bottom of the frame, eyes closed. Emotions are sleeping faces: neutral calm, pleased slight smile, worried small frown, angry scrunched.
- `evening/shy` - Outfit: mustard knit polo with short sleeves, dark jeans; no lanyard, no backpack. Pose: both hands in his front pockets, shoulders slightly raised.
- `weekend/gaming` - Outfit: mustard hoodie, hood down; no lanyard, no backpack. Pose: holds a game controller in both hands at waist height, thumbs on the sticks.

## viktor
- `evening/leaning_in` - Outfit: navy blazer over a white open-collar shirt, no tie; steel watch. Pose: both fists on the edge of a dark table at the bottom of the frame, leaning forward.
- `weekend/on_phone` - Outfit: navy zip fleece, navy running cap; steel watch. Pose: phone to his right ear, left palm raised toward the viewer - "wait".

## rina
- `evening/arms_open` - Outfit: black knee-length dress under an oatmeal cardigan with ink stains on the cuffs. Pose: arms open in welcome at waist height.
- `weekend/sketching` - Outfit: paint-spotted denim overalls over a white tee; curls tied up. Pose: holds an open sketchbook in her left hand and draws in it with a pencil in her right.

## lev
- `evening/cup` - Outfit: brown corduroy jacket over a dark-green knit, dark-green wool scarf loosely knotted. Pose: standing, both hands around a tea cup at chest height.
- `weekend/chess` - Outfit: grey tweed flat cap, old oatmeal cable-knit sweater with elbow patches. Pose: holds a wooden chess knight between finger and thumb at eye height, studying it.

## helen
- `default/video_call` - Outfit: the base office outfit (black blazer, ivory blouse). Pose: head and shoulders framed like a webcam shot from slightly below, a notebook edge in view.
- `default/pen_tap` - Outfit: the base office outfit. Pose: standing, notebook held open in her left hand, tapping it with a fountain pen in her right.
