B={}
def b(c,k,spec,seq,es,en,aoe=False): B[(c,k)]=dict(spec=spec,seq=seq,es=es,en=en,aoe=aoe)
b('druid','balance','Balance',"Balance:Starlight Wrath 5,Moonglow 3,Moon and Stars 2,Nature's Majesty 2,Nature's Splendor 1,Improved Entangling Roots 2,Insect Swarm 1,Vengeance 5,Nature's Grace 1,Eclipse 3,Improved Starfire 2,Nature's Reach 2,Improved Entangling Roots 1,Moonkin Form 1,Genesis 5|Restoration:Nature's Focus 5,Naturalist 5,Reflection 3,Natural Shapeshifter 2",
 'Matas a distancia con Cólera y raíces. Cambió en noviembre: Dreamstate no ayuda a levear y se omite.','You kill from range with Wrath and roots. Reworked in November: Dreamstate does not help leveling and is skipped.')
b('druid','feral','Feral Combat',"Feral Combat:Ferocity 5,Feral Swiftness 2,Thick Hide 3,Savage Fury 2,Sharpened Claws 2,Shredding Attacks 1,Predatory Strikes 3,Blood Frenzy 2,Leader of the Pack 1,Natural Instinct 2,Predatory Discipline 1,Shredding Attacks 1,Rend and Tear 5,Shredding Attacks 1,Shifting Power 1,Primal Bite 1,Furor 5|Restoration:Heart of the Wild 5,Naturalist 5,Natural Shapeshifter 3",
 'La rama más rápida del druida: forma felina para matar y casi sin beber.','The fastest druid tree: Cat Form to kill and hardly any drinking.')
b('druid','restoration','Restoration',"Restoration:Nature's Focus 5,Naturalist 5,Reflection 3,Bloom 1,Gift of Nature 1,Improved Rejuvenation 3,Swiftmend 1,Gift of Nature 1,Nature's Swiftness 1,Living Spirit 3,Gift of Nature 1,Improved Regrowth 5,Wild Growth 1|Balance:Starlight Wrath 5,Moonglow 3,Moon and Stars 2,Nature's Majesty 2,Nature's Splendor 1,Improved Entangling Roots 2,Vengeance 5",
 'Lenta a solas; úsala si vas a sanar mazmorras. Los últimos puntos dan daño para las misiones.','Slow alone; pick it to heal dungeons. The last points add damage for quests.')
b('mage','arcane','Arcane',"Arcane:Improved Channeling 5,Arcane Concentration 5,Arcane Blast 1,Arcane Impact 3,Missile Barrage 1,Arcane Meditation 3,Arcane Wrath 1,Arcane Subtlety 1,Missile Barrage 1,Presence of Mind 1,Arcane Mind 5,Arcane Instability 3,Arcane Subtlety 1,Arcane Power 1|Frost:Improved Frostbolt 5,Improved Frost Nova 2,Permafrost 3,Ice Lance 1,Frost Channeling 3,Precision 2,Ice Block 1,Arctic Reach 2",
 'Mejorada el 22 de diciembre. Pega fuerte a un objetivo, pero pide más maná entre combates.','Buffed on December 22. Strong single target, but wants more mana between pulls.')
b('mage','fire','Fire',"Fire:Accelerant 5,Ignite 5,Pyroblast 1,Burning Soul 3,Improved Fire Blast 1,Heating Up 1,Master of Elements 3,Improved Fire Blast 1,Critical Mass 3,Blast Wave 1,Impact 1,Fire Power 3,Impact 2,Combustion 1,Incineration 5|Arcane:Arcane Resilience 3,Improved Channeling 2,Arcane Concentration 5,Missile Barrage 2,Arcane Subtlety 2,Arcane Geometry 1",
 'Más daño por golpe que Escarcha y menos control: abre con Piroexplosión.','More damage per hit than Frost with less control: open with Pyroblast.')
b('mage','frost','Frost',"Frost:Improved Frostbolt 5,Precision 3,Improved Frost Nova 2,Ice Lance 1,Frost Channeling 3,Frostbite 1,Ice Block 1,Shatter 3,Frostbite 1,Fingers of Frost 2,Cold Snap 1,Ice Shards 2,Winter's Chill 5,Ice Barrier 1,Ice Shards 3,Frostbite 1,Arctic Reach 2|Arcane:Arcane Resilience 3,Wand Specialization 2,Arcane Concentration 5|Frost:Permafrost 3|Arcane:Missile Barrage 1",
 'La opción segura para misiones: ralentiza, congela y remata con Lanza de hielo.','The safe questing choice: slow, freeze and finish with Ice Lance.')
b('mage','frost_aoe','Frost',"Frost:Improved Frostbolt 5,Permafrost 3,Improved Frost Nova 2,Improved Blizzard 3,Ice Lance 1,Frost Channeling 1,Ice Block 1,Arctic Reach 2,Frost Channeling 2,Improved Cone of Cold 3,Cold Snap 1,Fingers of Frost 1,Shatter 3,Fingers of Frost 1,Frost Warding 1,Ice Barrier 1,Frost Warding 1,Ice Shards 5,Precision 3|Arcane:Arcane Resilience 3,Improved Channeling 2,Arcane Concentration 5,Missile Barrage 1",
 'Escarcha para farmear en área: Ventisca, Cono de frío y Nova. Rinde desde el nivel 30, no antes.','Frost for AoE farming: Blizzard, Cone of Cold and Nova. Pays from level 30, not before.',True)
b('paladin','holy','Holy',"Holy:Divine Strength 5,Improved Seals 5,Purifying Power 2,Holy Conduit 2,Divine Favor 1,Healing Light 3,Reverence 2,Holy Shock 1,Divine Precision 2,Consecrated Ground 2,Holy Power 5,Light's Vigil 1|Retribution:Benediction 5,Conviction 3,Sanctified Judgement 2,Seal of Command 1,Pursuit of Justice 2,Sanctified Judgement 1,Improved Judgement 1,Two-Handed Weapon Specialization 3,Sacred Arbiter 1|Holy:Illumination 1",
 'Lenta a solas; sirve si vas a sanar mazmorras. Empieza por fuerza y sellos para poder hacer misiones.','Slow alone; for dungeon healers. Starts with strength and seals so you can still quest.')
b('paladin','protection','Protection',"Protection:Redoubt 5,Precision 3,Sacred Duty 2,Shield Specialization 2,Toughness 3,Swift Judgement 1,Templar's Bulwark 1,Improved Righteous Fury 3,Holy Shield 1,Reckoning 5,Toughness 2,Anticipation 2,Shieldsworn 1|Retribution:Deflection 5,Conviction 3,Improved Judgement 2|Holy:Divine Strength 5,Improved Seals 5",
 'Aguanta varios enemigos a la vez con Consagración y Escudo sagrado. Es la rama de área del paladín.','Holds several enemies at once with Consecration and Holy Shield. The paladin AoE tree.',True)
b('paladin','retribution','Retribution',"Retribution:Benediction 5,Conviction 3,Sanctified Judgement 2,Seal of Command 1,Pursuit of Justice 2,Sanctified Judgement 1,Improved Judgement 1,Sacred Arbiter 1,Two-Handed Weapon Specialization 3,Improved Judgement 1,Vengeance 3,Vindication 2,Champion of the Light 5,Unsealed Wrath 1,Repentance 1|Holy:Divine Strength 5,Improved Seals 5,Holy Conduit 2,Purifying Power 2|Retribution:Vindication 1,Deflection 4",
 'La más rápida a solas, con arma de dos manos y Sello de orden.','The quickest solo, with a two-hander and Seal of Command.')
b('rogue','assassination','Assassination',"Assassination:Malice 5,Ruthlessness 3,Improved Slice and Dice 2,Vigor 2,Lethality 2,Improved Slice and Dice 1,Cold Blood 1,Vile Poisons 2,Improved Poisons 2,Relentless Strikes 5,Seal Fate 3,Vile Poisons 2,Mutilate 1|Combat:Coup de Grace 3,Efficient Strikes 2,Puncturing Wounds 3,Precision 3|Subtlety:Opportunity 5|Assassination:Remorseless Attacks 2,Improved Poisons 2",
 'Dagas y venenos. Mutilar llega al final de la rama; hasta entonces pega algo menos que Combate.','Daggers and poisons. Mutilate comes at the end of the tree; until then it trails Combat a little.')
b('rogue','combat','Combat',"Combat:Efficient Strikes 2,Coup de Grace 3,Precision 3,Deflection 2,Endurance 2,Deflection 1,Riposte 1,Composure 1,Aggression 3,Weapon Expertise 2,Blade Flurry 1,Dual Wield Specialization 2,Flawless Execution 1,Composure 1,Hack and Slash 5,Adrenaline Rush 1|Assassination:Malice 5,Improved Slice and Dice 3,Ruthlessness 2,Lethality 2,Ruthlessness 1,Remorseless Attacks 2,Vigor 2,Vile Poisons 3",
 'La más estable para misiones, con espadas: Estocada, Aluvión de acero y Subidón de adrenalina.','The steadiest for questing, with swords: Riposte, Blade Flurry and Adrenaline Rush.')
b('rogue','subtlety','Subtlety',"Subtlety:Opportunity 5,Improved Ambush 3,Camouflage 2,Initiative 3,Serrated Blades 2,Ghostly Strike 1,Premeditation 1,Serrated Blades 1,Dirty Deeds 2,Hemorrhage 1,Preparation 1,Elusiveness 2,Camouflage 1,Boot Knife 5,Death Mark 1|Combat:Efficient Strikes 2,Coup de Grace 3,Precision 3,Deflection 3,Endurance 2,Riposte 1,Composure 1,Aggression 3,Weapon Expertise 2",
 'Emboscadas con daga desde sigilo. Más lenta a solas que Combate.','Dagger ambushes from stealth. Slower solo than Combat.')
b('shaman','elemental','Elemental',"Elemental:Concussion 5,Elemental Alacrity 3,Reverberation 2,Elemental Focus 1,Convection 4,Eye of the Storm 3,Convection 1,Reverberation 1,Call of Thunder 1,Lightning Overload 3,Elemental Reach 1,Elemental Fury 5,Lightning Mastery 1,Reverberation 2,Elemental Reach 1|Enhancement:Ancestral Knowledge 5,Improved Lightning Shield 3,Mental Dexterity 2|Restoration:Tidal Focus 5,Mindfulness 2",
 'Mata desde lejos con rayos y choques, con más descansos que Mejora.','Kills from range with bolts and shocks, with more rests than Enhancement.')
b('shaman','enhancement','Enhancement',"Enhancement:Thundering Strikes 5,Mental Dexterity 3,Ancestral Knowledge 2,Elemental Weapons 3,Shamanistic Focus 1,Ancestral Knowledge 1,Stormstrike 1,Flurry 5,Improved Stormstrike 2,Mental Quickness 2,Maelstrom Weapon 5,Rage of the Farseer 1,Spirit Weapons 1,Improved Ghost Wolf 2,Ancestral Knowledge 2|Elemental:Concussion 5,Elemental Devastation 3,Convection 4|Enhancement:Toughness 3",
 'La más rápida del chamán: cuerpo a cuerpo constante y pocos descansos.','The fastest shaman tree: steady melee and few rests.')
OTROS={ # resumen propio para las ramas que siguen válidas tal cual
('hunter','beastmastery'):('La mascota aguanta y tú no paras: de las formas más rápidas de levear.','Your pet tanks and you never stop: among the fastest ways to level.'),
('hunter','marksmanship'):('Más daño a distancia, con la mascota soltando antes la amenaza.','More ranged damage, with a pet that loses threat sooner.'),
('hunter','survival'):('Pelea de cerca con trampas; más exigente que Bestias.','Fights up close with traps; harder work than Beast Mastery.'),
('priest','discipline'):('Castigo y Penitencia con buenos escudos; también sana mazmorras.','Smite and Penance behind strong shields; heals dungeons too.'),
('priest','holy'):('Para sanar mazmorras; la más lenta a solas.','For healing dungeons; the slowest alone.'),
('priest','shadow'):('La más rápida del sacerdote: Toque de espíritu, Tortura mental y Forma de las Sombras.','The fastest priest tree: Spirit Tap, Mind Flay and Shadowform.'),
('shaman','restoration'):('Sana mazmorras muy bien y levea despacio a solas.','Heals dungeons very well and levels slowly alone.'),
('warlock','affliction'):('Maldiciones y drenajes: matas varios enemigos seguidos sin parar.','Afflictions and drains: chain enemies without stopping.'),
('warlock','demonology'):('Demonio más duro y menos muertes.','A tougher demon and fewer deaths.'),
('warlock','destruction'):('Pega más fuerte, pero descansa más.','Hits hardest, but rests more.'),
('warrior','arms'):('Arma de dos manos: la opción más segura para hacer misiones.','Two-hander: the safest questing choice.'),
('warrior','fury'):('Rinde con buen equipo y dos armas, sobre todo desde el nivel 40.','Shines with good gear and two weapons, mostly from 40.'),
('warrior','protection'):('Lenta a solas; lista para tanquear cualquier mazmorra.','Slow alone; ready to tank any dungeon.')}
MEJOR={'druid':'feral','hunter':'beastmastery','mage':'frost','paladin':'retribution','priest':'shadow','rogue':'combat','shaman':'enhancement','warlock':'affliction','warrior':'arms'}
def picks(seq):
    o=[]
    for part in seq.split('|'):
        t,r=part.split(':',1)
        for it in r.split(','):
            n,k=it.rsplit(' ',1); o+=[(t,n)]*int(k)
    return o
if __name__=='__main__':
    import os,sys; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
    from replay import check
    for (c,k),v in B.items():
        p=picks(v['seq']); e,_=check(c,p); print(c,k,len(p),e[:5] or 'ok')
