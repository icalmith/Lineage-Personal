-- Crack Death Knight: a copy of the original Death Knight polymorph (gfx 3784)
-- under a new graphic id (13784) with 2.5x faster action timing in spr_action.
-- Server side only: the game CLIENT must also contain gfx 13784 (a copy of 3784
-- with the same faster timing), otherwise the character will not render correctly.
-- Safe to re-run. Original rows are not modified. To enable, set CDKPolyId = 13784
-- in config/pcommands.properties.

INSERT IGNORE INTO spr_action (spr_id, act_id, framecount, framerate, action, npc)
SELECT 13784, act_id, framecount, ROUND(framerate * 2.5), action, 'crack death knight'
FROM spr_action WHERE spr_id = 3784;

INSERT IGNORE INTO polymorphs (name, polyid, minlevel, weaponequip, armorequip, isSkillUse, cause)
SELECT 'crack death knight', 13784, 1, weaponequip, armorequip, isSkillUse, cause
FROM polymorphs WHERE polyid = 3784
AND NOT EXISTS (SELECT 1 FROM polymorphs WHERE polyid = 13784);
