-- Phoenix 9a4494d spell rules and era overrides.
-- Seconds before resistance and caster bonuses. Random durations use midpoints.
-- Bar-element estimates use the 150s floor; Phalanx II assumes its first merit rank.
-- Physical Blue Magic estimates use the base duration without Chain Affinity.
return {
    [23]={ [134]=60 }, -- Dia
    [24]={ [134]=120 }, -- Dia Ii
    [25]={ [134]=180 }, -- Dia Iii
    [33]={ [134]=60 }, -- Diaga
    [43]={ [40]=1800 }, -- Protect
    [44]={ [40]=1800 }, -- Protect Ii
    [45]={ [40]=1800 }, -- Protect Iii
    [46]={ [40]=1800 }, -- Protect Iv
    [47]={ [40]=1800 }, -- Protect V
    [48]={ [41]=1800 }, -- Shell
    [49]={ [41]=1800 }, -- Shell Ii
    [50]={ [41]=1800 }, -- Shell Iii
    [51]={ [41]=1800 }, -- Shell Iv
    [52]={ [41]=1800 }, -- Shell V
    [53]={ [36]=300 }, -- Blink
    [54]={ [37]=300 }, -- Stoneskin
    [55]={ [39]=600 }, -- Aquaveil
    [56]={ [13]=180 }, -- Slow
    [57]={ [33]=180 }, -- Haste
    [58]={ [4]=75 }, -- Paralyze
    [59]={ [6]=75 }, -- Silence
    [60]={ [100]=150 }, -- Barfire
    [61]={ [101]=150 }, -- Barblizzard
    [62]={ [102]=150 }, -- Baraero
    [63]={ [103]=150 }, -- Barstone
    [64]={ [104]=150 }, -- Barthunder
    [65]={ [105]=150 }, -- Barwater
    [66]={ [100]=150 }, -- Barfira
    [67]={ [101]=150 }, -- Barblizzara
    [68]={ [102]=150 }, -- Baraera
    [69]={ [103]=150 }, -- Barstonra
    [70]={ [104]=150 }, -- Barthundra
    [71]={ [105]=150 }, -- Barwatera
    [72]={ [106]=480 }, -- Barsleep
    [73]={ [107]=480 }, -- Barpoison
    [74]={ [108]=480 }, -- Barparalyze
    [75]={ [109]=480 }, -- Barblind
    [76]={ [110]=480 }, -- Barsilence
    [77]={ [111]=480 }, -- Barpetrify
    [78]={ [112]=480 }, -- Barvirus
    [79]={ [13]=180 }, -- Slow Ii
    [80]={ [4]=75 }, -- Paralyze Ii
    [84]={ [286]=480 }, -- Baramnesia
    [85]={ [286]=480 }, -- Baramnesra
    [86]={ [106]=480 }, -- Barsleepra
    [87]={ [107]=480 }, -- Barpoisonra
    [88]={ [108]=480 }, -- Barparalyzra
    [89]={ [109]=480 }, -- Barblindra
    [90]={ [110]=480 }, -- Barsilencera
    [91]={ [111]=480 }, -- Barpetra
    [92]={ [112]=480 }, -- Barvira
    [96]={ [275]=180 }, -- Auspice
    [97]={ [403]=60 }, -- Reprisal
    [98]={ [2]=90 }, -- Repose
    [99]={ [181]=180 }, -- Sandstorm
    [100]={ [94]=180 }, -- Enfire
    [101]={ [95]=180 }, -- Enblizzard
    [102]={ [96]=180 }, -- Enaero
    [103]={ [97]=180 }, -- Enstone
    [104]={ [98]=180 }, -- Enthunder
    [105]={ [99]=180 }, -- Enwater
    [106]={ [116]=180 }, -- Phalanx
    [107]={ [116]=120 }, -- Phalanx Ii
    [108]={ [42]=75 }, -- Regen
    [109]={ [43]=150 }, -- Refresh
    [110]={ [42]=60 }, -- Regen Ii
    [111]={ [42]=60 }, -- Regen Iii
    [112]={ [156]=12 }, -- Flash
    [113]={ [183]=180 }, -- Rainstorm
    [114]={ [180]=180 }, -- Windstorm
    [115]={ [178]=180 }, -- Firestorm
    [116]={ [179]=180 }, -- Hailstorm
    [117]={ [182]=180 }, -- Thunderstorm
    [118]={ [185]=180 }, -- Voidstorm
    [119]={ [184]=180 }, -- Aurorastorm
    [125]={ [40]=1800 }, -- Protectra
    [126]={ [40]=1800 }, -- Protectra Ii
    [127]={ [40]=1800 }, -- Protectra Iii
    [128]={ [40]=1800 }, -- Protectra Iv
    [129]={ [40]=1800 }, -- Protectra V
    [130]={ [41]=1800 }, -- Shellra
    [131]={ [41]=1800 }, -- Shellra Ii
    [132]={ [41]=1800 }, -- Shellra Iii
    [133]={ [41]=1800 }, -- Shellra Iv
    [134]={ [41]=1800 }, -- Shellra V
    [136]={ [69]=165 }, -- Invisible
    [137]={ [71]=165 }, -- Sneak
    [138]={ [70]=165 }, -- Deodorize
    [216]={ [12]=120 }, -- Gravity
    [217]={ [12]=180 }, -- Gravity Ii
    [220]={ [3]=30 }, -- Poison
    [221]={ [3]=120 }, -- Poison Ii
    [222]={ [3]=150 }, -- Poison Iii
    [225]={ [3]=30 }, -- Poisonga
    [226]={ [3]=120 }, -- Poisonga Ii
    [227]={ [3]=150 }, -- Poisonga Iii
    [230]={ [135]=60 }, -- Bio
    [231]={ [135]=120 }, -- Bio Ii
    [232]={ [135]=180 }, -- Bio Iii
    [235]={ [128]=90 }, -- Burn
    [236]={ [129]=90 }, -- Frost
    [237]={ [130]=90 }, -- Choke
    [238]={ [131]=90 }, -- Rasp
    [239]={ [132]=90 }, -- Shock
    [240]={ [133]=90 }, -- Drown
    [242]={ [146]=90 }, -- Absorb Acc
    [249]={ [34]=180 }, -- Blaze Spikes
    [250]={ [35]=180 }, -- Ice Spikes
    [251]={ [38]=180 }, -- Shock Spikes
    [252]={ [10]=5 }, -- Stun
    [253]={ [2]=60 }, -- Sleep
    [254]={ [5]=190 }, -- Blind
    [255]={ [7]=30 }, -- Break
    [256]={ [31]=60 }, -- Virus
    [257]={ [9]=300 }, -- Curse
    [258]={ [11]=36.5 }, -- Bind
    [259]={ [2]=90 }, -- Sleep Ii
    [266]={ [136]=90 }, -- Absorb Str
    [267]={ [137]=90 }, -- Absorb Dex
    [268]={ [138]=90 }, -- Absorb Vit
    [269]={ [139]=90 }, -- Absorb Agi
    [270]={ [140]=90 }, -- Absorb Int
    [271]={ [141]=90 }, -- Absorb Mnd
    [272]={ [142]=90 }, -- Absorb Chr
    [273]={ [2]=60 }, -- Sleepga
    [274]={ [2]=90 }, -- Sleepga Ii
    [276]={ [5]=190 }, -- Blind Ii
    [277]={ [173]=180 }, -- Dread Spikes
    [278]={ [186]=30 }, -- Geohelix
    [279]={ [186]=30 }, -- Hydrohelix
    [280]={ [186]=30 }, -- Anemohelix
    [281]={ [186]=30 }, -- Pyrohelix
    [282]={ [186]=30 }, -- Cryohelix
    [283]={ [186]=30 }, -- Ionohelix
    [284]={ [186]=30 }, -- Noctohelix
    [285]={ [186]=30 }, -- Luminohelix
    [286]={ [21]=180 }, -- Addle
    [312]={ [277]=180 }, -- Enfire Ii
    [313]={ [278]=180 }, -- Enblizzard Ii
    [314]={ [279]=180 }, -- Enaero Ii
    [315]={ [280]=180 }, -- Enstone Ii
    [316]={ [281]=180 }, -- Enthunder Ii
    [317]={ [282]=180 }, -- Enwater Ii
    [318]={ [71]=180 }, -- Monomi Ichi
    [319]={ [147]=120 }, -- Aisha Ichi
    [341]={ [4]=180 }, -- Jubaku Ichi
    [342]={ [4]=300 }, -- Jubaku Ni
    [343]={ [4]=420 }, -- Jubaku San
    [344]={ [13]=180 }, -- Hojo Ichi
    [345]={ [13]=300 }, -- Hojo Ni
    [346]={ [13]=420 }, -- Hojo San
    [347]={ [5]=180 }, -- Kurayami Ichi
    [348]={ [5]=300 }, -- Kurayami Ni
    [349]={ [5]=420 }, -- Kurayami San
    [350]={ [3]=60 }, -- Dokumori Ichi
    [351]={ [3]=120 }, -- Dokumori Ni
    [352]={ [3]=360 }, -- Dokumori San
    [353]={ [69]=180 }, -- Tonko Ichi
    [354]={ [69]=300 }, -- Tonko Ni
    [356]={ [4]=120 }, -- Paralyga
    [357]={ [13]=180 }, -- Slowga
    [358]={ [33]=180 }, -- Hastega
    [359]={ [6]=120 }, -- Silencega
    [361]={ [5]=180 }, -- Blindga
    [362]={ [11]=36.5 }, -- Bindga
    [365]={ [7]=30 }, -- Breakga
    [366]={ [12]=120 }, -- Graviga
    [368]={ [192]=64 }, -- Foe Requiem
    [369]={ [192]=80 }, -- Foe Requiem Ii
    [370]={ [192]=96 }, -- Foe Requiem Iii
    [371]={ [192]=112 }, -- Foe Requiem Iv
    [372]={ [192]=128 }, -- Foe Requiem V
    [373]={ [192]=144 }, -- Foe Requiem Vi
    [374]={ [192]=160 }, -- Foe Requiem Vii
    [376]={ [2]=30 }, -- Horde Lullaby
    [377]={ [2]=60 }, -- Horde Lullaby Ii
    [378]={ [195]=120 }, -- Armys Paeon
    [379]={ [195]=120 }, -- Armys Paeon Ii
    [380]={ [195]=120 }, -- Armys Paeon Iii
    [381]={ [195]=120 }, -- Armys Paeon Iv
    [382]={ [195]=120 }, -- Armys Paeon V
    [383]={ [195]=120 }, -- Armys Paeon Vi
    [386]={ [196]=120 }, -- Mages Ballad
    [387]={ [196]=120 }, -- Mages Ballad Ii
    [388]={ [196]=120 }, -- Mages Ballad Iii
    [389]={ [197]=120 }, -- Knights Minne
    [390]={ [197]=120 }, -- Knights Minne Ii
    [391]={ [197]=120 }, -- Knights Minne Iii
    [392]={ [197]=120 }, -- Knights Minne Iv
    [393]={ [197]=120 }, -- Knights Minne V
    [394]={ [198]=120 }, -- Valor Minuet
    [395]={ [198]=120 }, -- Valor Minuet Ii
    [396]={ [198]=120 }, -- Valor Minuet Iii
    [397]={ [198]=120 }, -- Valor Minuet Iv
    [398]={ [198]=120 }, -- Valor Minuet V
    [399]={ [199]=120 }, -- Sword Madrigal
    [400]={ [199]=120 }, -- Blade Madrigal
    [401]={ [200]=120 }, -- Hunters Prelude
    [402]={ [200]=120 }, -- Archers Prelude
    [403]={ [201]=120 }, -- Sheepfoe Mambo
    [404]={ [201]=120 }, -- Dragonfoe Mambo
    [405]={ [202]=120 }, -- Fowl Aubade
    [406]={ [203]=120 }, -- Herb Pastoral
    [408]={ [205]=120 }, -- Shining Fantasia
    [409]={ [206]=120 }, -- Scops Operetta
    [410]={ [206]=120 }, -- Puppets Operetta
    [412]={ [207]=120 }, -- Gold Capriccio
    [414]={ [209]=120 }, -- Warding Round
    [415]={ [210]=120 }, -- Goblin Gavotte
    [417]={ [214]=120 }, -- Honor March
    [419]={ [214]=120 }, -- Advancing March
    [420]={ [214]=120 }, -- Victory March
    [421]={ [194]=120 }, -- Battlefield Elegy
    [422]={ [194]=180 }, -- Carnage Elegy
    [423]={ [194]=180 }, -- Massacre Elegy
    [424]={ [215]=120 }, -- Sinewy Etude
    [425]={ [215]=120 }, -- Dextrous Etude
    [426]={ [215]=120 }, -- Vivacious Etude
    [427]={ [215]=120 }, -- Quick Etude
    [428]={ [215]=120 }, -- Learned Etude
    [429]={ [215]=120 }, -- Spirited Etude
    [430]={ [215]=120 }, -- Enchanting Etude
    [431]={ [215]=120 }, -- Herculean Etude
    [432]={ [215]=120 }, -- Uncanny Etude
    [433]={ [215]=120 }, -- Vital Etude
    [434]={ [215]=120 }, -- Swift Etude
    [435]={ [215]=120 }, -- Sage Etude
    [436]={ [215]=120 }, -- Logical Etude
    [437]={ [215]=120 }, -- Bewitching Etude
    [438]={ [216]=120 }, -- Fire Carol
    [439]={ [216]=120 }, -- Ice Carol
    [440]={ [216]=120 }, -- Wind Carol
    [441]={ [216]=120 }, -- Earth Carol
    [442]={ [216]=120 }, -- Lightning Carol
    [443]={ [216]=120 }, -- Water Carol
    [444]={ [216]=120 }, -- Light Carol
    [445]={ [216]=120 }, -- Dark Carol
    [454]={ [217]=60 }, -- Fire Threnody
    [455]={ [217]=60 }, -- Ice Threnody
    [456]={ [217]=60 }, -- Wind Threnody
    [457]={ [217]=60 }, -- Earth Threnody
    [458]={ [217]=60 }, -- Lightning Threnody
    [459]={ [217]=60 }, -- Water Threnody
    [460]={ [217]=60 }, -- Light Threnody
    [461]={ [217]=60 }, -- Dark Threnody
    [463]={ [2]=30 }, -- Foe Lullaby
    [464]={ [218]=120 }, -- Goddesss Hymnus
    [465]={ [219]=120 }, -- Chocobo Mazurka
    [466]={ [14]=30 }, -- Maidens Virelai
    [467]={ [219]=120 }, -- Raptor Mazurka
    [468]={ [220]=120 }, -- Foe Sirvente
    [469]={ [221]=120 }, -- Adventurers Dirge
    [470]={ [222]=120 }, -- Sentinels Scherzo
    [471]={ [2]=60 }, -- Foe Lullaby Ii
    [472]={ [223]=120 }, -- Pining Nocturne
    [473]={ [43]=150 }, -- Refresh Ii
    [476]={ [289]=300 }, -- Crusade
    [477]={ [42]=60 }, -- Regen Iv
    [478]={ [228]=90 }, -- Embrava
    [479]={ [80]=300 }, -- Boost Str
    [480]={ [81]=300 }, -- Boost Dex
    [481]={ [82]=300 }, -- Boost Vit
    [482]={ [83]=300 }, -- Boost Agi
    [483]={ [84]=300 }, -- Boost Int
    [484]={ [85]=300 }, -- Boost Mnd
    [485]={ [86]=300 }, -- Boost Chr
    [486]={ [80]=300 }, -- Gain Str
    [487]={ [81]=300 }, -- Gain Dex
    [488]={ [82]=300 }, -- Gain Vit
    [489]={ [83]=300 }, -- Gain Agi
    [490]={ [84]=300 }, -- Gain Int
    [491]={ [85]=300 }, -- Gain Mnd
    [492]={ [86]=300 }, -- Gain Chr
    [493]={ [432]=180 }, -- Temper
    [504]={ [42]=60 }, -- Regen V
    [505]={ [289]=300 }, -- Gekka Ichi
    [506]={ [171]=300 }, -- Yain Ichi
    [507]={ [290]=180 }, -- Myoshu Ichi
    [508]={ [168]=180 }, -- Yurin Ichi
    [509]={ [227]=180 }, -- Kakka Ichi
    [510]={ [471]=60 }, -- Migawari Ichi
    [511]={ [33]=180 }, -- Haste Ii
    [513]={ [3]=60 }, -- Venom Shell
    [517]={ [37]=300 }, -- Metallic Body
    [530]={ [33]=300 }, -- Refueling
    [535]={ [129]=60 }, -- Cold Wave
    [537]={ [138]=60 }, -- Stinking Gas
    [538]={ [190]=60 }, -- Memento Mori
    [547]={ [93]=90 }, -- Cocoon
    [548]={ [13]=90 }, -- Filamented Hold
    [561]={ [149]=180 }, -- Frightful Roar
    [572]={ [140]=30 }, -- Sound Blast
    [574]={ [92]=30 }, -- Feather Barrier
    [575]={ [28]=5 }, -- Jettatura
    [576]={ [2]=90 }, -- Yawn
    [582]={ [6]=120 }, -- Chaotic Eye
    [584]={ [2]=60 }, -- Sheep Song
    [588]={ [31]=60 }, -- Lowing
    [598]={ [2]=90 }, -- Soporific
    [606]={ [136]=30 }, -- Awful Eye
    [610]={ [148]=60 }, -- Infrasonics
    [612]={ [156]=16 }, -- Actinic Burst
    [613]={ [35]=120, [93]=120 }, -- Reactor Cool
    [614]={ [191]=180 }, -- Saline Coat
    [615]={ [38]=60 }, -- Plasma Charge
    [616]={ [10]=5 }, -- Temporal Shift
    [620]={ [137]=90 }, -- Battle Dance
    [621]={ [5]=120 }, -- Sandspray
    [623]={ [10]=5 }, -- Head Butt
    [632]={ [37]=300 }, -- Diamondhide
    [633]={ [149]=30, [167]=30 }, -- Enervation
    [634]={ [5]=30, [11]=30 }, -- Light Of Penance
    [638]={ [3]=180 }, -- Feather Storm
    [642]={ [190]=90, [191]=90 }, -- Amplification
    [647]={ [36]=300 }, -- Zephyr Mantle
    [651]={ [147]=90, [149]=90 }, -- Corrosive Ooze
    [655]={ [91]=60 }, -- Triumphant Roar
    [660]={ [13]=90 }, -- Cimicine Discharge
    [661]={ [33]=300 }, -- Animating Wail
    [662]={ [43]=300 }, -- Battery Charge
    [671]={ [6]=60 }, -- Auroral Drape
    [678]={ [2]=90 }, -- Dream Flower
    [840]={ [568]=30 }, -- Foil
    [841]={ [148]=120 }, -- Distract
    [842]={ [148]=120 }, -- Distract Ii
    [843]={ [404]=120 }, -- Frazzle
    [844]={ [404]=120 }, -- Frazzle Ii
    [845]={ [581]=180 }, -- Flurry
    [846]={ [581]=180 }, -- Flurry Ii
    [871]={ [217]=90 }, -- Fire Threnody Ii
    [872]={ [217]=90 }, -- Ice Threnody Ii
    [873]={ [217]=90 }, -- Wind Threnody Ii
    [874]={ [217]=90 }, -- Earth Threnody Ii
    [875]={ [217]=90 }, -- Lightning Threnody Ii
    [876]={ [217]=90 }, -- Water Threnody Ii
    [877]={ [217]=90 }, -- Light Threnody Ii
    [878]={ [217]=90 }, -- Dark Threnody Ii
    [879]={ [597]=300 }, -- Inundation
    [882]={ [148]=120 }, -- Distract Iii
    [883]={ [404]=120 }, -- Frazzle Iii
    [884]={ [21]=180 }, -- Addle Ii
    [885]={ [186]=30 }, -- Geohelix Ii
    [886]={ [186]=30 }, -- Hydrohelix Ii
    [887]={ [186]=30 }, -- Anemohelix Ii
    [888]={ [186]=30 }, -- Pyrohelix Ii
    [889]={ [186]=30 }, -- Cryohelix Ii
    [890]={ [186]=30 }, -- Ionohelix Ii
    [891]={ [186]=30 }, -- Noctohelix Ii
    [892]={ [186]=30 }, -- Luminohelix Ii
    [894]={ [43]=150 }, -- Refresh Iii
    [895]={ [432]=180 }, -- Temper Ii
}
