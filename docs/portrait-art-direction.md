# Ironfang portrait art direction

Generated with the built-in image generation tool on 2026-11-08. References are the existing Orc and Goblin concept images. Sources: `assets/source-images/portraits/`; 512 px JPEG runtime derivatives: `assets/runtime/portraits/`.

Use olive skin, dark iron, brass edging, burnt-orange cloth, warm forge light and charcoal backgrounds throughout the illustrated UI. Match the models' faces, equipment and silhouettes. Expressions supply humor without turning the world into an unrelated cartoon style. No baked-in text or UI borders.

Selection/production icons are 192 px renders of the current 3D models. Capture them
with `ironfang --capture-icons --mute` from a scratch directory, then run
`python3 scripts/prepare-presentation-assets.py --rendered-icons <capture-directory>`.
Ordinary regeneration preserves the approved renders. Rukhar and Grizzle's illustrated
portraits are character-specific; do not use them for unrelated speakers.

## Final generation prompts

### rukhar

Use case: stylized-concept. Asset type: square dialogue portrait for Ironfang, a comedic fantasy RTS. Use the input as a character design reference: olive-green orc with black topknot, small lower tusks, iron armor with brass edging and burnt-orange cloth. Create Rukhar, sincere heroic captain, head and upper shoulders filling frame, three-quarter view looking slightly right, confident theatrical raised eyebrow and subtle self-important smile, expressive but grounded. Polished hand-painted fantasy game portrait with bold readable shapes and textured brushwork, warm forge rim light, muted dark charcoal background, tightly framed face readable at 96 pixels. No text, borders, logos, weapons, extra characters or full body.

### grizzle

Use case: stylized-concept. Asset type: square dialogue portrait for Ironfang, a comedic fantasy RTS. Use input as character design reference: olive-green goblin, large pointed ears, amber eyes, dark brown leather work clothes and burnt-orange scarf. Create Foreman Grizzle, shrewd exhausted goblin foreman, head and upper shoulders filling frame, three-quarter view looking slightly left, one eyebrow raised, dry knowing half-smile, small soot smudge on cheek, practical worker rather than jester. Polished hand-painted fantasy game portrait with bold readable shapes and textured brushwork, warm forge rim light, muted dark charcoal background, tightly framed face readable at 96 pixels. No text, borders, logos, extra characters, weapons or full body.


## Mission illustration prompts

### m2_stolen_mine

Use case: illustration-story. Asset type: landscape 16:9 mission briefing illustration for Ironfang, a comedic but grounded fantasy RTS. Cohesive polished hand-painted fantasy game art, muted ash and charcoal, olive-green orcs and goblins, dark iron armor with brass edges and burnt-orange clan cloth, warm forge light, broad readable forms. No text, logos, borders or UI. Show three iron mine entrances in a volcanic valley occupied by a crude Bloodmaw wooden/iron outpost with dark red banners. In foreground an olive-green goblin foreman with large ears and orange scarf points accusingly at an unmistakably stolen battered mining cart, while an olive-green orc captain with black topknot and tusks contemplates the strategic assault. Humor through their contrasting body language, not slapstick. Strong environmental storytelling, winding mining paths, ore piles, worn timber, smoky distant ridges. Wide cinematic composition.

### m3_hold

Use case: illustration-story. Asset type: landscape 16:9 mission briefing illustration for Ironfang, a comedic but grounded fantasy RTS. Cohesive polished hand-painted fantasy game art, muted ash and charcoal, olive-green orcs and goblins, dark iron armor with brass edges and burnt-orange clan cloth, warm forge light, broad readable forms. No text, logos, borders or UI. Show the Ironfang War Foundry as a warm glowing industrial fortress at dusk in a volcanic ashland. Olive-green orc warriors and archers with orange cloth defend rough stone barricades while a practical goblin foreman gestures frantically for an imposing captain with black topknot to stop posing and help. Enemy silhouettes gather beyond the ridge, genuine tactical danger, subtle character comedy. Forge smoke, iron rails, weathered stone, sparks, warm orange against cool smoky blue. Wide cinematic composition.


## Campaign expansion artwork — 2026-11-09

Brakka and Varkul portraits, Missions 5–7 and the epilogue use the same character design references and art direction. Mission 4 retains the existing Ashlands illustration. Sources are preserved as versioned PNGs in `assets/source-images/portraits/` and `assets/source-images/illustrations/`; runtime JPEGs are in the corresponding `assets/runtime/` directories. All were generated with the built-in image tool, then sized for the game with `scripts/prepare-presentation-assets.py`.

### matriarch

Use case: stylized-concept. Square tightly framed head and shoulder portrait for Ironfang fantasy RTS, same polished hand-painted game illustration style as Rukhar and Grizzle: olive skin, textured brushwork, dark iron armor, brass edging, warm forge rim light against charcoal, expressive readable face at 96 pixels, no text, logos or frames. An imposing older female ogre matriarch named Brakka, based on the reference ogre's very broad powerful face, huge lower tusks, pointed ears, bulky iron armor with brass edging, burnt-orange clan cloth. Weathered wise face, gray braids tied behind head, calm unimpressed expression, one raised eyebrow suggesting she has already solved everyone else's problem. Strong and dignified, practical armor, subtle dry humor, not sexualized. Three quarter view facing left.

### varkul

Use case: stylized-concept. Square tightly framed head and shoulder portrait for Ironfang fantasy RTS, same polished hand-painted game illustration style as Rukhar and Grizzle: olive skin, textured brushwork, dark iron armor, brass edging, warm forge rim light against charcoal, expressive readable face at 96 pixels, no text, logos or frames. Bloodmaw commander Varkul, based on the reference orc's face and armor silhouette, but with dark red cloth replacing orange, exaggerated ceremonial iron-and-brass collar and a small battered iron coronet. Black slicked-back hair, lower tusks, imperious theatrical expression trying very hard to look terrifying, slightly wounded vanity, an antagonist in a character comedy with real military stakes. Three quarter view facing right.

### m5_hammerfall

Use case: illustration-story. Asset: wide 16:9 mission illustration for Ironfang fantasy RTS. Match the provided character portraits as design references, with polished hand-painted textured fantasy game art, olive skin, dark iron and brass armor, burnt-orange Ironfang cloth, ash and volcanic stone, warm forge light and cool smoke. Broad readable shapes, restrained character comedy in body language, real stakes. No text, logos, borders or UI. Brakka, the imposing older female ogre matriarch with gray braids, calmly steps out of a broken iron prisoner cage while the orc captain Rukhar gestures toward an enormous Bloodmaw gate. Goblin foreman Grizzle looks at the gate's hinges with an exasperated practical expression. Siege valley, rough dark iron gate, red enemy banners and watchtowers, orange clan band visible, scattered broken chains, distant volcanic ridges. Three-quarter scene, strong silhouette of the rescued ally.

### m6_traitors_gate

Use case: illustration-story. Asset: wide 16:9 mission illustration for Ironfang fantasy RTS. Match the provided character portraits as design references, with polished hand-painted textured fantasy game art, olive skin, dark iron and brass armor, burnt-orange Ironfang cloth, ash and volcanic stone, warm forge light and cool smoke. Broad readable shapes, restrained character comedy in body language, real stakes. No text, logos, borders or UI. Rukhar's Ironfang warband establishes a forward camp in the ruined courtyard beyond a shattered outer gate. Goblin foreman Grizzle plants a modest orange banner on a battered fortress and points to the many repairs while the captain ceremoniously surveys a second fortified gate farther up the valley. Miners unload iron, archers watch the northern road, distant Bloodmaw towers, volcanic ash, subtle warm campfire against smoky sky. Clear layered environment, grounded tactical scale.

### m7_broken_crown

Use case: illustration-story. Asset: wide 16:9 mission illustration for Ironfang fantasy RTS. Match the provided character portraits as design references, with polished hand-painted textured fantasy game art, olive skin, dark iron and brass armor, burnt-orange Ironfang cloth, ash and volcanic stone, warm forge light and cool smoke. Broad readable shapes, restrained character comedy in body language, real stakes. No text, logos, borders or UI. The final confrontation outside Bloodmaw's imposing dark iron fortress: Rukhar and his orange-clad warband advance beneath a shattered inner gate while the vain orc commander Varkul in red cloth and elaborate iron coronet makes a grand defiant gesture from the fortress steps. The battered Iron Crown is visible atop a stone plinth beside him. Ruined red banners, warm molten glow, ash storm clearing toward dawn. Climactic, emotionally sincere with a hint of Varkul's theatrical vanity, wide cinematic composition.

### epilogue

Use case: illustration-story. Asset: wide 16:9 mission illustration for Ironfang fantasy RTS. Match the provided character portraits as design references, with polished hand-painted textured fantasy game art, olive skin, dark iron and brass armor, burnt-orange Ironfang cloth, ash and volcanic stone, warm forge light and cool smoke. Broad readable shapes, restrained character comedy in body language, real stakes. No text, logos, borders or UI. Quiet hopeful campaign ending inside the restored Ironfang forge. Rukhar holds the repaired Iron Crown on an anvil; an obvious dark fracture seam is deliberately still visible across its iron band. Foreman Grizzle stands beside him with a repair ledger and a dry affectionate smile; Brakka the older gray-braided ogre matriarch watches proudly behind. Orange clan banners, workers returning to life in the soft background, glowing furnace, dawn beyond open doors. Focus on the crown and the characters' relationship; warm restrained humor and earned solidarity. No text even on the ledger.



## Classic Siege skirmish illustration — 2026-11-09

Generated with the built-in image tool, using the Mission 2 illustration as a style reference. Original: `assets/source-images/illustrations/classic_siege-v1.png`; runtime: `assets/runtime/illustrations/classic_siege-v1.jpg`.

```text
Use case: illustration-story. Asset: 16:9 skirmish briefing illustration for Ironfang: First Siege. Match the supplied existing mission illustration as visual style reference: polished hand-painted fantasy game art, textured brushwork, olive-skinned orcs and goblins, dark forged iron armor and brass edges, burnt-orange Ironfang cloth, volcanic ashland terrain, warm forge light and cool smoke. Show the original Classic Siege scenario: an orange-bannered clan fortress and working foundry in the near left valley, goblin workers hauling iron from a deposit, a squad of orc warriors and archers with a huge armored ogre marching along a winding path toward a distant red-bannered Bloodmaw fortress on the far right. Wide battlefield establishing composition, recognizable mining/base-building and siege, readable silhouettes, confident adventurous mood with restrained character humor. No text, logos, UI, modern objects or framing.
```
