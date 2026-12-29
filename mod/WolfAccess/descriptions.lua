-- The descriptions of the five episodes: what can be seen and not heard. By jeremdo95, in the English version of WolfAccess
-- 1.3.1; short sentences in the present, a gesture only when it is clear.
--
-- A name is that of a piece of animation (a chore), in small letters; "101:" before it holds for that episode alone. Its
-- value is one sentence for the start, or parts with the second in the piece at which each is said (describe.lua).
return {
  -- env_fabletownAndersen_intro
  ["env_fabletownandersen_intro_cs_enter_11"] = { { t = 0, text = "Night, in New York." }, { t = 23.7, text = "In a taxi, Bigby sits in the back, a cigarette in his hand. Then the title: The Wolf Among Us." }, { t = 54.3, text = "The taxi stops in front of an old building, on a street of neon signs. Bigby gets out and lights a cigarette with his lighter. He is a man with wavy brown hair down to his neck, a short beard, a light shirt with rolled-up sleeves, a loosened dark tie and dark pants." } },
  ["__bigbycrossstreet_2"] = { { t = 0.5, text = "Bigby crosses the street." }, { t = 8.7, text = "He opens the door. In the entrance, a big toad standing like a man, in a green vest and a small hat." }, { t = 12.4, text = "The toad sees Bigby and gives him a little wave, looking awkward." } },
  ["env_fabletownandersen_intro_cs_enter_6"] = { { t = 5.9, text = "Toad spreads his arms." } },
  ["env_fabletownandersen_intro_cs_enter_9"] = { { t = 8.4, text = "Toad puts his hands on his hips." } },
  ["env_fabletownandersen_intro_cs_enter_10"] = "Toad rests his hands on his belly.",
  ["env_fabletownandersen_intro_cs_toadconvo2_24"] = "Glass crashes upstairs. Toad holds his head in his hands.",
  ["env_fabletownandersen_intro_cs_toadconvo2_23"] = { { t = 0, text = "More racket upstairs: shouting, wood breaking." }, { t = 4.9, text = "Bigby clenches his fist." } },
  ["env_fabletownandersen_intro_cs_toadconvo2_18"] = "A racket upstairs: wood breaks, plaster falls. Toad crosses his arms.",
  ["env_fabletownandersen_intro_cs_toadconvo2_17"] = { { t = 0, text = "Bigby tosses his cigarette." }, { t = 3.3, text = "He heads for the stairs. Toad looks up toward the upper floors." } },
  ["env_fabletownandersen_intro_cs_toadconvo2_21"] = { { t = 0, text = "Bigby tosses his cigarette." }, { t = 3.3, text = "He heads for the stairs. Toad looks up toward the upper floors." } },
  ["env_fabletownandersen_intro_cs_toadconvo2_22"] = { { t = 0.3, text = "Bigby crushes his cigarette under his foot." }, { t = 3.3, text = "He heads for the stairs." } },
  ["env_fabletownandersen_intro_cs_walkupstairs_2"] = { { t = 0, text = "Bigby climbs the stairs." }, { t = 5.5, text = "Downstairs, a door opens: it's TJ, Toad's son. Toad spits on the floor." } },

  -- env_andersenWoodsmanAptNight_fight
  ["env_andersenwoodsmanaptnight_fight_cs_enter_2"] = "Bigby cautiously reaches the top of the stairs.",
  ["env_andersenwoodsmanaptnight_fight_ambient_argument_1"] = "Behind a door, a man and a woman are arguing.",
  ["env_andersenwoodsmanaptnight_fight_use_matchbook_1"] = "Bigby picks up a matchbook.",
  ["env_andersenwoodsmanaptnight_fight_use_phone_1"] = "Bigby picks up the phone, then hangs up.",
  ["env_andersenwoodsmanaptnight_fight_use_otherdoor_1"] = "Bigby examines the other door.",
  ["env_andersenwoodsmanaptnight_fight_use_door_1"] = { { t = 1.5, text = "Bigby knocks on the door." }, { t = 10.0, text = "He opens the door." } },
  ["env_andersenwoodsmanaptnight_fight_use_door_3"] = { { t = 1.9, text = "Bigby kicks the door in." } },
  ["env_andersenwoodsmanaptnight_fight_use_door_15"] = { { t = 0, text = "In the apartment, the Woodsman, a drunk, bald man with a big brown beard, slaps a young woman, Faith." }, { t = 3.3, text = "Bigby charges him and pins him against the wall." }, { t = 7.7, text = "Faith spits in the Woodsman's face." } },
  ["env_andersenwoodsmanaptnight_fight_use_door_16"] = "Bigby slams him against the wall. Plaster falls.",
  ["env_andersenwoodsmanaptnight_fight_use_door_17"] = { { t = 0.4, text = "The Woodsman headbutts Bigby, who staggers back." } },
  ["env_andersenwoodsmanaptnight_fight_use_door_18"] = { { t = 0.4, text = "The Woodsman headbutts Bigby, who staggers back." } },
  ["env_andersenwoodsmanaptnight_fight_use_door_19"] = { { t = 0.4, text = "The Woodsman headbutts Bigby, who staggers back." } },
  ["env_andersenwoodsmanaptnight_fight_use_door_20"] = "The Woodsman headbutts Bigby, who staggers back.",
  ["env_andersenwoodsmanaptnight_fight_cs_woodsmanshovebigby_2"] = "Bigby recovers from the headbutt.",
  ["env_andersenwoodsmanaptnight_fight_cs_woodsmanshovebigby_3"] = { { t = 6.8, text = "The Woodsman steps toward Bigby." }, { t = 11.4, text = "Bigby steps forward too." } },
  ["env_andersenwoodsmanaptnight_fight_cs_woodsmanshovebigby_4"] = { { t = 6.8, text = "The Woodsman steps toward Bigby." }, { t = 11.4, text = "Bigby steps forward too." } },
  ["env_andersenwoodsmanaptnight_fight_cs_woodsmanshovebigby_5"] = { { t = 6.8, text = "The Woodsman steps toward Bigby." }, { t = 11.4, text = "Bigby steps forward too." } },
  -- The fight: first exchange and stations.
  ["env_andersenwoodsmanaptnight_fight_action_blockpunch_1"] = "The Woodsman swings!",
  ["env_andersenwoodsmanaptnight_fight_fail_blockpunch_1"] = "The blow hits Bigby. The Woodsman lifts him by the shirt.",
  ["env_andersenwoodsmanaptnight_fight_action_grab_1"] = "Bigby twists his arm.",
  ["env_andersenwoodsmanaptnight_fight_use_woodsmanwrist_1"] = "Bigby twists his wrist.",
  ["env_andersenwoodsmanaptnight_fight_cs_failtransition_3"] = "The Woodsman breaks free.",
  ["env_andersenwoodsmanaptnight_fight_timer_selectstation_1"] = "Bigby holds the Woodsman: where to throw him?",
  ["env_andersenwoodsmanaptnight_fight_timer_selectstation_2"] = "Bigby holds the Woodsman: where to throw him?",
  ["env_andersenwoodsmanaptnight_fight_timer_selectstation_3"] = "Bigby holds the Woodsman: where to throw him?",
  ["env_andersenwoodsmanaptnight_fight_timer_selectstationfromcouch_1"] = "Bigby holds the Woodsman: where to throw him?",
  ["env_andersenwoodsmanaptnight_fight_timer_selectstationfromsink_1"] = { { t = 0, text = "Bigby flips the Woodsman into the sink, which shatters." }, { t = 3.8, text = "He pulls him up, blocks a punch and locks his arm." } },
  ["env_andersenwoodsmanaptnight_fight_timer_selectstationfromsink_1b"] = { { t = 0, text = "Bigby flips the Woodsman into the sink, which shatters." }, { t = 3.8, text = "He pulls him up, blocks a punch and locks his arm." } },
  ["env_andersenwoodsmanaptnight_fight_timer_selectstationfrombed_1"] = "Bigby grabs the Woodsman by the shirt.",
  ["env_andersenwoodsmanaptnight_fight_use_sinkstation_1"] = "Bigby shoves him toward the sink.",
  ["env_andersenwoodsmanaptnight_fight_use_sinkstationfrombookshelf_1"] = "Bigby shoves him toward the sink.",
  ["env_andersenwoodsmanaptnight_fight_use_sinkstationfrombed_1"] = "Bigby shoves him toward the sink.",
  ["env_andersenwoodsmanaptnight_fight_use_couchstation_1"] = "Bigby shoves him toward the couch.",
  ["env_andersenwoodsmanaptnight_fight_use_couchstationfrombookshelf_1"] = "Bigby shoves him toward the couch.",
  ["env_andersenwoodsmanaptnight_fight_use_couchstationfrombed_1"] = "Bigby shoves him toward the couch.",
  ["env_andersenwoodsmanaptnight_fight_cs_usecounterstation_1"] = "Bigby shoves him toward the counter.",
  ["env_andersenwoodsmanaptnight_fight_use_counterstationfrombookshelf_1"] = "Bigby shoves him toward the counter.",
  ["env_andersenwoodsmanaptnight_fight_use_counterstationfrombed_1"] = "Bigby shoves him toward the counter.",
  ["env_andersenwoodsmanaptnight_fight_use_counterstation_1"] = "Bigby throws the Woodsman against the counter.",
  ["env_andersenwoodsmanaptnight_fight_use_bookshelfstation_1"] = "Bigby shoves him toward the bookshelf.",
  ["env_andersenwoodsmanaptnight_fight_use_bookshelfstationfromsink_1"] = "Bigby shoves him toward the bookshelf.",
  ["env_andersenwoodsmanaptnight_fight_use_bedstationfromcounter_1"] = "Bigby shoves him toward the bed.",
  ["env_andersenwoodsmanaptnight_fight_use_bedstationfromsink_1"] = "Bigby shoves him toward the bed.",
  ["env_andersenwoodsmanaptnight_fight_fail_counterstationselect_1"] = "The Woodsman breaks free and hits Bigby.",
  ["env_andersenwoodsmanaptnight_fight_fail_sinkstationselect_1"] = "The Woodsman breaks free and hits Bigby.",
  ["env_andersenwoodsmanaptnight_fight_fail_couchstationselect_1"] = "The Woodsman breaks free and hits Bigby.",
  ["env_andersenwoodsmanaptnight_fight_fail_couchstationselect_2"] = "The Woodsman breaks free.",
  ["env_andersenwoodsmanaptnight_fight_fail_bookshelfstationselect_1"] = "The Woodsman breaks free and hits Bigby.",
  ["env_andersenwoodsmanaptnight_fight_fail_bookshelfstationselect_2"] = "The Woodsman breaks free.",
  ["env_andersenwoodsmanaptnight_fight_fail_bedstationselect_1"] = "The Woodsman breaks free.",
  ["env_andersenwoodsmanaptnight_fight_fail_bedstationselect_2"] = "The Woodsman breaks free and punches Bigby in the gut.",
  -- Counter.
  ["env_andersenwoodsmanaptnight_fight_cs_entercounterstation_1"] = "The Woodsman pins Bigby against the counter.",
  ["env_andersenwoodsmanaptnight_fight_timer_woodsmanchokesbigbyatcounter_1"] = "The Woodsman chokes Bigby!",
  ["env_andersenwoodsmanaptnight_fight_fail_woodsmanchokesbigbyatcounter_1"] = "The Woodsman throws Bigby away from the counter.",
  ["env_andersenwoodsmanaptnight_fight_timer_bigbygrabsbottlewhilechoked_1"] = "Bigby grabs a bottle!",
  ["env_andersenwoodsmanaptnight_fight_timer_woodsmanabouttopunchatcounter_1"] = "Bigby smashes it on his head!",
  ["env_andersenwoodsmanaptnight_fight_timer_bigbygutpunchesatcounter_1"] = "Bigby punches him in the gut!",
  ["env_andersenwoodsmanaptnight_fight_fail_bigbygetspunchedatcounter_1"] = "The Woodsman hits Bigby.",
  ["env_andersenwoodsmanaptnight_fight_use_backofwoodsmansheadatcounter_1"] = { { t = 0.4, text = "Bigby knees him in the head. The Woodsman staggers." }, { t = 3.0, text = "Bigby grabs him by the shirt and pulls him up." } },
  ["env_andersenwoodsmanaptnight_fight_use_backofwoodsmansheadatcounter_2"] = "Bigby knees him in the head.",
  ["env_andersenwoodsmanaptnight_fight_timer_counterstation_1"] = "Bigby holds the Woodsman against the counter.",
  ["env_andersenwoodsmanaptnight_fight_use_bottlebeer_1"] = "Bigby grabs a beer bottle.",
  ["env_andersenwoodsmanaptnight_fight_timer_counterstation_2"] = "Bigby raises the bottle!",
  ["env_andersenwoodsmanaptnight_fight_use_woodsmanhead_1"] = "Bigby slams his head against the counter.",
  ["env_andersenwoodsmanaptnight_fight_use_woodsmanhead_2"] = "Bigby smashes the bottle on his head.",
  ["env_andersenwoodsmanaptnight_fight_cs_woodsmangrabstoaster_1"] = "The Woodsman hits Bigby with a toaster.",
  ["env_andersenwoodsmanaptnight_fight_timer_woodsmanthrowstoaster_1"] = "He throws things at him!",
  ["env_andersenwoodsmanaptnight_fight_fail_dodgetoaster_1"] = "The toaster hits Bigby.",
  ["env_andersenwoodsmanaptnight_fight_fail_dodgeobject_1"] = "A saucepan hits Bigby.",
  ["env_andersenwoodsmanaptnight_fight_use_woodsmanatcounter_1"] = { { t = 0.5, text = "Bigby charges the Woodsman and grabs him by the shirt." } },
  ["env_andersenwoodsmanaptnight_fight_use_woodsman_1"] = { { t = 0.5, text = "Bigby charges the Woodsman and grabs him by the shirt." } },
  ["env_andersenwoodsmanaptnight_fight_cs_woodsmanthrowsbigbyfromcounter_1"] = "The Woodsman lifts Bigby by the shirt and throws him.",
  -- Sink.
  ["env_andersenwoodsmanaptnight_fight_timer_woodsmanpunchesatsink_1"] = "Bigby hits the sink. The Woodsman swings!",
  ["env_andersenwoodsmanaptnight_fight_fail_woodsmansinkpunch_1"] = "The Woodsman hits Bigby, then pulls out a razor.",
  ["env_andersenwoodsmanaptnight_fight_cs_entersinkstation_1"] = "The Woodsman crashes into the sink and pulls out a razor.",
  ["env_andersenwoodsmanaptnight_fight_timer_firstswipe_1"] = "Razor swipe!",
  ["env_andersenwoodsmanaptnight_fight_fail_firstswipe_1"] = "The razor cuts Bigby!",
  ["env_andersenwoodsmanaptnight_fight_timer_woodsmanswipesatbigby_1"] = "Razor swipes!",
  ["env_andersenwoodsmanaptnight_fight_fail_secondswipe_1"] = "The razor cuts Bigby!",
  ["env_andersenwoodsmanaptnight_fight_fail_thirdswipe_1"] = "The razor cuts Bigby!",
  ["env_andersenwoodsmanaptnight_fight_fail_fourthswipe_1"] = "The razor cuts Bigby!",
  ["env_andersenwoodsmanaptnight_fight_timer_gutpunchsinkstation_1"] = "Bigby dodges the razor.",
  ["env_andersenwoodsmanaptnight_fight_cs_woodsmanthrowsbigbyfromsink_1"] = "The Woodsman lifts Bigby by the shirt and throws him.",
  ["env_andersenwoodsmanaptnight_fight_cs_woodsmanthrowsbigbyfromsink_2"] = "The razor cuts Bigby.",
  ["env_andersenwoodsmanaptnight_fight_fail_grabwoodsmanatsink_1"] = "The Woodsman knees Bigby in the head, then lifts him by the shirt.",
  ["env_andersenwoodsmanaptnight_fight_fail_gutpunchsinkstation_1"] = "The Woodsman knees Bigby in the head, then lifts him by the shirt.",
  -- Couch.
  ["env_andersenwoodsmanaptnight_fight_cs_entercouchstation_2"] = "Bigby falls onto the couch. The Woodsman lifts him by the shirt.",
  ["env_andersenwoodsmanaptnight_fight_cs_entercouchstation_1"] = { { t = 0, text = "The Woodsman falls onto the couch." }, { t = 1.4, text = "With a kick, he sends the couch into Bigby." }, { t = 4.2, text = "He pushes the couch aside and steps toward Bigby." }, { t = 8.2, text = "He lifts him by the shirt." } },
  ["env_andersenwoodsmanaptnight_fight_timer_woodsmandrivesbigbytowall_1"] = "He drives Bigby toward the wall!",
  ["env_andersenwoodsmanaptnight_fight_fail_woodsmandrivesbigbytowall_2"] = "The Woodsman throws Bigby against the wall.",
  ["env_andersenwoodsmanaptnight_fight_use_couchpunchright_3"] = "Bigby grabs the Woodsman by the throat.",
  ["env_andersenwoodsmanaptnight_fight_timer_punchwoodsmanthroatatcouch_2"] = "Bigby punches the Woodsman in the throat.",
  -- Bookshelf.
  ["env_andersenwoodsmanaptnight_fight_cs_enterbookshelfstation_1"] = "Bigby shoves the Woodsman against the bookshelf. Books fall. The Woodsman grabs a lamp.",
  ["env_andersenwoodsmanaptnight_fight_timer_woodsmanswingslamp_1"] = "Lamp swing!",
  ["env_andersenwoodsmanaptnight_fight_fail_dodgelamp_1"] = "The lamp hits Bigby.",
  ["env_andersenwoodsmanaptnight_fight_fail_dodgelamp_2"] = "Bigby gets back up.",
  ["env_andersenwoodsmanaptnight_fight_timer_bookshelfstation_1"] = "Bigby dodges the lamp.",
  ["env_andersenwoodsmanaptnight_fight_use_woodsmanknee_1"] = "Bigby kicks the Woodsman's knee, which cracks.",
  ["env_andersenwoodsmanaptnight_fight_timer_bookshelfstation_2"] = "The Woodsman clutches his knee.",
  ["env_andersenwoodsmanaptnight_fight_fail_kickwoodsmanknee_1"] = "The Woodsman hits Bigby in the face with the lamp.",
  ["env_andersenwoodsmanaptnight_fight_fail_kickwoodsmanknee_2"] = "The Woodsman hits Bigby in the face with the lamp.",
  ["env_andersenwoodsmanaptnight_fight_use_woodsmanhead_3"] = "Bigby smashes his head against the bookshelf.",
  ["env_andersenwoodsmanaptnight_fight_fail_slamwoodsmanintobookshelf_1"] = "Bigby lifts the Woodsman by the shirt against the bookshelf.",
  ["env_andersenwoodsmanaptnight_fight_timer_grabfallenboard_1"] = "Bigby crashes into the bookshelf!",
  ["env_andersenwoodsmanaptnight_fight_fail_boardgrab_1"] = "The Woodsman knees Bigby in the face.",
  ["env_andersenwoodsmanaptnight_fight_fail_boardgrab_2"] = "The Woodsman knees Bigby in the face.",
  ["env_andersenwoodsmanaptnight_fight_timer_pickedupboard_1"] = "Bigby picks up a board.",
  ["env_andersenwoodsmanaptnight_fight_timer_boardfirsthit_1"] = "Bigby hits him with the board.",
  ["env_andersenwoodsmanaptnight_fight_cs_finalbookshelfboardhit_1"] = "Bigby hits him again with the board.",
  ["env_andersenwoodsmanaptnight_fight_cs_finalbookshelfboardhit_2"] = "Bigby hits him again with the board.",
  ["env_andersenwoodsmanaptnight_fight_fail_boardhit1_1"] = "The Woodsman hits Bigby.",
  ["env_andersenwoodsmanaptnight_fight_fail_boardhit1_2"] = "The Woodsman hits Bigby.",
  ["env_andersenwoodsmanaptnight_fight_fail_boardhit2_1"] = "The Woodsman punches Bigby in the gut.",
  ["env_andersenwoodsmanaptnight_fight_fail_boardhit2_2"] = "The Woodsman punches Bigby in the gut.",
  -- Bed.
  ["env_andersenwoodsmanaptnight_fight_cs_bigbythrownonbed_1"] = "Bigby is thrown onto the bed.",
  ["env_andersenwoodsmanaptnight_fight_timer_bedfreepunch_1"] = "The Woodsman falls onto the bed. Bigby hits him.",
  ["env_andersenwoodsmanaptnight_fight_use_bedpunchright_1"] = "Bigby hits again.",
  ["env_andersenwoodsmanaptnight_fight_use_bedpunchleft_1"] = "Bigby hits again.",
  ["env_andersenwoodsmanaptnight_fight_use_bedpunchright_3"] = "One last blow, then Bigby drags the Woodsman off the bed.",
  ["env_andersenwoodsmanaptnight_fight_use_bedpunchleft_3"] = "One last blow, then Bigby drags the Woodsman off the bed.",
  ["env_andersenwoodsmanaptnight_fight_fail_bedfreepunch_1"] = "The Woodsman shoves Bigby away, and his head hits a wall sconce. The glass shatters.",
  ["env_andersenwoodsmanaptnight_fight_fail_lefttbedpunch_1"] = "The Woodsman hits Bigby on the bed.",
  ["env_andersenwoodsmanaptnight_fight_fail_rightbedpunch_1"] = "The Woodsman hits Bigby on the bed.",
  ["env_andersenwoodsmanaptnight_fight_fail_lefttbedpunch_3"] = "The Woodsman hits Bigby and drags him off the bed.",
  ["env_andersenwoodsmanaptnight_fight_fail_rightbedpunch_3"] = "The Woodsman hits Bigby and drags him off the bed.",
  ["env_andersenwoodsmanaptnight_fight_use_slamwoodsmanintosconce_1"] = { { t = 0.6, text = "Bigby smashes the Woodsman's head into a wall sconce, which shatters." }, { t = 2.2, text = "He shoves him off the bed." } },
  ["env_andersenwoodsmanaptnight_fight_use_slamwoodsmanintosconce_2"] = { { t = 0.4, text = "Bigby smashes the Woodsman's head into a wall sconce, which shatters." }, { t = 1.9, text = "He shoves him off the bed." } },
  ["env_andersenwoodsmanaptnight_fight_fail_slamwoodsmanintosconce_1"] = "The Woodsman hits Bigby and drags him off the bed.",
  ["env_andersenwoodsmanaptnight_fight_fail_slamwoodsmanintosconce_2"] = "The Woodsman hits Bigby.",
  -- Axe.
  ["env_andersenwoodsmanaptnight_fight_cs_woodsmangrabsaxe_1"] = { { t = 0, text = "The Woodsman staggers." }, { t = 3.5, text = "He picks up an axe." } },
  ["env_andersenwoodsmanaptnight_fight_cs_woodsmangrabsaxe_2"] = "The Woodsman picks up an axe.",
  ["env_andersenwoodsmanaptnight_fight_timer_woodsmanswingsaxe_1"] = "Axe swing!",
  ["env_andersenwoodsmanaptnight_fight_fail_axeswing_1"] = "The axe slashes Bigby's belly.",
  ["env_andersenwoodsmanaptnight_fight_struggle_grabaxe_1"] = "Bigby and the Woodsman fight over the axe.",
  ["env_andersenwoodsmanaptnight_fight_use_kickwoodsmangut_1"] = "Bigby hits the Woodsman and wrenches the axe from him.",
  ["env_andersenwoodsmanaptnight_fight_timer_deliverfinalblow_1"] = "The Woodsman, on his knees, begs. Bigby raises the axe.",
  ["env_andersenwoodsmanaptnight_fight_use_finalblow_1"] = "Bigby breaks his jaw with the axe.",
  ["env_andersenwoodsmanaptnight_fight_fail_returntoaxestruggle_1"] = "The Woodsman hits Bigby with the axe.",
  ["env_andersenwoodsmanaptnight_fight_fail_axestruggle_1"] = "The Woodsman throws Bigby against the wall and strikes him on the floor with the axe.",
  -- After the fight in the apartment.
  ["env_andersenwoodsmanaptnight_fight_cs_beginfightpart3_2"] = { { t = 0, text = "The Woodsman is on the floor, his jaw broken. Bigby catches his breath, the axe in his hand." }, { t = 6.2, text = "He tosses the axe. Faith comes closer and crosses her arms." } },
  ["env_andersenwoodsmanaptnight_fight_cs_beginfightpart3_3"] = { { t = 5.5, text = "Bigby kicks the Woodsman." } },
  ["env_andersenwoodsmanaptnight_fight_cs_bigbytalkstofaith_1"] = { { t = 0, text = "The Woodsman pops his jaw back into place. He wears a green plaid shirt and worn brown pants." }, { t = 4.5, text = "Bigby turns to Faith, who examines her face in her compact. She has dark hair, purple eyeshadow, a bruise under her eye and a split lip." } },
  ["env_andersenwoodsmanaptnight_fight_cs_bigbytalkstofaith_26"] = { { t = 1.0, text = "Faith snaps her compact shut and crosses her arms." } },
  ["env_andersenwoodsmanaptnight_fight_cs_confrontwoody_1"] = { { t = 7.6, text = "Bigby adjusts his tie." } },
  ["env_andersenwoodsmanaptnight_fight_cs_confrontwoody_6"] = { { t = 10.5, text = "The Woodsman staggers to his feet, menacing." } },
  ["env_andersenwoodsmanaptnight_fight_cs_confrontwoody_2"] = { { t = 1.9, text = "Bigby and the Woodsman rush at each other." } },
  ["env_andersenwoodsmanaptnight_fight_cs_confrontwoody_3"] = { { t = 5.6, text = "Bigby and the Woodsman rush at each other." } },
  ["cs_gooutwoodsmanwindow"] = "Bigby and the Woodsman go through the window and crash down into the street, onto Toad's car.",

  -- env_fabletownAndersen_fight
  ["env_fabletownandersen_fight_cs_enter_5"] = { { t = 1.5, text = "In the street, Bigby lies dazed in the smashed car." }, { t = 7.1, text = "The Woodsman is sprawled at the edge of the sidewalk. Toad weeps over his car." } },
  ["env_fabletownandersen_fight_cs_enter_6"] = "Bigby tries to get up.",
  ["env_fabletownandersen_fight_cs_enter_7"] = "Bigby tries to get up.",
  ["env_fabletownandersen_fight_cs_enter_8"] = "Bigby tries to get up.",
  ["env_fabletownandersen_fight_cs_enter_10"] = { { t = 4.0, text = "The Woodsman lunges and grabs Bigby by the shirt." } },
  ["env_fabletownandersen_fight_timer_woodsmanstranglesbigby2_1"] = "The Woodsman pins Bigby against the bus shelter and strangles him!",
  ["env_fabletownandersen_fight_use_woodsmanhead_1"] = "Bigby reverses the hold and strangles the Woodsman.",
  ["env_fabletownandersen_fight_timer_woodsmanstranglesbigby3_1"] = "Bigby pushes his face away.",
  ["env_fabletownandersen_fight_cs_completestruggle3_1"] = { { t = 2.0, text = "The Woodsman bites Bigby's thumb!" } },
  ["env_fabletownandersen_fight_timer_woodsmanstranglesbigby4_1"] = "The Woodsman is still biting Bigby's thumb!",
  ["env_fabletownandersen_fight_cs_end_1"] = { { t = 0.4, text = "Suddenly, an axe sinks into the Woodsman's head." }, { t = 4.2, text = "He collapses. Behind him stands Faith: she struck the blow." } },
  ["env_fabletownandersen_fight_cs_endaltpax_1"] = { { t = 0.4, text = "Suddenly, an axe sinks into the Woodsman's head." }, { t = 4.2, text = "He collapses. Behind him stands Faith: she struck the blow." } },

  -- env_fabletownAndersen_cleanup
  ["env_fabletownandersen_cleanup_cs_enter_2"] = { { t = 0, text = "Bigby catches his breath and raises a hand to his face. Faith backs away." }, { t = 10.1, text = "The Woodsman crawls, the axe stuck in his head, then collapses." }, { t = 12.9, text = "Faith goes over to him and searches him." } },
  ["env_fabletownandersen_cleanup_cs_enter_7"] = { { t = 8.7, text = "Faith finds money on him." }, { t = 16.5, text = "She kicks him." }, { t = 24.3, text = "The Woodsman tries to grab her, then to pull out the axe." }, { t = 27.2, text = "Faith drives the axe in deeper." } },
  ["env_fabletownandersen_cleanup_cs_enter_13"] = "She keeps driving the axe in.",
  ["env_fabletownandersen_cleanup_cs_enter_10"] = { { t = 4.8, text = "The Woodsman crawls again, then collapses." }, { t = 7.5, text = "Faith turns away and walks off." } },
  ["env_fabletownandersen_cleanup_cs_enter_11"] = "Bigby pulls Faith away from the Woodsman.",

  -- fabletownAndersen_cop
  ["env_fabletownandersen_cleanup_cs_alarmoff_1_e3"] = { { t = 0.5, text = "Faith picks up her handbag." }, { t = 5.5, text = "Bigby pulls the axe out of the Woodsman's head." }, { t = 17.1, text = "He tosses the axe." }, { t = 21.1, text = "Faith tries to light a cigarette, but her lighter won't catch." } },
  ["env_fabletownandersen_cleanup_use_faithcigarette_1_e3"] = { { t = 1.7, text = "Bigby comes over. Faith's lighter still won't catch." } },
  ["fabletownandersen_cop_e3_ambient_lightcigarette_4"] = { { t = 0.7, text = "Bigby hands her the matchbook." }, { t = 4.8, text = "Faith strikes a match and lights her cigarette." } },
  ["env_fabletownandersen_cleanup_use_faithcigarette_2_2_e3"] = { { t = 2.8, text = "Bigby lights her cigarette with his lighter." } },
  ["fabletownandersen_cop_e3_ambient_lightcigarette_1"] = { { t = 7.7, text = "Faith finally lights her cigarette." } },
  ["fabletownandersen_cop_e3_ambient_lightcigarette_2"] = { { t = 5.3, text = "Faith finally lights her cigarette." } },
  ["fabletownandersen_cop_e3_ambient_lightcigarette_3"] = { { t = 2.0, text = "Faith finally lights her cigarette." } },
  ["env_fabletownandersen_cleanup_cs_cigarettelit_1_e3"] = { { t = 0, text = "Faith smokes." }, { t = 18.6, text = "She proudly shows her ribbon." } },
  ["fabletownandersen_cop_cs_cigarettelit_1_e3"] = "Faith draws on her cigarette, leaning against the wall.",
  ["fabletownandersen_cop_cs_wrapup3_9_2"] = { { t = 0, text = "Bigby turns to leave." }, { t = 9.4, text = "Faith grabs his wrist." } },
  ["fabletownandersen_cop_e3_cs_wrapup3_1"] = "Faith lets go of Bigby's wrist.",
  ["fabletownandersen_cop_cs_wrapup3_2_e3"] = { { t = 1.9, text = "Bigby takes money out of his pocket." } },
  ["fabletownandersen_cop_cs_wrapup3_3_e3"] = { { t = 2.5, text = "Faith takes the bills." } },
  ["fabletownandersen_cop_cs_wrapup4_7"] = { { t = 1.3, text = "Faith gently touches Bigby's cheek." } },
  ["fabletownandersen_cop_cs_wrapup4_4"] = "Bigby scratches his nose.",
  ["fabletownandersen_cop_cs_wrapup4_6"] = { { t = 0.9, text = "Faith touches Bigby's cheek again." } },
  ["fabletownandersen_cop_e3_cs_wrapup4_1"] = { { t = 8.5, text = "Faith steps up very close to Bigby and speaks in his ear." }, { t = 16.1, text = "She kisses him, then walks away." }, { t = 20.9, text = "She waves to him." }, { t = 42.1, text = "Alone, Bigby takes out a cigarette and lights it." } },

  -- env_openingCredits101
  ["openingcreditsfinalcut"] = { { t = 0, text = "Opening credits: the city at night, a skyline, then a train on a bridge." }, { t = 17.6, text = "The Wolf Among Us logo lights up." }, { t = 21.8, text = "Streets with neon signs." }, { t = 33.2, text = "Bigby appears in the street." } },
  -- env_fabletownWoodlandBuilding: the courtyard, Belle behind the tree, Belle leaving.
  ["env_fabletownwoodlandbuilding_cs_enter_24"] = { { t = 5.5, text = "Bigby walks up to the Woodlands, his building, smoking." }, { t = 11.3, text = "He stops and tosses his cigarette." } },
  -- Signs the player looks at (2026-11-12 pass; pictures Fables101_ar_txmesh
  -- obj_signStepGrassFabletownWoodlands_detail "STAY OFF THE GRASS!" and env_andersonStreetSignsA
  -- "Glass Slipper Shoes" with a glass slipper drawn). Said before Bigby's remark.
  ["env_fabletownwoodlandbuilding_use_grasssign_1"] = "A small sign stuck in the grass: Stay off the grass!",
  ["env_fabletownwoodlandbuilding_use_signglassslipper_1"] = "A shop sign: Glass Slipper Shoes, with a drawing of a glass high heel.",
  ["env_fabletownwoodlandbuilding_use_signglassslipper_2"] = "A shop sign: Glass Slipper Shoes, with a drawing of a glass high heel.",
  ["env_fabletownwoodlandbuilding_use_gate_1"] = "Bigby pushes the gate open and enters the courtyard, his hands in his pockets.",
  ["env_fabletownwoodlandbuilding_cs_enter_10"] = { { t = 0.6, text = "Bigby stops." }, { t = 2.9, text = "Someone is hiding behind a tree. Bigby crosses his arms." } },
  ["env_fabletownwoodlandbuilding_cs_enter_11"] = { { t = 7.0, text = "A woman steps out from behind the tree, nervous: it's Beauty. She has long wavy blond hair and wears a belted red coat." } },
  ["env_fabletownwoodlandbuilding_cs_enter_12"] = { { t = 5.6, text = "A woman steps out from behind the tree, nervous: it's Beauty. She has long wavy blond hair and wears a belted red coat." } },
  ["env_fabletownwoodlandbuilding_cs_enter_13"] = { { t = 6.6, text = "A woman steps out from behind the tree, nervous: it's Beauty. She has long wavy blond hair and wears a belted red coat." } },
  ["env_fabletownwoodlandbuilding_cs_enter_14"] = { { t = 5.5, text = "A woman steps out from behind the tree, nervous: it's Beauty." } },
  ["env_fabletownwoodlandbuilding_cs_beautyhiding_1"] = { { t = 5.6, text = "A woman steps out from behind the tree, nervous: it's Beauty." } },
  ["env_fabletownwoodlandbuilding_cs_enter_15"] = { { t = 0.5, text = "Beauty stumbles across the lawn." } },
  ["env_fabletownwoodlandbuilding_cs_beautyexit_2"] = { { t = 0.1, text = "Beauty looks at her watch." }, { t = 2.0, text = "She takes a few steps to leave, then stops." } },
  ["env_fabletownwoodlandbuilding_cs_beautyexit_8"] = { { t = 3.2, text = "Beauty opens the gate." } },
  ["env_fabletownwoodlandbuilding_cs_beautyexit_9"] = { { t = 0.0, text = "Beauty goes through the gate." }, { t = 9.5, text = "She walks off down the street." } },
  ["env_fabletownwoodlandbuilding_cs_beautyexit_10"] = { { t = 0.0, text = "Beauty goes through the gate." }, { t = 8.0, text = "She walks off down the street." } },
  ["env_fabletownwoodlandbuilding_cs_beautyexit_11"] = "Bigby climbs the steps and enters the building.",
  -- env_fabletownWoodlandBuilding: the crime scene on the steps.
  ["env_fabletownwoodlandbuilding_cs_enterfromlobby_1"] = { { t = 0.0, text = "Bigby and Snow come out of the building." }, { t = 7.3, text = "Bigby stops: on the steps, something is covered with a jacket." } },
  ["env_fabletownwoodlandbuilding_cs_revealhead_25"] = { { t = 2.0, text = "Bigby goes down the steps and crouches by the jacket." } },
  ["env_fabletownwoodlandbuilding_cs_revealhead_19"] = { { t = 9.0, text = "He lifts the jacket: underneath, a severed head. It's Faith's." }, { t = 17.5, text = "Snow comes closer." } },
  ["env_fabletownwoodlandbuilding_cs_headrevealed_7"] = { { t = 17.4, text = "Snow moves a few steps away." } },
  ["env_fabletownwoodlandbuilding_use_headmouth_1"] = { { t = 0.4, text = "Bigby pulls a ribbon from Faith's mouth." } },
  ["env_fabletownwoodlandbuilding_use_headneck_1"] = { { t = 5.6, text = "Bigby examines the severed neck." } },
  ["env_fabletownwoodlandbuilding_use_headneck_2"] = { { t = 5.4, text = "Bigby puts a hand on his chest." } },
  ["env_fabletownwoodlandbuilding_use_headback_1"] = { { t = 6.2, text = "Bigby examines the back of the head." } },
  ["env_fabletownwoodlandbuilding_use_headeyes_1"] = { { t = 2.2, text = "Bigby closes Faith's eyes." }, { t = 4.2, text = "Snow puts her hands to her mouth." } },
  ["env_fabletownwoodlandbuilding_closeup_head_exit_1"] = "Bigby rubs his eyes and stands up.",
  ["env_fabletownwoodlandbuilding_use_snow_19"] = { { t = 0.0, text = "Bigby crouches and examines the ground." } },
  ["env_fabletownwoodlandbuilding_use_woodlandsbloodtrail_3"] = { { t = 0.0, text = "Bigby crouches and touches the blood trail." }, { t = 5.7, text = "He sniffs it." } },
  ["env_fabletownwoodlandbuilding_use_dress_2"] = "Bigby crouches and examines the scrap of fabric.",
  ["env_fabletownwoodlandbuilding_use_fencepost_4"] = "Bigby touches the fence post.",
  ["env_fabletownwoodlandbuilding_use_trashcanlid_1"] = { { t = 1.4, text = "Bigby lifts the trash can lid, then puts it back." } },
  ["env_fabletownwoodlandbuilding_use_trashcanlid_2"] = "Bigby shrugs.",
  ["env_fabletownwoodlandbuilding_cs_exit_head_17"] = { { t = 4.4, text = "Bigby wraps the head in the jacket." } },
  ["env_fabletownwoodlandbuilding_cs_exit_head_23"] = { { t = 1.8, text = "Snow climbs a few steps, then turns around." } },
  -- env_fabletownWoodlandBuilding: leaving for Toad's or Lawrence's, after the business office.
  ["env_fabletownwoodlandbuilding_cs_exit_biz_office_1"] = { { t = 0.0, text = "Bigby and Snow come out into the courtyard and walk to the gate." }, { t = 18.2, text = "Bigby opens the gate." } },
  -- env_fabletownWoodlandBuilding: the end of the episode at the Woodlands.
  ["env_fabletownwoodlandbuilding_cs_finale_1"] = { { t = 0.0, text = "Bigby arrives holding the handcuffed Woodsman." }, { t = 9.0, text = "Police lights flash." }, { t = 15.8, text = "Bigby pushes him to the ground against a metal railing and cuffs him to it." } },
  ["env_fabletownwoodlandbuilding_cs_finale_2"] = { { t = 0.0, text = "Bigby arrives holding his handcuffed prisoner." }, { t = 9.0, text = "Police lights flash." }, { t = 15.5, text = "Bigby pushes him to the ground against a metal railing and cuffs him to it." } },
  ["env_fabletownwoodlandbuilding_cs_finale_3"] = { { t = 0.0, text = "In front of the Woodlands, police cars. Police officers wait, arms crossed." }, { t = 8.0, text = "Bigby walks among them." }, { t = 19.2, text = "An officer puts his hand on his gun." }, { t = 23.3, text = "Bigby ducks under the police tape." }, { t = 29.3, text = "An officer throws up." }, { t = 45.1, text = "Bigby looks down, worried." }, { t = 49.0, text = "In front of him, a severed head: Snow's." } },
  -- env_fabletownwoodlandslobby: the lobby.
  ["env_fabletownwoodlandslobby_cs_enter_1"] = { { t = 0.7, text = "Bigby pushes the door open and enters the lobby." } },
  ["env_fabletownwoodlandslobby_use_desk_1"] = "Behind the front desk, a guard is asleep.",
  ["env_fabletownwoodlandslobby_use_mailbox_1"] = { { t = 1.6, text = "Bigby opens the mailbox." } },
  -- "Observer" on the directory: 4.7 s, no line, no block (played 2026-11-11 10:39:46 and 16:54:54,
  -- silent). Picture Fables101_ar_txmesh env_fabletownWoodlandsLobbyDirectory: "BUILDING DIRECTORY,
  -- Woodland Building", rooms and names (Beast (Mr & Mrs), B. Blue, J. Horner, B. Beard, G. Rimble,
  -- K. Cole, F. Catcher, S. White...). Names as the French subtitles say them.
  ["env_fabletownwoodlandslobby_use_directory_1"] = "The building directory: the residents' names, apartment by apartment. Among them are Beast, B. Beard and S. White.",
  ["env_fabletownwoodlandslobby_use_directory_2"] = { { t = 2.5, text = "Bigby sticks his nameplate back on the building directory." } },
  ["env_fabletownwoodlandslobby_use_armor_2"] = "Bigby knocks on the suit of armor, which rings out.",
  ["env_fabletownwoodlandslobby_use_elevatorbutton_1"] = "Bigby presses the elevator button.",
  ["env_fabletownwoodlandslobby_use_elevatorinterior_4"] = { { t = 0.0, text = "Bigby steps into the elevator and presses the button." }, { t = 4.0, text = "Beast rushes down the stairs." } },
  ["env_fabletownwoodlandslobby_cs_beast_1"] = { { t = 2.4, text = "Beast holds the elevator doors open." } },
  ["env_fabletownwoodlandslobby_cs_beast_6"] = { { t = 0.7, text = "Bigby raises his hands. The elevator doors close." } },
  ["env_fabletownwoodlandslobby_cs_beast_11"] = { { t = 0.7, text = "Bigby raises his hands. The elevator doors close." } },
  ["env_fabletownwoodlandslobby_cs_beast_8"] = { { t = 4.7, text = "Beast walks away. The doors close." } },
  ["env_fabletownwoodlandslobby_cs_beast_12"] = { { t = 0.3, text = "Beast walks away." }, { t = 2.8, text = "The elevator doors close." } },
  -- env_bigbyApartment: Bigby's apartment, Colin, Snow at the door.
  ["101:env_bigbyapartment_cs_enter_5"] = { { t = 1.5, text = "Bigby gets out of the elevator and walks to his door." }, { t = 10.5, text = "He takes out his keys and unlocks the door." } },
  ["env_bigbyapartment_cs_enter_3"] = { { t = 0.0, text = "Bigby enters his apartment." }, { t = 3.0, text = "A pig, Colin, is sprawled in the armchair." }, { t = 5.5, text = "Bigby puts down his keys and leaves the phone off the hook." }, { t = 16.4, text = "He opens the window." } },
  ["env_bigbyapartment_cs_cleanedup_1a"] = "Bigby turns on the faucet and washes his face.",
  ["env_bigbyapartment_cs_cleanedup_1"] = { { t = 5.4, text = "He turns off the faucet and leans on the sink." } },
  ["env_bigbyapartment_use_refrigerator_1"] = "Bigby opens the fridge, then closes it.",
  ["env_bigbyapartment_use_icetray_1"] = { { t = 0.0, text = "Bigby opens the freezer." }, { t = 2.2, text = "He takes out the ice tray, then tosses it back in." } },
  ["env_bigbyapartment_use_fan_1"] = "Bigby turns on the fan.",
  ["env_bigbyapartment_use_folder_1"] = { { t = 1.0, text = "Bigby opens a folder and leafs through it." } },
  ["env_bigbyapartment_use_colin_4"] = "Bigby shakes Colin awake.",
  ["env_bigbyapartment_cs_colin_convo_open_18"] = { { t = 0.0, text = "Colin struggles down from the armchair." }, { t = 9.2, text = "Bigby sits in the armchair. Colin flops onto the floor." } },
  ["env_bigbyapartment_cs_colin_convo_open_6"] = { { t = 8.0, text = "Bigby lights a cigarette." }, { t = 12.8, text = "He gives one to Colin and lights it for him." } },
  ["env_bigbyapartment_cs_colin_convo_open_19"] = { { t = 0.0, text = "Colin gets up and follows Bigby." }, { t = 2.3, text = "Bigby pours himself a drink." }, { t = 10.4, text = "He takes a sip." } },
  ["env_bigbyapartment_colin_convo_part2_1"] = { { t = 10.0, text = "Bigby opens a folder." } },
  ["env_bigbyapartment_colin_convo_part2_2"] = { { t = 1.1, text = "Bigby takes a sip." } },
  ["env_bigbyapartment_colin_convo_part4_17"] = { { t = 3.5, text = "Bigby sits in the armchair." }, { t = 10.5, text = "Colin lies down on the floor." } },
  ["env_bigbyapartment_colin_convo_end_1"] = { { t = 6.6, text = "Bigby gives Colin a drink." }, { t = 12.0, text = "Colin drinks noisily." } },
  ["env_bigbyapartment_colin_convo_part5_14"] = { { t = 2.2, text = "Colin gets up and walks away." } },
  ["env_bigbyapartment_colin_convo_part5_13"] = { { t = 0.0, text = "Bigby falls asleep in the armchair." }, { t = 10.3, text = "Someone knocks at the door." }, { t = 12.5, text = "Bigby wakes up." } },
  ["env_bigbyapartment_colin_convo_part6_1"] = { { t = 3.5, text = "Bigby opens the door: it's Snow. She has black hair tied in a low bun, a beige suit jacket with a blue collar decorated with snowflakes, and a gray-blue pencil skirt." } },
  ["env_bigbyapartment_cs_hallwaywalkandtalk_1"] = { { t = 3.8, text = "Bigby and Snow leave the apartment and walk down the hallway." } },
  ["env_bigbyapartment_cs_hallwaywalkandtalk_6"] = { { t = 5.5, text = "Cryer, the man they pass in the hallway, smiles at them." }, { t = 15.8, text = "Bigby calls the elevator." }, { t = 23.0, text = "They step into the elevator." } },
  -- env_businessOffice: the queue, Crane, Bufkin, the books, the Magic Mirror, Toad's call.
  ["env_businessoffice_cs_timeframe1_11"] = { { t = 2.2, text = "People are waiting in line in front of a door. One of them steps toward Bigby." } },
  ["env_businessoffice_cs_timeframe1_16"] = "Bigby pushes the door open and goes in.",
  ["env_businessoffice_cs_craneenters_21"] = { { t = 1.0, text = "In the office, Crane faces Snow, furious. He is a thin, balding old man with gray sideburns, small round glasses, a purple suit and a black bow tie." }, { t = 7.2, text = "Snow jumps." }, { t = 19.1, text = "Bigby walks up to them." } },
  ["env_businessoffice_cs_craneenters_24"] = { { t = 4.8, text = "Crane adjusts his glasses." } },
  ["env_businessoffice_cs_craneenters_26"] = { { t = 2.7, text = "Crane adjusts his glasses." } },
  ["env_businessoffice_cs_craneenters_27"] = { { t = 2.5, text = "Crane goes to sit down." } },
  ["env_businessoffice_cs_timeframe2_8"] = "Snow sits at Crane's desk.",
  ["env_businessoffice_crane_main_30_alt"] = { { t = 20.8, text = "Snow stands up." }, { t = 23.6, text = "Crane stands up too." } },
  ["env_businessoffice_crane_main_46"] = { { t = 1.0, text = "Crane turns on his heel." } },
  ["env_businessoffice_crane_main_31"] = { { t = 0.3, text = "Snow puts her hand on Bigby's shoulder." }, { t = 7.5, text = "Crane leaves the room." }, { t = 15.9, text = "Bigby takes out a cigarette." } },
  ["env_businessoffice_crane_main_45"] = { { t = 1.2, text = "Crane leaves the room." }, { t = 7.5, text = "Bigby takes out a cigarette." } },
  ["env_businessoffice_crane_main_50"] = { { t = 1.2, text = "Crane leaves the room." }, { t = 6.0, text = "Bigby takes out a cigarette." } },
  ["env_businessoffice_crane_main_49"] = "Bigby takes out a cigarette.",
  ["env_businessoffice_crane_main_41"] = { { t = 0.0, text = "Bigby lights his cigarette." } },
  ["env_businessoffice_cs_beginbooks_1"] = { { t = 6.0, text = "Bufkin flies in: a monkey with green fur and green feathered wings." }, { t = 9.5, text = "He lands on the desk, drunk." }, { t = 13.8, text = "He drinks clumsily from a bottle of liquor." }, { t = 30.1, text = "Snow snatches the bottle." } },
  ["env_businessoffice_searching_the_books_1"] = { { t = 10.0, text = "Bufkin flies off to fetch books." } },
  ["env_businessoffice_cs_beginbooks_3"] = { { t = 13.2, text = "Snow picks up the phone." } },
  ["env_businessoffice_use_officedoor_1"] = "Bigby opens the door for Snow.",
  ["env_businessoffice_use_flyingship_1"] = { { t = 1.0, text = "A model of a flying ship starts to spin." } },
  ["101:env_businessoffice_use_lamp_1"] = "Bigby rubs the lamp.",
  -- The card each chore animates (choretimes agents: obj_cardtarotstrength, obj_cardtarottower,
  -- obj_cardtarottenswords) and its picture (Fables101_ar_txmesh obj_cardTarot*_text), 2026-11-12.
  -- Strength: Bigby's line names it ("La Force..."), so only the picture is said.
  ["env_businessoffice_use_tarot_deck_2"] = { { t = 1.0, text = "Bigby turns over a tarot card: a kneeling woman embraces a big black wolf." } },
  ["env_businessoffice_use_tarot_deck_3"] = { { t = 0.7, text = "Bigby turns over a tarot card: The Tower. At the foot of a tall tower lies a black-haired man, bleeding. At the very top, another man looks down, horrified." } },
  ["env_businessoffice_use_tarot_deck_4"] = { { t = 1.0, text = "Bigby turns over a tarot card: the Ten of Swords. A man lies face down, his back pierced by ten swords." }, { t = 7.6, text = "He puts it away." } },
  ["env_businessoffice_cam_closeup_smallbook_enter_1"] = { { t = 0.8, text = "Bigby opens the book." } },
  ["env_businessoffice_cam_closeup_smallbook_exit_1"] = { { t = 1.0, text = "He closes the book." } },
  ["env_businessoffice_use_turnleft_1"] = "He turns the page.",
  ["env_businessoffice_use_turnleft_2"] = "He turns the page.",
  ["env_businessoffice_use_turnleft_3"] = "He turns the page.",
  ["env_businessoffice_use_turnright_1"] = "He turns the page.",
  ["env_businessoffice_use_turnright_2"] = "He turns the page.",
  ["env_businessoffice_use_turnright_3"] = "He turns the page.",
  ["env_businessoffice_bufkin_returns_1"] = { { t = 0.5, text = "Bufkin flies back, loaded with books." }, { t = 5.2, text = "The books fall one after another, and Bufkin crashes to the floor." }, { t = 7.6, text = "Snow jumps." }, { t = 14.0, text = "Snow hangs up the phone." }, { t = 18.6, text = "Bufkin, tipsy, lands on the desk." } },
  ["env_businessoffice_interactivebook_2_1"] = { { t = 5.6, text = "Bufkin flutters over." } },
  ["env_businessoffice_cs_donkeyskin_8"] = { { t = 0.0, text = "Bigby leans over the book and points at a symbol." }, { t = 10.9, text = "Bufkin flies off." } },
  ["env_businessoffice_cs_donkeyskin_7"] = { { t = 9.6, text = "Bufkin bursts out laughing." }, { t = 65.2, text = "Bufkin stamps the page." } },
  ["env_businessoffice_the_husband_7"] = { { t = 14.0, text = "Bigby runs his hands over his face." } },
  ["env_businessoffice_the_husband_1"] = "Bigby shrugs.",
  ["101:env_businessoffice_use_magicmirror_4"] = { { t = 3.2, text = "A face appears in the mirror: it's the Magic Mirror." } },
  ["env_businessoffice_use_magicmirror_5"] = { { t = 2.6, text = "The Mirror's face appears." } },
  ["101:env_businessoffice_use_magicmirror_7"] = { { t = 3.7, text = "The mirror shows the Woodsman staggering down the street." } },
  -- Visions from the game's own pictures (Fables101 obj_magicMirrorPrince / obj_magicMirrorFaithFatherHand,
  -- shown on obj_faithapartmentinteriorflat in these chores); the mirror's sound at 3.2-3.3 s.
  -- _13 exists in episode 5 too with another vision: episode-1-only key.
  ["101:env_businessoffice_use_magicmirror_13"] = { { t = 3.2, text = "The mirror shows Lawrence slumped in an armchair. At his feet, a bottle and a red puddle." } },
  ["env_businessoffice_use_magicmirror_26"] = { { t = 3.1, text = "The mirror shows a skeleton's hand ringed with gold, in the grass, among arrows." } },
  ["101:env_businessoffice_use_magicmirror_8"] = { { t = 1.4, text = "The mirror shows the Woodsman throwing up." } },
  ["101:env_businessoffice_use_magicmirror_10"] = { { t = 12.5, text = "Bigby shakes his fist at the mirror." } },
  ["101:env_businessoffice_use_magicmirror_15"] = { { t = 2.6, text = "The mirror shows Bufkin drinking from the bottle." }, { t = 6.0, text = "He jumps." } },
  ["101:env_businessoffice_use_magicmirror_20"] = { { t = 2.7, text = "The mirror shows Bufkin scratching his side." } },
  ["101:env_businessoffice_use_magicmirror_18"] = { { t = 6.3, text = "The Mirror's face disappears." } },
  ["101:env_businessoffice_use_magicmirror_19"] = { { t = 0.3, text = "Bigby takes a tarot card out of his pocket." }, { t = 1.6, text = "The Mirror's face appears." }, { t = 15.0, text = "The face disappears." } },
  ["101:env_businessoffice_use_magicmirror_17"] = { { t = 6.2, text = "The Mirror's face disappears." } },
  ["env_businessoffice_cs_toadcalls_5"] = { { t = 13.4, text = "Snow holds out the receiver to Bigby, who takes it." } },
  -- env_andersenWoodsmanApt
  ["env_andersenwoodsmanapt_cs_enter_7"] = { { t = 0.0, text = "In broad daylight, in front of Toad's building." }, { t = 4.8, text = "Bigby and Snow walk up. A car drives by in the street." } },
  ["env_andersenwoodsmanapt_cs_dumsilhouette_2"] = "A figure stands at an upstairs window.",
  ["env_andersenwoodsmanapt_cs_dumsilhouette_3"] = "A figure stands at an upstairs window.",
  ["env_andersenwoodsmanapt_cs_dumsilhouette_4"] = "A figure stands at an upstairs window.",
  ["env_andersenwoodsmanapt_cs_enter_5"] = "At the window, the figure starts, turns around and runs off.",
  ["env_andersenwoodsmanapt_cs_enter_4"] = { { t = 1.6, text = "Bigby pushes open the building's door and runs up the stairs." }, { t = 6.6, text = "At the top, he stops and looks around." } },
  ["env_andersenwoodsmanapt_cs_enter_3"] = { { t = 0.0, text = "Bigby comes back down the stairs." }, { t = 4.3, text = "He spreads his arms." } },
  ["env_andersenwoodsmanapt_cs_enter_6"] = { { t = 10.1, text = "Bigby pushes open the building's door, and Snow follows him." } },
  ["env_andersenwoodsmanapt_use_brokenwall_1"] = "Bigby leans toward the smashed wall.",
  ["env_andersenwoodsmanapt_use_brokenbookshelf_1"] = "Bigby looks at the broken bookshelf.",
  ["env_andersenwoodsmanapt_use_brokensconce_1"] = "Bigby looks at the broken wall sconce.",
  ["env_andersenwoodsmanapt_use_flippedcouch_1"] = "Bigby looks at the overturned couch.",
  ["env_andersenwoodsmanapt_use_crackedwall_1"] = "Bigby looks at the cracked wall.",
  ["env_andersenwoodsmanapt_use_brokensink_1"] = "Bigby looks at the broken sink.",
  ["env_andersenwoodsmanapt_use_brokensink_3"] = "Bigby looks at the broken sink.",
  ["env_andersenwoodsmanapt_use_brokensink_4"] = "Bigby looks at the broken sink.",
  ["env_andersenwoodsmanapt_cs_snowjoinsyou_1"] = { { t = 5.0, text = "Snow holds Bigby back with one hand." } },
  ["env_andersenwoodsmanapt_cs_entertoads_22"] = { { t = 0.0, text = "Bigby pushes open the door of Toad's apartment." }, { t = 4.4, text = "TJ limps away. Toad comes toward them, and Snow closes the door." } },
  ["env_andersenwoodsmanapt_cs_entertoads_12"] = { { t = 0.0, text = "Bigby pushes open the door of Toad's apartment. TJ, sitting on the floor, is crying." }, { t = 7.3, text = "Snow comes in too and closes the door." }, { t = 13.9, text = "TJ gets up." } },
  ["env_andersenwoodsmanapt_cs_entertoads_6"] = { { t = 4.2, text = "Snow goes over to TJ and crouches beside him." } },
  ["env_andersenwoodsmanapt_cs_entertoads_7"] = { { t = 14.0, text = "Toad gestures with his hand and moves a few steps away." } },
  ["env_andersenwoodsmanapt_cs_entertoads_10"] = { { t = 5.2, text = "Toad gestures with his hand and moves a few steps away." } },
  ["env_andersenwoodsmanapt_cs_entertoads_16"] = { { t = 6.4, text = "Toad gestures with his hand and moves a few steps away." } },
  ["env_andersenwoodsmanapt_cs_entertoads_18"] = { { t = 0.0, text = "Snow crouches beside TJ." }, { t = 21.2, text = "TJ limps toward his bedroom. Snow holds the door for him." }, { t = 33.0, text = "Snow goes in too, and the door closes." } },
  ["env_andersenwoodsmanapt_cs_entertoads_24"] = { { t = 0.0, text = "Snow knocks softly on a door." }, { t = 21.0, text = "She pushes the door open and goes in." } },
  ["env_andersenwoodsmanaptday_bigbymoveupstairs"] = "Bigby climbs a few steps.",
  ["env_andersenwoodsmanaptday_bigbymovedownstairs"] = "Bigby goes down a few steps.",
  ["env_andersenwoodsmanapt_use_busteddoor_11"] = "Bigby runs his hand over the door frame, near the lock.",
  ["env_andersenwoodsmanapt_use_busteddoor_13"] = "Bigby examines the door frame, near the lock.",
  ["env_andersenwoodsmanapt_use_busteddoor_14"] = { { t = 3.4, text = "Bigby runs his hand over the door frame, near the lock." } },
  ["env_andersenwoodsmanapt_use_busteddoor_15"] = "Bigby examines the door frame, near the lock.",
  ["env_andersenwoodsmanapt_use_busteddoor_4"] = { { t = 1.5, text = "Bigby examines the door frame." } },
  ["env_andersenwoodsmanapt_use_lampmark_2"] = "Bigby runs his fingers over the table.",
  ["env_andersenwoodsmanapt_use_lampmark_3"] = "Bigby runs his fingers over the table.",
  ["env_andersenwoodsmanapt_use_lampmark_4"] = "Bigby runs his fingers over the table.",
  ["env_andersenwoodsmanapt_use_lampmark_5"] = "Bigby runs his fingers over the table.",
  ["env_andersenwoodsmanapt_use_lampmark_6"] = "Bigby runs his fingers over the table.",
  ["env_andersenwoodsmanapt_use_lampmark_7"] = "Bigby runs his fingers over the table.",
  ["env_andersenwoodsmanapt_use_lampmark_9"] = "Bigby runs his fingers over the table.",
  ["env_andersenwoodsmanapt_use_brokenlamp_2"] = "Bigby crouches by the broken lamp.",
  ["env_andersenwoodsmanapt_use_brokenlamp_3"] = "Bigby crouches by the broken lamp.",
  ["env_andersenwoodsmanapt_use_brokenlamp_4"] = "Bigby crouches by the broken lamp.",
  ["env_andersenwoodsmanapt_use_brokenlamp_5"] = "Bigby crouches by the broken lamp and feels the floor.",
  ["env_andersenwoodsmanapt_use_brokenlamp_6"] = "Bigby crouches by the broken lamp.",
  ["env_andersenwoodsmanapt_use_brokenlamp_7"] = "Bigby crouches by the broken lamp.",
  ["env_andersenwoodsmanapt_bigbysniffsbloodstain"] = "Bigby touches the bloodstain on the wall, then sniffs.",
  ["bg_toadapartment_poker_enter"] = "Bigby crouches and picks up the poker.",
  ["env_andersenwoodsmanapt_use_bloodspatter_19"] = { { t = 3.5, text = "Bigby crouches and picks up the poker." } },
  ["env_andersenwoodsmanapt_cs_bloodquestion_8"] = { { t = 1.0, text = "Bigby throws the poker on the floor." } },
  ["env_andersenwoodsmanapt_use_poker_16"] = { { t = 1.4, text = "Bigby throws the poker on the floor." } },
  -- "Observer" on the closed window (player, 2026-11-11: 9 s with nothing said). No line; Bigby's
  -- sarcastic idle and face scratch at 4.5-4.7 s; the building's exterior agents are in the chore.
  ["env_andersenwoodsmanapt_use_window_4"] = { { t = 0.3, text = "Bigby looks out the window." }, { t = 4.6, text = "He scratches his face." } },
  -- After the broken lamp: Bigby crouched (idle_bigbyCrouch from 0 s), bigbyCrouch_toBigby at 3.6 s.
  ["env_andersenwoodsmanapt_use_brokenlamp_21"] = { { t = 3.5, text = "Bigby stands up." } },
  ["env_andersenwoodsmanapt_use_window_2"] = "Bigby opens the window.",
  ["env_andersenwoodsmanapt_use_window_3"] = "Bigby leans toward the window.",
  ["env_andersenwoodsmanapt_use_snowdoor_4"] = { { t = 6.6, text = "Snow closes the door." } },
  ["env_andersenwoodsmanapt_use_toad_8"] = { { t = 7.3, text = "Bigby advances on Toad, menacing." } },
  ["env_andersenwoodsmanapt_use_toad_9"] = "Bigby advances on Toad, menacing.",
  ["env_andersenwoodsmanapt_cs_questions_9"] = { { t = 1.0, text = "Bigby advances on Toad and growls, menacing." } },
  ["env_andersenwoodsmanapt_cs_questions_13"] = "Bigby advances on Toad and growls, menacing.",
  ["env_andersenwoodsmanapt_cs_questions_11"] = { { t = 5.2, text = "Bigby grabs Toad and shakes him violently." } },
  ["env_andersenwoodsmanapt_cs_questions_10"] = { { t = 0.0, text = "Bigby slaps Toad." }, { t = 6.6, text = "He slaps him again." } },
  ["env_andersenwoodsmanapt_cs_badcopending_8"] = { { t = 0.0, text = "Bigby stands up. Toad touches his head." }, { t = 3.4, text = "TJ limps over to his father, and Toad hugs him." } },
  ["env_andersenwoodsmanapt_cs_badcopending_1"] = "Toad, sitting, touches his head: he's bleeding.",
  ["env_andersenwoodsmanapt_cs_badcopending_7"] = { { t = 7.4, text = "Toad takes off his hat: he has a head wound." } },
  ["env_andersenwoodsmanapt_cs_goodcopending_1"] = { { t = 0.0, text = "Snow and TJ come back from the bedroom." }, { t = 6.1, text = "Toad hugs TJ." }, { t = 12.4, text = "Toad touches his head." }, { t = 19.0, text = "He takes off his hat: he has a head wound." } },
  ["env_andersenwoodsmanapt_cs_generalending_12"] = { { t = 1.1, text = "Toad sits down. Snow crouches beside him and hands him a handkerchief." } },
  ["env_andersenwoodsmanapt_cs_generalending_15"] = { { t = 0.7, text = "TJ limps a few steps." } },
  ["env_andersenwoodsmanapt_cs_findletterincoat_1"] = { { t = 39.0, text = "TJ heads toward the fireplace." }, { t = 45.5, text = "He tries to reach the fur coat in the fireplace, but can't." }, { t = 47.5, text = "Snow crouches and pulls the coat out of the fireplace. Soot falls." } },
  ["env_andersenwoodsmanapt_use_envelope_1"] = "Bigby searches the coat and finds something in it.",
  ["env_andersenwoodsmanapt_cs_abouttheletter_2"] = { { t = 1.0, text = "Bigby stands up. Toad comes down the steps and walks over." } },
  ["env_andersenwoodsmanapt_cs_abouttheletter_6"] = "Bigby opens the envelope and takes out a piece of paper.",
  ["env_andersenwoodsmanapt_cs_abouttheletter_5"] = "Bigby puts the envelope away.",
  ["env_andersenwoodsmanapt_cs_abouttheletter_8"] = { { t = 1.0, text = "Bigby puts the envelope away." } },
  ["env_andersenwoodsmanapt_cs_abouttheletter_9"] = { { t = 1.1, text = "Bigby puts the envelope away." } },
  ["env_andersenwoodsmanapt_cs_abouttheletter_7"] = { { t = 0.8, text = "Bigby puts the envelope away." } },
  ["env_andersenwoodsmanapt_cs_abouttheletter_12"] = { { t = 4.4, text = "Toad goes to sit down." }, { t = 13.0, text = "Snow crouches in front of TJ and strokes his head." } },
  ["env_andersenwoodsmanapt_cs_abouttheletter_13"] = "Toad walks Bigby and Snow to the door.",
  ["env_andersenwoodsmanapt_cs_abouttheletter_14"] = "Toad walks Bigby and Snow to the door.",
  ["env_andersenwoodsmanapt_cs_abouttheletter_15"] = { { t = 0.0, text = "Bigby and Snow go out, and the door closes." }, { t = 3.0, text = "Toad strokes TJ's head." } },
  ["env_andersenwoodsmanapt_cs_finalending_1"] = { { t = 0.0, text = "Bigby and Snow come out of the building and go down the steps." }, { t = 4.8, text = "Bigby lights a cigarette with his lighter." } },
  ["env_andersenwoodsmanapt_cs_finalending_4"] = { { t = 6.9, text = "Snow sets off, and Bigby follows her." } },
  ["env_andersenwoodsmanapt_cs_finalending_5"] = { { t = 20.3, text = "Snow sets off, and Bigby follows her." } },
  -- env_trollBar
  -- Camera shots on a thing, no line, no movement (2026-11-12 pass over "nothing telling" uses),
  -- written from the thing's picture: Fables101_ar_txmesh env_dispensorSmokesABarTripTrap,
  -- obj_chalkboardDartsBarTripTrap_text (white text on alpha: GR, H, WD, tally marks under each),
  -- env_polaroidsABarTripTrap (six patrons; one bald with a long beard and a checked shirt, the man
  -- Bigby asks Holly about in use_pictures_2; "BANNED" under another).
  ["env_trollbar_use_cigarettemachine_1"] = "A coin-operated cigarette machine, covered with ads for cigarette brands.",
  ["env_trollbar_use_chalkboard_1"] = "A blackboard next to the dartboard: the scores of a darts game, in chalk. Three names, GR, H and WD, with tally marks under each.",
  ["env_trollbar_use_pictures_1"] = "On the wall, instant photos of the bar's customers. In one, a bald man with a long beard, in a plaid shirt. Under another, someone has written BANNED.",
  ["env_trollbar_use_pictures_4"] = "The photos of the bar's customers, on the wall.",
  ["env_trollbar_use_pictures_5"] = "The photos of the bar's customers, on the wall.",
  ["env_trollbar_use_cigarettemachine_2"] = "Bigby takes a bill out of his pocket.",
  ["env_trollbar_use_cigarettemachine_3"] = "Bigby digs in his pocket. Coins jingle.",
  ["env_trollbar_use_barstool_1"] = "Bigby sits at the bar, right next to Gren.",
  ["env_trollbar_use_chalkboard_2"] = { { t = 4.0, text = "Bigby erases the darts game from the board." } },
  ["env_trollbar_use_chalkboard_5"] = "Bigby takes a matchbook.",
  ["env_trollbar_cs_enter_1"] = { { t = 6.7, text = "Bigby pushes open the door of a bar, the Trip Trap, and goes in. A man is sitting at the bar." }, { t = 12.0, text = "Bigby walks slowly into the room." }, { t = 18.7, text = "A woman lifts the bar flap and steps forward." } },
  ["env_trollbar_use_holly_1"] = { { t = 1.3, text = "Bigby walks up to the bar and leans on it." } },
  ["env_trollbar_use_holly_3"] = { { t = 4.8, text = "Holly steps forward and leans on the bar." } },
  ["env_trollbar_use_barstool_6"] = "Holly comes over and slaps her hands down on the bar.",
  ["env_trollbar_cs_monsterfight_1"] = { { t = 1.8, text = "A glass slams down on the bar. Gren gets up and walks toward Bigby." }, { t = 4.2, text = "The Woodsman steps in between." } },
  ["env_trollbar_cs_monsterfight_3"] = { { t = 1.7, text = "A glass slams down on the bar. Gren gets up and walks toward Bigby." }, { t = 4.2, text = "The Woodsman steps in between." } },
  ["env_trollbar_cs_monsterfight_13"] = { { t = 0.0, text = "Bigby hits Gren, who crashes onto a stool and breaks it." }, { t = 1.9, text = "Gren starts to get up." } },
  ["env_trollbar_cs_monsterfight_22"] = { { t = 5.6, text = "Bigby stands up too and faces him." } },
  ["env_trollbar_cs_exit_17"] = "Grendel lies on the pool table, knocked out.",
  ["env_trollbar_cs_exit_18"] = "Grendel collapses, his arm half torn off.",
  ["env_trollbar_cs_exit_1"] = { { t = 1.2, text = "Holly raises her hands, frightened." }, { t = 10.5, text = "Bigby heads for the bar." }, { t = 20.0, text = "Holly sets a glass in front of him. With the back of his hand, Bigby sends it smashing." }, { t = 28.5, text = "Holly fills another glass." }, { t = 33.8, text = "Bigby downs it in one gulp." } },
  ["env_trollbar_cs_exit_2"] = { { t = 3.4, text = "Holly goes to pour him another." } },
  ["env_trollbar_cs_exit_3"] = "Bigby slaps money down on the bar.",
  ["env_trollbar_cs_exit_4"] = "Bigby reaches into his pocket.",
  ["env_trollbar_cs_exit_7"] = "While Bigby drinks, the Woodsman tiptoes back.",
  ["env_trollbar_cs_woodsmanstory_1"] = "Bigby sits down next to the Woodsman.",
  ["env_trollbar_cs_endofwoody_12"] = { { t = 18.0, text = "Next to them, Gren knocks back a drink." } },
  ["env_trollbar_cs_endofwoody_2_3"] = "Bigby hits the Woodsman hard. A glass shatters and blood spurts.",
  ["env_trollbar_use_barstool_15"] = { { t = 3.1, text = "Gren takes a sip and slams his glass down." } },
  ["env_trollbar_timer_ripoffarm_1"] = "Grendel groans, beaten.",
  ["env_trollbar_ambient_armripevent1_1"] = "Blood spurts!",
  ["env_trollbar_ambient_armripevent3_1"] = "The shoulder cracks!",
  ["env_trollbar_cs_beginarmpulloff_1"] = "Bigby pulls on his arm!",
  ["env_trollbar_ambient_armripevent2_1"] = "The flesh tears!",
  ["env_trollbar_cs_exit_14"] = { { t = 0.0, text = "Bigby charges Dee, who goes sprawling. Bigby subdues him." }, { t = 4.5, text = "Meanwhile, the Woodsman escapes through the restroom door." }, { t = 13.0, text = "Bigby leads Dee away, handcuffed." } },
  ["env_trollbar_cs_exit_15"] = { { t = 0.0, text = "Bigby charges the Woodsman and catches him at the restroom door." }, { t = 6.0, text = "Meanwhile, Dee escapes through the door." }, { t = 10.2, text = "Bigby leads the Woodsman away, handcuffed." } },
  ["env_trollbar_use_matchbook_1"] = { { t = 0.2, text = "Bigby takes one of the bar's matchbooks." }, { t = 12.7, text = "He puts it back." } },
  ["env_trollbar_cs_endofwoody_2"] = "Bigby hits the Woodsman hard. A glass shatters and blood spurts.",
  ["env_trollbar_cs_finishrippingoffarm_1"] = "Bigby tears off Grendel's arm!",
  ["env_trollbar_cs_finishrippingoffarm_2"] = { { t = 0.0, text = "Grendel lies on the floor. Bigby holds the torn-off arm." }, { t = 6.7, text = "He throws the arm down, and it lands with a thud." } },
  ["env_trollbar_cs_exit_13"] = { { t = 0.0, text = "The bar door opens and a man comes in." }, { t = 6.4, text = "Dee stops short, a lollipop in his hand." }, { t = 16.9, text = "Bigby turns and goes toward him." }, { t = 21.7, text = "The Woodsman spins around and runs toward the restroom." }, { t = 26.2, text = "Dee runs off the other way." } },
  ["env_trollbar_cs_flush_10"] = { { t = 0.0, text = "In the restroom, someone flushes the toilet." }, { t = 5.5, text = "He washes his hands, whistling." }, { t = 16.2, text = "The Woodsman comes out of the restroom." }, { t = 35.4, text = "The Woodsman goes to sit at the bar." } },
  ["env_trollbar_cs_flush_5"] = { { t = 4.5, text = "The Woodsman takes a long drink." } },
  ["env_trollbar_cs_flush_11"] = { { t = 5.5, text = "Bigby tries to get up, but Gren holds him back with one hand." } },
  ["env_trollbar_cs_flush_17"] = "Gren lets go of Bigby, who gets up and goes over to the Woodsman.",
  ["env_trollbar_cs_monsterfight_15"] = { { t = 0.7, text = "Gren transforms: his human appearance fades and gives way to a monster." }, { t = 4.8, text = "The monster straightens up." }, { t = 8.8, text = "He cracks his knuckles and walks slowly toward Bigby, with heavy steps." }, { t = 16.9, text = "Holly transforms too, into a troll." }, { t = 22.2, text = "Grendel leaps at Bigby." } },
  -- env_trollBar_fight
  ["env_trollbar_fight_fail_pooltable_1"] = "The pool table slams into Bigby and pins him.",
  ["env_trollbar_fight_timer_dodgechair_1"] = { { t = 0.0, text = "Grendel backhands Bigby!" }, { t = 3.8, text = "Grendel throws a chair!" } },
  ["env_trollbar_fight_fail_dodgechair1_1"] = "The chair hits Bigby.",
  ["env_trollbar_fight_fail_dodgechair2_1"] = "A table slams into Bigby.",
  ["env_trollbar_fight_timer_getcoatrack_1"] = "Grendel rips out the phone booth!",
  ["env_trollbar_fight_timer_liftedtowardsfan_1"] = "Bigby pinned to the ceiling, near the fan!",
  ["env_trollbar_fight_timer_hoponpop_1"] = "Bigby and Grendel get up!",
  ["env_trollbar_fight_cs_hoponpopdeath_1"] = "Bigby misses his jump. Grendel pummels him.",
  ["env_trollbar_fight_timer_bigbyridesgrendel_1"] = "Bigby jumps on his back!",
  ["env_trollbar_fight_fail_brokencuestick_1"] = "Bigby misses his strike. Grendel pummels him.",
  ["env_trollbar_fight_timer_grabbrokencuestick_1"] = "Bigby thrown onto the pool cues!",
  ["env_trollbar_fight_use_grendelknee_1"] = "Bigby breaks his knee with a kick.",
  ["env_trollbar_fight_timer_kickgrendelinknee_1"] = "Bigby skewers him with the broken cue!",
  ["env_trollbar_fight_use_fan_1"] = { { t = 0.0, text = "Bigby smashes the fan onto Grendel." }, { t = 2.4, text = "Grendel pins him to the floor." } },
  ["env_trollbar_fight_timer_dodgepooltable_1"] = { { t = 0.8, text = "Grendel throws Bigby across the room!" }, { t = 9.4, text = "The pool table hurtles at Bigby!" } },
  ["env_trollbar_fight_timer_postragdoll_1"] = "Grendel charges!",
  ["env_trollbar_fight_use_punchgrendelonpooltable_1"] = "On the pool table, Bigby punches Grendel.",
  ["env_trollbar_fight_timer_bigbysmackeddowntobar_1"] = "Grendel slams Bigby onto the bar!",
  ["env_trollbar_fight_timer_bigbysmackeddowntobar_4"] = "Grendel lifts him toward the ceiling!",
  ["env_trollbar_fight_use_beerglass_1"] = { { t = 0.0, text = "Bigby reaches for a beer mug, but Holly stops him." }, { t = 1.6, text = "Grendel grabs him and lifts him toward the ceiling." } },
  ["env_trollbar_fight_cs_ragdoll_1"] = { { t = 1.9, text = "Grendel flings Bigby around like a rag doll." }, { t = 4.9, text = "A ceiling lamp shatters." }, { t = 11.2, text = "Grendel drags Bigby across the floor." }, { t = 16.9, text = "Bigby half turns into a wolf. His claws dig into the floor and stop Grendel." }, { t = 25.6, text = "Grendel grabs him and throws him against the wall." } },
  ["env_trollbar_fight_use_punchgrendelafterragdoll_1"] = "Bigby stops him with a punch. Grendel collapses.",
  ["env_trollbar_fight_use_grendelarmscar_1"] = { { t = 0.5, text = "Bigby hits Grendel on the scar on his arm." }, { t = 1.9, text = "A wall shatters." } },
  ["env_trollbar_fight_use_initialfacestab_1"] = "Bigby slashes his throat.",
  ["env_trollbar_fight_timer_stabgrendelwithcuestick_1"] = "Bigby grabs a broken cue!",
  ["env_trollbar_fight_use_coatrackwithgrendelface_1"] = { { t = 0.0, text = "Bigby grabs a coat rack and drives it into Grendel's face." }, { t = 1.9, text = "Bigby staggers back and hits a shelf." }, { t = 4.5, text = "Grendel pulls the coat rack from his face and throws it away." } },
  ["env_trollbar_fight_timer_grendelmovesbigbytowardsdartboard_1"] = "Grendel drives Bigby toward the wall!",
  ["env_trollbar_fight_timer_bigbyridesgrendel_2"] = "Clinging to his back, Bigby strikes!",
  ["env_trollbar_fight_use_stabgrendeleyes_2"] = "Bigby slashes his eye.",
  ["env_trollbar_fight_timer_buttonmashafterstabbing_1"] = "Grendel is down!",
  ["env_trollbar_fight_use_gutkick_1"] = "Bigby kicks him in the gut.",
  ["env_trollbar_fight_cs_completestabbingbuttonmash_1"] = { { t = 1.9, text = "Grendel gets up and charges Bigby." } },
  ["env_trollbar_fight_fail_armscar_1"] = "Grendel slams Bigby against the bar, which breaks.",
  -- env_faithApartment
  ["env_faithapartment_cs_enter_3"] = "Bigby and Snow arrive at Lawrence's place.",
  ["env_faithapartment_closeup_door_enter_2"] = "Bigby and Snow climb the few steps to the door.",
  ["env_faithapartment_approach_door_1"] = "Bigby and Snow go back up the steps to the door.",
  ["env_faithapartment_closeup_door_exit_1"] = "Bigby goes back down the steps.",
  ["env_faithapartment_use_door_tf2_1"] = { { t = 0.6, text = "Bigby turns the handle: the door is locked." } },
  ["env_faithapartment_use_door_tf2_2"] = { { t = 0.8, text = "Bigby knocks on the door." } },
  ["env_faithapartment_use_window_tf2_1"] = "Bigby looks through the window. Inside, a man sits motionless.",
  ["env_faithapartment_use_window_tf2_6"] = { { t = 0.0, text = "A police car drives by in the street." }, { t = 3.4, text = "Bigby opens the window." } },
  ["env_faithapartment_cs_insidefaithsapt_4"] = { { t = 0.0, text = "Bigby climbs over the windowsill and slips inside." }, { t = 4.1, text = "He helps Snow through after him." } },
  ["env_faithapartment_cs_crawlthroughwindow_1"] = { { t = 1.4, text = "In an armchair, a man is slumped, motionless, wounded in the chest. Snow covers her nose." }, { t = 4.8, text = "A fan is turning." }, { t = 17.4, text = "Snow comes closer and puts her hands to her mouth." } },
  ["env_faithapartment_use_window_tf3_1"] = { { t = 0.6, text = "Bigby looks through the window. Inside, a pool of blood spreads across the floor." } },
  ["env_faithapartment_use_window_path1_1"] = "Through the window, a pool of blood grows on the floor.",
  ["env_faithapartment_use_window_tf3_4"] = { { t = 0.5, text = "Bigby taps on the glass." } },
  ["env_faithapartment_use_door_tf3_2"] = "Bigby shades his eyes with his hand and tries to see inside.",
  -- The fridge note (obj_noteFaithAptFridge; picture ReFables101_ar_txmesh obj_noteFaithAptFridge,
  -- English handwriting in the French game too). Summed up in our words. The 6 s chore is only a
  -- slow camera on it; Snow's "Est-ce que tu l'as trouvé ?" (use_note_1) follows.
  ["env_faithapartment_use_note_2"] = "On the fridge, a handwritten note, taped up, addressed to L. and signed F. She asks him to pay the rent next week, mentions a pizza in the fridge and asks him not to look for her. She ends with a goodbye.",
  ["env_faithapartment_use_door_tf3_1"] = { { t = 0.5, text = "Bigby pushes the door, which creaks open." }, { t = 3.5, text = "They go in. Snow covers her nose." }, { t = 13.0, text = "Bigby stops near a man lying on the floor, his head bloody." } },
  ["env_faithapartment_use_cakeprince_1"] = { { t = 0.5, text = "Bigby crouches and rolls the man onto his back." }, { t = 3.9, text = "Snow crouches beside him." } },
  ["env_faithapartment_use_cakeprince_2"] = { { t = 1.5, text = "Lawrence grabs Snow's wrist." } },
  ["env_faithapartment_use_cakeprince_3"] = { { t = 1.5, text = "Lawrence grabs Snow's wrist." } },
  ["env_faithapartment_use_cakeprince_4"] = { { t = 1.5, text = "Lawrence grabs Snow's wrist." } },
  ["env_faithapartment_use_cakeprince_5"] = { { t = 2.4, text = "Lawrence grabs Snow's wrist." } },
  ["env_faithapartment_use_cakeprince_6"] = { { t = 0.0, text = "Snow takes Lawrence in her arms." }, { t = 3.9, text = "He coughs and writhes in pain." } },
  ["env_faithapartment_use_sink_1"] = { { t = 0.8, text = "Bigby turns on the sink faucet." } },
  ["env_faithapartment_use_sink_2"] = "He turns off the faucet.",
  ["env_faithapartment_use_sink_3"] = "He fills a glass with water, then turns off the faucet.",
  ["env_faithapartment_cs_afterwater_1"] = { { t = 0.3, text = "Bigby comes back with the glass and crouches beside Lawrence." }, { t = 3.3, text = "He helps him drink." } },
  ["env_faithapartment_cs_afterwater_2"] = { { t = 0.2, text = "Bigby comes back and crouches beside Lawrence." } },
  ["env_faithapartment_cs_lawrencedies_1"] = { { t = 5.3, text = "Lawrence cries, then dies in Snow's arms." }, { t = 12.8, text = "Snow lays him down on the floor." } },
  ["env_faithapartment_cs_lawrencedies_27"] = { { t = 0.5, text = "Bigby hands the letter to Snow." }, { t = 3.0, text = "She unfolds it and reads it." }, { t = 8.2, text = "She slips the letter into Lawrence's hand." } },
  ["env_faithapartment_cs_lawrencedies_28"] = { { t = 0.5, text = "Bigby hands the letter to Snow." } },
  ["env_faithapartment_cs_lawrencedies_29"] = { { t = 4.4, text = "Snow opens the envelope and reads the letter." }, { t = 16.2, text = "She crouches and slips the letter into Lawrence's hand." } },
  ["env_faithapartment_cs_lawrencedies_31"] = { { t = 4.4, text = "Snow opens the envelope and reads the letter." }, { t = 16.2, text = "She crouches and slips the letter into Lawrence's hand." } },
  ["env_faithapartment_cs_lawrencedies_32"] = { { t = 4.4, text = "Snow opens the envelope and reads the letter." }, { t = 16.2, text = "She crouches and slips the letter into Lawrence's hand." } },
  ["env_faithapartment_cs_lawrencedies_30"] = { { t = 11.2, text = "Snow crouches and slips the letter into Lawrence's hand." } },
  ["env_faithapartment_cs_deeexits_1"] = { { t = 1.6, text = "A man bursts out of the wardrobe, smashing through the door." }, { t = 3.0, text = "He runs off." }, { t = 5.4, text = "Bigby goes after him, and Snow follows." } },
  ["env_faithapartment_use_gun_1"] = "Bigby picks up the gun from the floor and keeps it.",
  ["env_faithapartment_use_gun_2"] = { { t = 0.1, text = "Bigby sniffs the gun." } },
  ["env_faithapartment_use_shell_8"] = { { t = 1.7, text = "Bigby picks up a shell casing." } },
  ["env_faithapartment_use_fan_1"] = { { t = 1.3, text = "Bigby presses the fan's button, and it stops." } },
  ["env_faithapartment_use_wrist_13"] = { { t = 0.6, text = "Bigby checks the pulse at Lawrence's wrist." } },
  ["env_faithapartment_use_knives_2"] = "Bigby crouches to examine a knife.",
  ["env_faithapartment_use_knives_14"] = "Bigby crouches to examine a knife.",
  -- Camera shots on a thing, no line, no movement (2026-11-12 pass). The photo: ReFables101_ar_txmesh
  -- env_faithAptPhotosB (Faith with a long-haired man, smiling, in several pictures); Snow asks how
  -- old it is and Bigby answers "D'avant tout ça" (use_picture_1). The man is not named: no source.
  ["env_faithapartment_use_picture_2"] = "A framed photo: Faith, smiling, held close to a long-haired man.",
  ["env_faithapartment_use_blood_1"] = "A bloodstain on the floor.",
  ["env_faithapartment_use_bullethole_13"] = "A bullet hole in the wall.",
  ["env_faithapartment_use_murphybed_1"] = "A Murphy bed, folded up into the wall.",
  ["env_faithapartment_use_suicidenote_3"] = "A letter is attached to the bed.",
  ["env_faithapartment_use_blood_4"] = { { t = 0.4, text = "Bigby crouches and touches the blood with his fingertips." } },
  ["env_faithapartment_use_blood_11"] = "Bigby touches the blood again.",
  ["env_faithapartment_use_murphybed_2"] = { { t = 0.7, text = "Bigby pulls on the Murphy bed, which comes down." } },
  ["env_faithapartment_use_suicidenote_1"] = { { t = 1.6, text = "Bigby takes down the letter and reads it." } },
  ["env_faithapartment_use_closet_2"] = "Bigby opens the wardrobe, looks inside, then closes it.",
  ["env_faithapartment_use_bullethole_12"] = { { t = 1.8, text = "Bigby digs the bullet out of the wall." } },
  ["env_faithapartment_use_bullethole_14"] = { { t = 7.5, text = "Snow takes position and pretends to aim at Lawrence." }, { t = 20.0, text = "Bigby points to a spot just behind Lawrence, then to the bullet hole." } },
  ["env_faithapartment_cs_interrogatinglawrence_1"] = { { t = 1.8, text = "Snow leans over Lawrence." }, { t = 10.9, text = "Suddenly, Lawrence coughs up blood and falls out of his armchair. Snow jumps." }, { t = 15.4, text = "Bigby lifts him and sits him back in his armchair." } },
  ["env_faithapartment_cs_deeenters_1"] = { { t = 0.7, text = "Someone knocks at the door." } },
  ["env_faithapartment_cs_deeenters_4"] = { { t = 0.7, text = "Someone knocks at the door." } },
  ["env_faithapartment_cs_deeenters_5"] = { { t = 13.5, text = "Behind the door, someone tries to force the lock." }, { t = 33.8, text = "A kick shakes the door." } },
  ["env_faithapartment_cs_deeenters_12"] = { { t = 4.2, text = "Bigby gives Lawrence back his gun." } },
  ["env_faithapartment_cs_deeenters_14"] = { { t = 3.4, text = "Snow turns away. Behind her, Lawrence picks up his gun." } },
  ["env_faithapartment_cs_deeenters_13"] = { { t = 0.8, text = "Bigby and Snow hide in the wardrobe and close the door." } },
  ["env_faithapartment_ambient_somethingiswrong_1"] = { { t = 0.2, text = "The front door gives way. A man enters the apartment." } },
  ["env_faithapartment_ambient_sheisdead_1"] = { { t = 0.2, text = "The front door gives way. A man enters the apartment." } },
  ["env_faithapartment_bg_lawrenceraisesgun_2"] = "In his armchair, Lawrence pulls out a gun.",
  ["env_faithapartment_cs_lawrencesticksupdee_1"] = { { t = 0.3, text = "Lawrence fires a shot. The intruder ducks." }, { t = 9.4, text = "Bigby bursts out of the wardrobe." }, { t = 11.2, text = "The intruder runs off. Bigby and Snow chase him." } },
  ["env_faithapartment_cs_confrontdee_1"] = { { t = 0.0, text = "Bigby bursts out of the wardrobe." }, { t = 2.0, text = "The intruder runs off. Bigby and Snow chase him." } },
  ["env_faithapartment_cs_exitcloset_1"] = { { t = 0.0, text = "Bigby bursts out of the wardrobe." }, { t = 1.4, text = "The intruder runs off. Bigby and Snow chase him." } },
  ["env_faithapartment_cs_exitcloset_2"] = { { t = 0.0, text = "Bigby bursts out of the wardrobe." }, { t = 2.5, text = "The intruder runs off." } },
  ["env_faithapartment_cs_lawrenceshootshimself_1"] = { { t = 0.3, text = "Lawrence turns his gun on himself and fires." }, { t = 1.8, text = "Bigby bursts out of the wardrobe." }, { t = 4.3, text = "The intruder runs off." } },
  -- nexttimeon_episode2
  ["nexttimeon_episode2_nexttimeon_18"] = { { t = 4.6, text = "Bigby sniffs the air." }, { t = 7.9, text = "He knocks over a chair, furious." } },
  ["nexttimeon_episode2_nexttimeon_2"] = { { t = 0.6, text = "The Woodsman, tied to a chair, struggles." } },
  ["nexttimeon_episode2_nexttimeon_3"] = { { t = 0.6, text = "A man, tied to a chair, struggles." }, { t = 5.1, text = "Bigby clenches his fist and cracks his knuckles." } },
  ["nexttimeon_episode2_nexttimeon_11b"] = { { t = 0.5, text = "Lawrence collapses, sobbing." } },
  ["nexttimeon_episode2_cs_enter_19"] = { { t = 2.8, text = "Crane, seated, slams his hands on the desk." } },
  ["nexttimeon_episode2_nexttimeon_16"] = "The Woodsman opens a door, ready to fight.",
  ["nexttimeon_episode2_nexttimeon_14"] = "Bigby walks down a staircase, smoking.",
  ["nexttimeon_episode2_cs_middle_2"] = { { t = 2.4, text = "Crane, furious, points his finger at Bigby." } },
  ["nexttimeon_episode2_cs_ending_1"] = "A man walks down a staircase. Several women are there.",
  ["nexttimeon_episode2_nexttimeon_7b"] = "Beast comes running. Beauty turns around, nervous.",
  ["nexttimeon_episode2_nexttimeon_7"] = "Beast comes running. Beauty turns around, nervous.",
  ["nexttimeon_episode2_nexttimeon_17"] = "Beauty spins around, furious.",
  ["nexttimeon_episode2_nexttimeon_8"] = { { t = 1.1, text = "Beast grabs Bigby and shakes him." } },
  ["nexttimeon_episode2_cs_middle_3"] = "Bigby grabs Crane and threatens him.",
  ["nexttimeon_episode2_cs_middle_5"] = { { t = 2.4, text = "The Mirror's face appears." } },
  ["nexttimeon_episode2_cs_middle_1"] = { { t = 0.1, text = "Bigby hits Beast." }, { t = 0.9, text = "Beast charges him and tackles him." } },
  ["nexttimeon_episode2_nexttimeon_13"] = { { t = 2.0, text = "Someone lies on the ground." }, { t = 6.9, text = "The Wolf Among Us logo appears." } },
  -- env_alleyChase: the chase after Li (Dee), from Faith's apartment to the alley.
  ["env_alleychase_cs_enter_path1"] = { { t = 0.3, text = "Dee runs off, with Bigby on his heels." } },
  ["env_alleychase_cs_enter_path2"] = { { t = 0.3, text = "Dee runs off, with Bigby on his heels." } },
  ["env_alleychase_chase_simplehallwayidea_newvers_part1"] = { { t = 2.1, text = "Dee dashes through a door!" } },
  ["env_alleychase_chase_simplehallwayidea_newvers_part2_path1"] = { { t = 0.0, text = "Dee slams the door." }, { t = 1.1, text = "Bigby kicks it in." } },
  ["env_alleychase_chase_simplehallwayidea_newvers_part2_path2"] = { { t = 0.0, text = "Dee slams the door." }, { t = 1.1, text = "Bigby kicks it in." } },
  ["env_alleychase_chase_fail_opendoor_2_path1"] = "Bigby kicks the door in. A table tumbles down the stairs; he dodges it.",
  ["env_alleychase_chase_fail_opendoor_2_path2"] = "Bigby kicks the door in. A table tumbles down the stairs; he dodges it.",
  ["env_alleychase_chase_simplehallwayidea_newvers_part3"] = "A table tumbles down the stairs!",
  ["env_alleychase_fail_dodgestairobject1"] = "The table slams into Bigby.",
  ["env_alleychase_chase_simplehallwayidea_newvers_part5"] = "Dee throws things at Bigby!",
  ["env_alleychase_fail_dodgestairobject2"] = "A vase hits Bigby.",
  ["env_alleychase_fail_dodgestairobject3"] = "A table knocks Bigby down. He gets back up.",
  ["env_alleychase_chase_simplehallwayidea_newvers_part7_couch_couchroll"] = { { t = 0.0, text = "A man falls over backward. A couch blocks the way." }, { t = 1.9, text = "Bigby tries to lift it!" } },
  ["env_alleychase_chorescrubber_couchstruggle_secondhalf_1"] = "Bigby slips under the couch.",
  ["env_alleychase_chorescrubber_couchstruggle_1_success"] = "Bigby gets under it. The couch drops behind him.",
  ["env_alleychase_chase_simplehallwayidea_newvers_part7_couch_couchroll_fail"] = "Bigby rolls under the couch and runs on.",
  ["env_alleychase_chase_simplehallwayidea_newvers_part8"] = { { t = 0.0, text = "A door slams at the end of the hallway." }, { t = 1.0, text = "On door 3B, the number 3 is still swinging." } },
  ["env_alleychase_timer_choosedoor_1"] = "Two doors: 3B and 3C.",
  ["env_alleychase_chase_roomfinallayout_update_part1"] = { { t = 0.0, text = "Bigby kicks the door open." }, { t = 2.7, text = "Dee climbs out the window." } },
  ["env_alleychase_chase_roomfinallayout_update_part2"] = { { t = 1.6, text = "Bigby grabs Dee by the leg. They struggle." }, { t = 5.0, text = "Dee breaks free. Bigby goes through the window." } },
  ["env_alleychase_chase_roomfinallayout_enter3c_update_part1"] = "Bigby kicks the door open.",
  ["env_alleychase_use_room3c_object_1"] = { { t = 0.1, text = "Bigby opens the window. Outside, Dee is running down the fire escape." }, { t = 1.9, text = "Bigby climbs out the window." } },
  ["env_alleychase_chase_alleyfireescapefinallayout_update_part1_path1"] = "Dee jumps from the fire escape.",
  ["env_alleychase_chase_alleyfireescapefinallayout_update_part1_path2"] = "Dee jumps from the fire escape.",
  ["env_alleychase_chase_alleyfireescapefinallayout_update_part2"] = { { t = 0.5, text = "Bigby jumps too!" }, { t = 1.4, text = "He grabs a railing, which gives way. He crashes onto a car." } },
  ["env_alleychase_fail_grabfireescape"] = "Bigby misses his jump and crashes onto a car.",
  ["env_alleychase_chase_alleyoutwindowfinallayout_update_part1"] = { { t = 0.0, text = "Bigby gets up." }, { t = 1.9, text = "He stops. Above, crashing and shouting." }, { t = 8.6, text = "He runs on." } },
  ["env_alleychase_chase_alleyoutwindowfinallayout_update_door_part2"] = { { t = 0.4, text = "A door opens in front of Bigby!" } },
  ["env_alleychase_fail_dodgeopeningdoor"] = "The door slams into Bigby, who runs on.",
  ["env_alleychase_chase_alleyoutwindowfinallayout_update_part3_path1"] = { { t = 0.0, text = "Bigby jumps through a window!" }, { t = 1.3, text = "He crashes into a dumpster. Dee collapses." } },
  ["env_alleychase_chase_alleyoutwindowfinallayout_update_part3_path2"] = { { t = 0.0, text = "Bigby jumps through a window!" }, { t = 1.3, text = "He crashes into a dumpster. Dee collapses." } },
  ["env_alleychase_chase_fall_windowjump_fail_path1"] = { { t = 0.0, text = "Bigby goes through a window!" }, { t = 1.3, text = "He crashes into a dumpster. Dee collapses." } },
  ["env_alleychase_chase_fall_windowjump_fail_path2"] = { { t = 0.0, text = "Bigby goes through a window!" }, { t = 1.3, text = "He crashes into a dumpster. Dee collapses." } },
  -- The alley: Li caught and questioned, then a second man knocks Bigby out.
  ["env_alleychase_cs_dee_1"] = { { t = 1.8, text = "Dee tries to limp away." }, { t = 3.3, text = "Bigby jumps on his back and pins him to the ground." } },
  ["env_alleychase_cs_dee_6"] = { { t = 9.3, text = "Bigby hits him." } },
  ["env_alleychase_cs_dee_14"] = { { t = 1.7, text = "Bigby kicks him." } },
  ["env_alleychase_cs_dee2_1"] = { { t = 0.5, text = "Dee scoots back on the ground and bumps into a fence. Bigby steps forward." }, { t = 2.3, text = "Dee gets up, his back against the fence." } },
  ["env_alleychase_cs_dee2_6"] = { { t = 7.9, text = "Bigby takes the card and looks at it." } },
  ["env_alleychase_cs_dee2_7"] = "Bigby hits him hard.",
  ["env_alleychase_cs_dee2_8"] = { { t = 9.3, text = "Another man walks up." }, { t = 11.3, text = "He hits Bigby, who collapses." } },
  ["env_alleychase_cs_snowwalksup_1"] = { { t = 3.8, text = "Later. Bigby lies on his back. Snow is crouching beside him." }, { t = 7.0, text = "He rubs his head." } },
  ["env_alleychase_cs_snowwalksup_5"] = "Snow stands up.",
  ["env_alleychase_cs_snowwalksup_6"] = "Snow stands up.",
  ["env_alleychase_cs_snowwalksup_7"] = "Snow stands up.",
  ["env_alleychase_cs_snowwalksup_8"] = "Snow stands up.",
  ["env_alleychase_cs_snowwalksup_2"] = "Bigby slowly gets up.",
  ["env_alleychase_cs_snowwalksup_3"] = { { t = 5.3, text = "Bigby and Snow walk away together." } },
  ["env_alleychase_cs_snowwalksup_4"] = { { t = 5.4, text = "Bigby and Snow walk away together." } },

  -- env_taxi: the ride to the Guindal Guindé.
  ["env_taxi_cs_enter_1"] = { { t = 0.0, text = "Bigby and Snow sit in the back of a taxi." }, { t = 5.1, text = "The driver brakes hard. A passerby throws up his arms and shouts." } },
  ["env_taxi_cs_smoking_10"] = { { t = 1.4, text = "Bigby draws on his cigarette." } },
  ["env_taxi_cs_snowtalk_17"] = { { t = 2.8, text = "The taxi stops." }, { t = 16.9, text = "Bigby gets out of the taxi and closes the door. Snow stays inside." }, { t = 28.1, text = "He leans on the car. Snow leans toward the window." } },
  ["env_taxi_cs_snowtalk_22"] = { { t = 5.0, text = "Bigby turns away. The taxi pulls away, taking Snow with it." }, { t = 7.2, text = "Bigby glances back." } },
  -- Episode 3, env_businessOffice103_recreated: the three letters on Crane's desk, shown on screen and never
  -- read aloud by the game. Which letter goes with which chore: the letter object each _pt1 chore animates
  -- (obj_letterBoyBlue, obj_letterWeyland, obj_letterToad). Texts summed up from the French letter
  -- textures (french_ar_all obj_lettersBusinessOffice, obj_letterToad), not copied word for word.
  ["env_businessoffice_cs_use_letters_1_pt1"] = "Bigby picks up a letter to Crane, signed Boy Blue. Once again, he asks for someone to come fix the air conditioning in their apartment, broken for three months: it's sweltering, and Pinocchio complains that his skin is splintering. In the meantime, he asks for at least a fan.",
  ["env_businessoffice_cs_use_letters_2_pt1"] = "Bigby picks up a letter to Crane, signed Weyland Smith, from the Farm. He follows up on his request for extra funding: the Farm's residents are unhappy, he thinks they are right, and in his view being sent there should not be a punishment. He asks that the matter be made a priority.",
  ["env_businessoffice_cs_use_letters_3_pt1"] = "Bigby picks up a letter to Crane, signed Mr. Toad. Furious, Toad reminds Crane that he promised to pay for replastering the building after an incident in 204, and to have the cracked glass on the front door fixed. Nothing has been done: the walls are crumbling, the room can't be rented, and the crack in the door has gotten worse. He ends by shouting at him, in capitals and with a swear word, to get his act together.",
  -- ===================================================================================
  -- EPISODE 2 (Fables102, Smoke and Mirrors). Written 2026-11-12 from extracted\ad\worklists\102 by
  -- helper agents under tools\ad-writing-rules.md and extracted\ad\drafts\102\BRIEF.md, reviewed by
  -- Claude with tools\ad-review.ps1. Keys "102:<chore>" are said in episode 2 only.
  -- ===================================================================================
  -- previouslyon_episode1 (the recap's last shot replays the end of episode 1, cs_finale_3:
  -- agent Snow and fx_bloodPoolSnow on the Woodlands steps; the other recap chores have no timing).
  ["previouslyon_episode1_cs_enter_25"] = { { t = 0.8, text = "Outside the Woodlands, on the steps, a severed head with Snow's face, in a pool of blood." } },
  -- nexttimeon_episode3 (trailer of episode 3, after the end of episode 2).
  ["nexttimeon_episode3_cs_enter_2"] = { { t = 1.0, text = "Bigby sits at a desk. Snow, standing, puts her hands on her hips." } },
  ["nexttimeon_episode3_cs_enter_3"] = { { t = 1.4, text = "Crane, at the wheel of his car, adjusts the rearview mirror and starts the engine." } },
  ["nexttimeon_episode3_cs_enter_4"] = { { t = 0.7, text = "At the club, Nerissa, seated, cries and wipes her eyes." } },
  ["nexttimeon_episode3_cs_enter_6"] = "Snow and Bigby step forward. Bluebeard sits in front of them.",
  ["nexttimeon_episode3_cs_enter_13"] = { { t = 0.7, text = "Snow crosses her arms. The elevator doors close." } },
  ["nexttimeon_episode3_cs_enter_8"] = { { t = 1.2, text = "Gren violently shoves the Woodsman." } },
  ["nexttimeon_episode3_cs_enter_19"] = { { t = 0.2, text = "Snow crouches in front of the broken Magic Mirror and picks something up." } },
  ["nexttimeon_episode3_cs_enter_20"] = { { t = 0.1, text = "Dee aims a shotgun at Bigby." } },
  ["nexttimeon_episode3_cs_enter_22"] = { { t = 0.6, text = "Bigby, turned into a werewolf, growls." }, { t = 5.8, text = "He lets out a terrible roar." } },
  -- env_policestationinterrogationroom: the interrogation by Kelsey (detective Brannigan), then Crane comes for Bigby.
  -- Play order from the dialog graph (Fables102_ar_data env_policestationinterrogationroom.dlog): 14, 19 (choice on
  -- screen), 15/16/17/18, 20, 25 (choice on screen), 21/22/23/24, 26, 27, 40, 28/29/30/31, 32, 33, 38 (choice on
  -- screen), 34/35/36/37, 39. Silent answers: 18, 24, 31, 37.
  -- Opening: cs_episode1BigbyUpShot (police lights, two officers, Bigby looking down) 10.85-35.07, then
  -- cs_episode1BigbyUpShot_snapOut at 35.07. Kelsey's look here (brief). The photo: obj_policePhotoSnow, picture
  -- ReFables102_ar_txmesh obj_policePhotoSnow (the severed head with Snow's face in a pool of blood), taken by Kelsey
  -- (action_kelseyTakesSnowPhoto 40.33) and by Bigby at the end (action_bigbyTurnsTakesSnowPhoto, _39 21.29).
  ["env_policestationinterrogationroom_cs_enter_14"] = { { t = 10.7, text = "Memory of last night: under the police lights, surrounded by officers, Bigby looks down." }, { t = 34.9, text = "Bigby comes to, in an interrogation room with Kelsey, a brown-haired detective with a freckled face." }, { t = 40.2, text = "She picks up a police photo: a severed head with Snow's face." }, { t = 49.8, text = "Bigby takes out his pack of cigarettes." }, { t = 56.1, text = "He lights one." } },
  ["env_policestationinterrogationroom_cs_enter_17"] = { { t = 9.0, text = "Kelsey takes notes." } },
  ["env_policestationinterrogationroom_cs_enter_18"] = { { t = 1.1, text = "Bigby draws on his cigarette and blows out the smoke, without answering." } },
  -- Kelsey stands, hands on the desk (cs_kelseyUMadBro at 7.62 in _21, 11.68 in _23, + 2.34), then the observation
  -- room: CopC and CopD with the TV-feed light (scene: cam_nav_observationRoom, fx_tvCameraFeed_observation).
  ["env_policestationinterrogationroom_cs_enter_21"] = { { t = 9.8, text = "Kelsey stands up abruptly, her hands flat on the table." }, { t = 18.9, text = "In the observation room next door, two officers watch the interrogation." } },
  ["env_policestationinterrogationroom_cs_enter_22"] = { { t = 12.1, text = "In the observation room next door, two officers watch the interrogation." } },
  ["env_policestationinterrogationroom_cs_enter_23"] = { { t = 13.8, text = "Kelsey stands up abruptly, her hands flat on the table." }, { t = 23.0, text = "In the observation room next door, two officers watch the interrogation." } },
  ["env_policestationinterrogationroom_cs_enter_24"] = { { t = 0.2, text = "Bigby leans back in his chair and draws on his cigarette." }, { t = 17.6, text = "In the observation room next door, two officers watch the interrogation." } },
  ["env_policestationinterrogationroom_cs_enter_26"] = { { t = 0.0, text = "Kelsey takes notes." }, { t = 12.9, text = "Bigby bangs his fist on the table." } },
  -- The nosebleed: fx_noseBleedKelsey_on at 0, wipeBloodNose 2.64 (picture ReFables102 sk55_kelsey_headNoseBleed:
  -- blood smeared from the nostril toward the cheek). Plays before Bigby's answer 28/29/30/31.
  ["env_policestationinterrogationroom_cs_enter_40"] = { { t = 2.5, text = "Kelsey wipes her nose and smears blood on her cheek, then winces." } },
  -- Crane's spell: the officers pass out (CopC action_copFablesPassesOutAgainstMirror, CopD idle_copFablesSitPassedOut),
  -- Kelsey's head falls on the table (bodyfall, wood table 25.85), Crane comes in holding the box
  -- obj_boxAutopsyPoliceStationInterrogationRoom_crane (picture Fables102 obj_boxAutopsyPoliceStationInterrogationRoom:
  -- a cardboard box stamped EVIDENCE).
  ["env_policestationinterrogationroom_cs_enter_33"] = { { t = 0.0, text = "Kelsey raises her hand to her ear." }, { t = 15.0, text = "In the observation room, the two officers pass out, one against the glass." }, { t = 25.5, text = "Kelsey collapses, her head on the table." }, { t = 33.8, text = "The door opens: Crane walks in, a box of evidence in his arms." } },
  ["env_policestationinterrogationroom_cs_enter_37"] = "Bigby draws on his cigarette, without a word.",
  ["env_policestationinterrogationroom_cs_enter_39"] = { { t = 12.7, text = "Bigby stubs out his cigarette and stands up. Crane leaves with the box." }, { t = 21.1, text = "Bigby turns back and takes the photo of Snow with him." } },
  -- env_streetTile_carCrane: the ride in Crane's car. Each conversation starts on its own (several Start nodes); the
  -- car stops and starts again many times (traffic): said once, in cs_enter_1. The coverage lines of cs_enter_1 are
  -- grunts in awkward silence (their own note).
  ["env_streettile_carcrane_cs_enter_1"] = { { t = 0.5, text = "Crane's car drives through traffic, among taxis and buses. Crane drives; Bigby, riding along, smokes in silence." }, { t = 6.5, text = "On the street, a man drinks whiskey straight from the bottle." }, { t = 21.2, text = "Crane adjusts his rearview mirror and glances at Bigby." } },
  ["env_streettile_carcrane_cs_talkaboutsnow_5"] = { { t = 0.6, text = "The car stops in traffic." }, { t = 5.0, text = "Bigby raises his hand to his face." } },
  ["env_streettile_carcrane_cs_talkaboutsnow_6"] = { { t = 12.3, text = "Crane grips the steering wheel." } },
  ["env_streettile_carcrane_cs_talkaboutsnow_14"] = { { t = 8.6, text = "Crane grips the steering wheel." } },
  -- Arrival: the Woodlands street objects (obj_streetWoodlands*) are only in this chore; car stop 8.19, engine off
  -- 11.33, craneExitsCar 13.85, bigbySlamsCarDoor 21.64 with glass crack and camera shake 22.1-22.3
  -- (obj_glassCrackedCarCrane), walkMenacing 22.69, Crane steps back 23.67.
  ["env_streettile_carcrane_cs_carrideconclusion_3"] = { { t = 8.0, text = "Crane parks in front of the Woodlands and turns off the engine." }, { t = 13.7, text = "He gets out of the car." }, { t = 21.6, text = "Bigby slams the door so hard that the window cracks, then advances on Crane, who backs away." } },
  -- env_fabletownwoodlandslobby_walkandtalk: back from the cell, the lobby with Blanche, the elevator, the hallway to
  -- the business office. Grimble named from episode 1 (Bigby names the sleeping guard Grimble). No look for him.
  ["env_fabletownwoodlandslobby_walkandtalk_cs_enter_1"] = { { t = 7.3, text = "The Woodlands lobby. Behind the front desk, Grimble, the guard, is asleep." }, { t = 14.0, text = "Bigby and Snow climb the stairs and cross the lobby." } },
  ["env_fabletownwoodlandslobby_walkandtalk_cs_enter_7"] = { { t = 3.7, text = "Snow rubs her forehead." } },
  ["env_fabletownwoodlandslobby_walkandtalk_cs_enter_17"] = { { t = 0.9, text = "Snow heads for the elevator; Bigby follows her." } },
  ["env_fabletownwoodlandslobby_walkandtalk_cs_enter_30"] = { { t = 0.9, text = "Snow heads for the elevator; Bigby follows her." } },
  -- The elevator comes (bell at 0), Blanche holds the door (action_snowHoldsElevatorDoorOpenForBigby).
  ["env_fabletownwoodlandslobby_walkandtalk_cs_enter_18"] = { { t = 1.2, text = "The elevator opens. Snow steps in and holds the door for Bigby, who follows her." } },
  ["env_fabletownwoodlandslobby_walkandtalk_cs_enter_19"] = { { t = 1.2, text = "The elevator opens. Snow steps in and holds the door for Bigby, who follows her." } },
  ["env_fabletownwoodlandslobby_walkandtalk_cs_enter_20"] = { { t = 1.2, text = "The elevator opens. Snow steps in and holds the door for Bigby, who follows her." } },
  ["env_fabletownwoodlandslobby_walkandtalk_cs_enter_21"] = { { t = 0.2, text = "The elevator opens. Snow steps in and holds the door for Bigby, who follows her." } },
  ["env_fabletownwoodlandslobby_walkandtalk_cs_lobbyelevator_5"] = "Snow presses an elevator button, then looks at her watch.",
  ["env_fabletownwoodlandslobby_walkandtalk_cs_lobbyelevator_21"] = "The elevator doors open; they step out into the hallway.",
  ["env_fabletownwoodlandslobby_walkandtalk_cs_adviceforsnow_14"] = { { t = 1.0, text = "They start walking again." } },
  ["env_fabletownwoodlandslobby_walkandtalk_cs_adviceforsnow_11"] = { { t = 8.9, text = "Snow turns and grabs the handle of the Business Office door." } },
  ["env_fabletownwoodlandslobby_walkandtalk_cs_businessofficedoor_15"] = "Snow opens the door and goes in; Bigby follows her.",
  -- env_fabletown_woodlandsCell (episode 2): the cell under the Woodlands, Li (Dee) tied to a chair, Barbe-bleue, Crane, Bigby
  -- Entrance (cs_enter_1, then 34): Barbe-bleue's look on the first image (his knife, his key light at 1.8 s); Bluebeard's first line at 6.3 s.
  -- No calm gap in cs_enter_1 for Li's look: it goes in the gap after Barbe-bleue's line in cs_enter_34, as Bigby walks up to him (4.9 s).
  ["env_fabletown_woodlandscell_cs_enter_1"] = { { t = 1.8, text = "In a cell, Bluebeard polishes a knife: a black-haired man in an embroidered red vest over a white shirt." }, { t = 21.6, text = "Bluebeard grabs Dee, who is tied to a chair, and threatens him with his knife. Crane and Bigby enter the cell." }, { t = 29.6, text = "Bluebeard lets go of Dee." } },
  ["env_fabletown_woodlandscell_cs_enter_34"] = { { t = 1.8, text = "Bluebeard walks away." }, { t = 4.0, text = "Bigby steps toward Dee, a round-faced man with curly brown hair, in a gray and white striped shirt." } },
  -- First questions (cs_enter2): Bigby claps his fist into his palm (24), clenches his fist while Li jokes (8, 9, 10, 11, 15)
  ["env_fabletown_woodlandscell_cs_enter2_24"] = { { t = 0.3, text = "Bigby punches his fist into his palm." } },
  ["env_fabletown_woodlandscell_cs_enter2_8"] = { { t = 9.8, text = "Bigby clenches his fist." } },
  ["env_fabletown_woodlandscell_cs_enter2_9"] = { { t = 7.1, text = "Bigby clenches his fist." } },
  ["env_fabletown_woodlandscell_cs_enter2_10"] = { { t = 8.1, text = "Bigby clenches his fist." } },
  ["env_fabletown_woodlandscell_cs_enter2_11"] = { { t = 7.3, text = "Bigby clenches his fist." } },
  ["env_fabletown_woodlandscell_cs_enter2_15"] = { { t = 6.1, text = "Bigby clenches his fist." } },
  -- Crane steps in (craneEscalates) and Barbe-bleue comes over and walks off (bluebeardEscalates)
  ["env_fabletown_woodlandscell_cs_craneescalates_1"] = { { t = 0.0, text = "Crane grabs Bigby by the arm." }, { t = 8.1, text = "Crane turns on his heel." } },
  ["env_fabletown_woodlandscell_cs_craneescalates_2"] = { { t = 0.0, text = "Crane grabs Bigby by the arm." } },
  ["env_fabletown_woodlandscell_cs_craneescalates_7"] = { { t = 0.0, text = "Crane steps toward Bigby." }, { t = 4.4, text = "Then he turns on his heel." } },
  ["env_fabletown_woodlandscell_cs_craneescalates_8"] = { { t = 0.0, text = "Dee is slumped in his chair, hurt." } },
  ["env_fabletown_woodlandscell_cs_bluebeardescalates_1"] = { { t = 0.0, text = "Bluebeard comes up to Bigby." }, { t = 9.3, text = "He turns on his heel." } },
  ["env_fabletown_woodlandscell_cs_bluebeardescalates_2"] = { { t = 4.2, text = "Bluebeard steps toward Bigby." } },
  ["env_fabletown_woodlandscell_cs_bluebeardescalates_4"] = { { t = 7.0, text = "Bluebeard turns on his heel." } },
  ["env_fabletown_woodlandscell_cs_bluebeardescalates_6"] = { { t = 3.1, text = "Bluebeard turns on his heel." } },
  -- Li's belongings (revealDeeStuff): Crane empties the evidence box (picture obj_boxPersonalItems, stamped EVIDENCE) on the bed
  ["env_fabletown_woodlandscell_cs_revealdeestuff_goodcop_1"] = { { t = 8.7, text = "Crane empties a box marked Evidence onto the bed: a bottle, a cigar and some bills." } },
  ["env_fabletown_woodlandscell_cs_revealdeestuff_badcop_1"] = { { t = 10.7, text = "Crane empties a box marked Evidence onto the bed: a bottle, a cigar and some bills." } },
  -- The straps: camera shot on them (1, no line, chair texture: brown leather strap and buckle), loosened (5), tightened (8)
  ["env_fabletown_woodlandscell_use_straps_1"] = "A close view of the leather straps that tie Dee to his chair.",
  ["env_fabletown_woodlandscell_use_straps_5"] = { { t = 1.2, text = "Bigby loosens Dee's straps." } },
  ["env_fabletown_woodlandscell_use_straps_8"] = { { t = 0.5, text = "Bigby tightens Dee's straps." } },
  -- The bottle (label on picture obj_bottleRedHat: Red Hat, a red top hat)
  ["env_fabletown_woodlandscell_use_deewhisky_1"] = "Bigby takes Dee's bottle.",
  ["env_fabletown_woodlandscell_use_deewhisky_5a"] = { { t = 0.5, text = "Bigby uncorks the bottle." } },
  ["env_fabletown_woodlandscell_use_deewhisky_2"] = { { t = 0.5, text = "Bigby uncorks the bottle." }, { t = 4.2, text = "He reads the label, Red Hat, then turns the bottle around." }, { t = 12.2, text = "He sniffs it and takes a sip." } },
  ["env_fabletown_woodlandscell_use_deewhisky_2a"] = { { t = 0.5, text = "Bigby uncorks the bottle." }, { t = 4.2, text = "He reads the label, Red Hat, then turns the bottle around." }, { t = 12.2, text = "He sniffs it and takes a sip." } },
  ["env_fabletown_woodlandscell_use_deewhisky_25"] = { { t = 2.7, text = "Bigby makes Dee drink from the bottle." } },
  ["env_fabletown_woodlandscell_use_deewhisky_8"] = { { t = 0.3, text = "Bigby smashes the bottle into Dee's face." } },
  ["env_fabletown_woodlandscell_use_deewhisky_9"] = { { t = 0.6, text = "Bigby takes a long swig from the bottle." } },
  -- The cigar: taken (1), lit and given (5), Li smokes (7), the burn (8), Bigby smokes it (lightCigar_2, 9), puts it out (22)
  ["env_fabletown_woodlandscell_use_deecigar_1"] = "Bigby takes Dee's cigar.",
  ["env_fabletown_woodlandscell_use_deecigar_5"] = "Bigby lights the cigar and gives it to Dee.",
  ["env_fabletown_woodlandscell_use_deecigar_7"] = { { t = 2.2, text = "Dee draws on the cigar." }, { t = 5.3, text = "He blows the smoke at Bigby." } },
  ["env_fabletown_woodlandscell_use_deecigar_8"] = { { t = 0.5, text = "Bigby stubs the cigar out on Dee's hand." } },
  ["env_fabletown_woodlandscell_cs_lightcigar_2"] = { { t = 1.2, text = "Bigby lights Dee's cigar with his lighter." }, { t = 4.2, text = "Then he smokes it himself." } },
  ["env_fabletown_woodlandscell_use_deecigar_9"] = "Bigby draws on the cigar.",
  ["env_fabletown_woodlandscell_use_deecigar_22"] = "Bigby throws the cigar down and crushes it underfoot.",
  -- The cash
  ["env_fabletown_woodlandscell_use_deecash_1"] = "Bigby takes Dee's cash.",
  ["env_fabletown_woodlandscell_use_deecash_1a"] = "Bigby takes Dee's cash.",
  ["env_fabletown_woodlandscell_use_deecash_14"] = "Bigby tosses the cash away.",
  -- The police photo (picture ReFables102 obj_policePhotoSnow): held up (27), shoved under Li's nose (2, 25: cutscene camera on the action)
  ["env_fabletown_woodlandscell_use_photosnowhead_27"] = { { t = 1.0, text = "Bigby holds the photo up in front of Dee." } },
  -- The photo is shown while Bigby holds it during the choice "Montrer la photo / Ranger la photo" (25 s, no line; 2026-11-12 16:04 test: nothing said there).
  ["env_fabletown_woodlandscell_use_photosnowhead_21"] = { { t = 0.3, text = "Bigby looks at the photo: a severed head with Snow's face, in a pool of blood." } },
  ["env_fabletown_woodlandscell_use_photosnowhead_2"] = "Bigby shoves the photo under Dee's nose.",
  ["env_fabletown_woodlandscell_use_photosnowhead_25"] = "Bigby shoves the photo under Dee's nose.",
  -- Blows: the [punch] choice (dialogPunchDee: Bigby plays the puncher's part of a Bluebeard action), punches in the face (55 to 58)
  ["env_fabletown_woodlandscell_cs_dialogpunchdee_1"] = { { t = 0.7, text = "Bigby punches Dee hard in the stomach. Crane flinches." } },
  ["env_fabletown_woodlandscell_use_dee_55"] = { { t = 0.3, text = "Bigby punches Dee in the face." } },
  ["env_fabletown_woodlandscell_use_dee_56"] = { { t = 0.3, text = "Bigby punches Dee in the face." }, { t = 1.8, text = "Dee spits blood." } },
  ["env_fabletown_woodlandscell_use_dee_57"] = { { t = 0.3, text = "Bigby punches Dee in the face." } },
  ["env_fabletown_woodlandscell_use_dee_58"] = { { t = 0.3, text = "Bigby punches Dee in the face. Blood spurts." } },
  -- Bad cop ending (deeBadCopWin): Bigby grabs and chokes Li (1, 4, 19); Bigby's answer to Crane (14, 15, 17, or 16 where he grabs Crane), the door opens, Snow walks in
  ["env_fabletown_woodlandscell_cs_deebadcopwin_1"] = { { t = 0.0, text = "Bigby grabs Dee in his chair and shakes him." } },
  ["env_fabletown_woodlandscell_cs_deebadcopwin_4"] = { { t = 0.0, text = "Bigby shakes Dee again, then grabs him by the throat." } },
  ["env_fabletown_woodlandscell_cs_deebadcopwin_19"] = { { t = 0.0, text = "Crane steps forward. Bigby still squeezes the throat of Dee, who is choking." } },
  ["env_fabletown_woodlandscell_cs_deebadcopwin_14"] = { { t = 4.5, text = "The cell door opens. Crane turns around and jumps." }, { t = 7.5, text = "Bigby turns around and lets go of Dee. Snow walks in." } },
  ["env_fabletown_woodlandscell_cs_deebadcopwin_15"] = { { t = 4.9, text = "The cell door opens. Crane turns around and jumps." }, { t = 8.8, text = "Bigby turns around and lets go of Dee. Snow walks in." } },
  ["env_fabletown_woodlandscell_cs_deebadcopwin_17"] = { { t = 1.8, text = "The cell door opens. Crane turns around and jumps." }, { t = 4.6, text = "Bigby turns around and lets go of Dee. Snow walks in." } },
  ["env_fabletown_woodlandscell_cs_deebadcopwin_16"] = { { t = 1.3, text = "Bigby lets go of Dee and grabs Crane, ready to hit him." }, { t = 3.0, text = "The cell door opens: Snow walks in. Bigby lets go of Crane." } },
  -- Good cop ending (deeGoodCopWin): Barbe-bleue comes over (5, 6), shoves Bigby aside and beats Li (13), hits him again (10, 23, 24); Bigby grabs Li (25); Bigby pulls Barbe-bleue off him (21), the fight follows
  ["env_fabletown_woodlandscell_cs_deegoodcopwin_5"] = { { t = 2.6, text = "Bluebeard steps toward Bigby." } },
  ["env_fabletown_woodlandscell_cs_deegoodcopwin_6"] = { { t = 2.6, text = "Bluebeard steps toward Bigby." } },
  ["env_fabletown_woodlandscell_cs_deegoodcopwin_13"] = { { t = 6.8, text = "Bluebeard pushes Bigby aside, and Bigby stumbles." }, { t = 8.5, text = "He punches Dee in the stomach." }, { t = 16.3, text = "Then he punches him in the face." } },
  ["env_fabletown_woodlandscell_cs_deegoodcopwin_10"] = { { t = 0.8, text = "Bluebeard punches Dee in the stomach again." } },
  ["env_fabletown_woodlandscell_cs_deegoodcopwin_23"] = { { t = 0.8, text = "Bluebeard punches Dee in the stomach again." } },
  ["env_fabletown_woodlandscell_cs_deegoodcopwin_24"] = { { t = 1.3, text = "Bluebeard punches Dee in the stomach again." } },
  ["env_fabletown_woodlandscell_cs_deegoodcopwin_25"] = "Bigby grabs Dee in his chair.",
  ["env_fabletown_woodlandscell_cs_deegoodcopwin_21"] = { { t = 0.2, text = "Bigby grabs Bluebeard and pulls him off Dee." } },
  -- env_fabletown_woodlandsCell_fight (episode 2): the fight with Barbe-bleue. Most motions are borrowed from the Woodsman fight
  -- (woodsman_*, kenny103_*, laura_* on Bigby or Bluebeard): who does what is read from the agent playing the actor's part.
  ["env_fabletown_woodlandscell_fight_timer_bluebeardthrowspunch_1"] = "Bluebeard shoves him and swings!",
  ["env_fabletown_woodlandscell_fight_fail_dodgepunch_1"] = "The punch hits Bigby. Bluebeard pins him against the wall.",
  ["env_fabletown_woodlandscell_fight_timer_bigbygutpunchbluebeard_1"] = "Bigby dodges the punch!",
  ["env_fabletown_woodlandscell_fight_fail_gutpunchbluebeard_1"] = "Bluebeard grabs Bigby and pins him against the wall.",
  ["env_fabletown_woodlandscell_fight_timer_bigbychargebluebeard_1"] = "Bigby punches him in the gut!",
  ["env_fabletown_woodlandscell_fight_use_chargebluebeard_1"] = "Bigby charges Bluebeard and pins him against the wall!",
  ["env_fabletown_woodlandscell_fight_fail_chargebluebeard_1"] = "Bluebeard recovers, grabs Bigby and pins him against the wall.",
  -- The struggle against the wall (mash): who holds whom
  ["env_fabletown_woodlandscell_fight_struggle_bigbycontrol_1"] = "Bigby holds him to the wall!",
  ["env_fabletown_woodlandscell_fight_struggle_bigbycontrol_2"] = "Bigby holds him to the wall!",
  ["env_fabletown_woodlandscell_fight_struggle_bluebeardcontrol_1"] = "Bluebeard holds Bigby to the wall!",
  ["env_fabletown_woodlandscell_fight_struggle_bluebeardcontrol_2"] = "Bluebeard holds Bigby to the wall!",
  -- env_fabletown_woodlandsCell_woodsman: the Woodsman's interrogation in the cell. Played INSTEAD of the Dee
  -- interrogation when "Fables101 - Arrested Woodsman" is set (FabletownWoodlandsCell.lua picks this dlog and
  -- hides Dee, his chair and straps), so Dee's straps/chair rows found in these chores are never seen.
  -- Arrival: the Woodsman sings; Bluebeard polishes his knife (sk54_idle_bluebeardPolishKnife animates
  -- obj_knifeBlueBeard_bluebeard and obj_handkerchiefBluebeardKnife); he stays "un homme" until his first line
  -- (22.4 s). Crane walks in at 13.8 s, Bigby pushes the door at 14.8 s.
  ["env_fabletown_woodlandscell_woodsman_cs_enter_1"] = { { t = 5.8, text = "In a cell of the Woodlands, the Woodsman is strapped to a chair, slumped." }, { t = 10.8, text = "A black-haired man in an embroidered red vest over a white shirt polishes a knife with a handkerchief." }, { t = 13.6, text = "Crane enters the cell, followed by Bigby." } },
  ["env_fabletown_woodlandscell_woodsman_cs_enter_13"] = { { t = 0.1, text = "Bluebeard steps back a few paces." }, { t = 5.8, text = "Bigby steps toward the Woodsman." } },
  ["env_fabletown_woodlandscell_woodsman_cs_enter2_20"] = "Bluebeard and Crane step aside.",
  -- The Woodsman's things: sk54_action_craneDumpsItemsOnBed at 8.8 s (box obj_boxPersonalItems, bottle_roll at
  -- 10.5 s); objects obj_bottleWhiskeyFatVic (label Fables102 obj_bottleFatVic_detail: FAT VIC BOURBON WHISKEY)
  -- and obj_cigarettePackBigbyCrushed, both used later (woodybooze, woodycigs_17 pickUpCigarettePackBed).
  ["env_fabletown_woodlandscell_woodsman_cs_revealwoodystuff_goodcop_1"] = { { t = 8.6, text = "Crane empties a box onto the bed: a bottle of bourbon and a pack of cigarettes." } },
  ["env_fabletown_woodlandscell_woodsman_cs_revealwoodystuff_badcop_1"] = { { t = 8.6, text = "Crane empties a box onto the bed: a bottle of bourbon and a pack of cigarettes." } },
  -- The straps (action_bigbyLoosensWoodsmanStraps / action_bigbyTightensWoodsmanStraps at 0 s).
  ["env_fabletown_woodlandscell_woodsman_use_straps_4"] = "Bigby loosens the Woodsman's straps.",
  ["env_fabletown_woodlandscell_woodsman_use_straps_6"] = "Bigby tightens the Woodsman's straps.",
  -- The bottle. Label read from the picture above. GivesWoodsmanWhiskey animates Bigby, the Woodsman and the
  -- bottle on Bigby's wrist; SmashesBottleInWoodsmanFace breaks the bottle (shards), then
  -- woodsmansitchairtiedup_passingout at 3.6 s.
  ["env_fabletown_woodlandscell_woodsman_use_woodybooze_1"] = "Bigby takes the bottle.",
  ["env_fabletown_woodlandscell_woodsman_use_woodybooze_2"] = "Bigby reads the label: Fat Vic Bourbon Whiskey.",
  ["env_fabletown_woodlandscell_woodsman_use_woodybooze_17"] = { { t = 0.0, text = "Bigby unscrews the bottle's cap." }, { t = 12.2, text = "He sniffs the neck of the bottle." } },
  ["env_fabletown_woodlandscell_woodsman_use_woodybooze_5"] = "Bigby holds the bottle out to the Woodsman.",
  ["env_fabletown_woodlandscell_woodsman_use_woodybooze_14"] = { { t = 2.9, text = "Bigby makes the Woodsman drink from the bottle." } },
  ["env_fabletown_woodlandscell_woodsman_use_woodybooze_8"] = "Bigby uncorks the bottle and takes a sip.",
  ["env_fabletown_woodlandscell_woodsman_use_woodybooze_13"] = "Bigby puts the bottle down.",
  ["env_fabletown_woodlandscell_woodsman_use_woodybooze_7"] = { { t = 1.7, text = "Bigby smashes the bottle over the Woodsman's head!" }, { t = 3.5, text = "The Woodsman slumps in his chair." } },
  -- The cigarettes. GivesWoodsmanCigarette animates Bigby, the Woodsman and obj_cigaretteBigby in Bigby's hand
  -- (inhale at 1.1 s); BurnsWoodsmanHandWithCigarette sizzles at 1.1 s.
  ["env_fabletown_woodlandscell_woodsman_use_woodycigs_17"] = "Bigby takes the pack of cigarettes from the bed.",
  ["env_fabletown_woodlandscell_woodsman_use_woodycigs_16"] = "Bigby lights a cigarette with his lighter.",
  ["env_fabletown_woodlandscell_woodsman_use_woodycigs_4"] = "Bigby holds his cigarette out to the Woodsman.",
  ["env_fabletown_woodlandscell_woodsman_use_woodycigs_6"] = "Bigby puts his cigarette to the Woodsman's lips, and the Woodsman takes a puff.",
  ["env_fabletown_woodlandscell_woodsman_use_woodycigs_8"] = "Bigby burns the Woodsman's hand with his cigarette!",
  ["env_fabletown_woodlandscell_woodsman_use_woodycigs_9"] = "Bigby draws on his cigarette and blows out the smoke.",
  -- The photo (obj_policePhotoSnow; picture ReFables102_ar_txmesh obj_policePhotoSnow: Snow's severed head,
  -- eyes open, lying in a pool of blood). Shown to the Woodsman at 1.85 s of photosnowhead_4; the lines never
  -- say what it shows. photosnowhead_28: the blocks at 7.2 and 9.9 s lie past its end (4.22 s).
  ["env_fabletown_woodlandscell_use_photosnowhead_28"] = "Bigby picks up a photo lying on the table.",
  ["env_fabletown_woodlandscell_woodsman_use_photosnowhead_2"] = "Bigby holds the photo: a severed head with Snow's face, eyes open, in a pool of blood.",
  ["env_fabletown_woodlandscell_woodsman_use_photosnowhead_4"] = { { t = 1.7, text = "Bigby puts the photo in front of the Woodsman's eyes." } },
  -- Punches (action_bigbyPunchesWoodsmanFace at 0 s, impacts 0.5 s; spits with blood spurts in _59 and _65).
  ["env_fabletown_woodlandscell_woodsman_use_woody_58"] = "Bigby punches the Woodsman in the face.",
  ["env_fabletown_woodlandscell_woodsman_use_woody_59"] = { { t = 0.0, text = "Bigby punches the Woodsman hard in the face." }, { t = 3.5, text = "The Woodsman spits blood." } },
  ["env_fabletown_woodlandscell_woodsman_use_woody_60"] = "Bigby punches the Woodsman in the face.",
  ["env_fabletown_woodlandscell_woodsman_use_woody_61"] = "Bigby punches the Woodsman hard in the face.",
  ["env_fabletown_woodlandscell_woodsman_use_woody_65"] = { { t = 2.2, text = "The Woodsman spits blood." } },
  -- The Woodsman gives in, bad cop: spit at 20.1 s (sound 21.1 s).
  ["env_fabletown_woodlandscell_woodsman_cs_crackwoodybadcop_17"] = { { t = 20.9, text = "The Woodsman spits." } },
  -- Crane steps in, then turns away (turn180RightToWalk) and Bigby turns back (turnLeft135).
  ["env_fabletown_woodlandscell_woodsman_cs_craneescalates_2"] = { { t = 0.9, text = "Crane comes up to Bigby, who turns toward him." } },
  ["env_fabletown_woodlandscell_woodsman_cs_craneescalates_3"] = { { t = 9.2, text = "Crane walks away, and Bigby turns back." } },
  ["env_fabletown_woodlandscell_woodsman_cs_craneescalates_4"] = { { t = 9.6, text = "Crane walks away, and Bigby turns back." } },
  ["env_fabletown_woodlandscell_woodsman_cs_craneescalates_5"] = { { t = 2.6, text = "Crane walks away, and Bigby turns back." } },
  ["env_fabletown_woodlandscell_woodsman_cs_craneescalates_6"] = { { t = 8.1, text = "Crane walks away, and Bigby turns back." } },
  -- Good cop ending: Bluebeard's sarcastic clap, then he beats the Woodsman (blueBeardPunchesWoodsmanStomach at
  -- 8.1 s, impact 9.2 s; face at 15.2 s; mrToadGlamourGrabsBigbyArm at 6.9 s is borrowed: he grabs Bigby's arm),
  -- and Bigby pulls him off (action_bigbyPullsBluebeardOffDee, borrowed name). The fight follows (_fight dialog).
  ["env_fabletown_woodlandscell_woodsman_cs_woodygoodcopwin_2"] = "Bluebeard claps mockingly.",
  ["env_fabletown_woodlandscell_woodsman_cs_woodygoodcopwin_3"] = "Bluebeard claps mockingly.",
  ["env_fabletown_woodlandscell_woodsman_cs_woodygoodcopwin_9"] = { { t = 6.8, text = "Bluebeard pushes Bigby aside and punches the Woodsman in the stomach." }, { t = 15.1, text = "Then he punches him in the face." } },
  ["env_fabletown_woodlandscell_woodsman_cs_woodygoodcopwin_10"] = "Bluebeard punches the Woodsman in the stomach again. Bigby steps forward.",
  ["env_fabletown_woodlandscell_woodsman_cs_woodygoodcopwin_11"] = "Bluebeard punches the Woodsman in the stomach again. Bigby steps forward.",
  ["env_fabletown_woodlandscell_woodsman_cs_woodygoodcopwin_13"] = "Bluebeard punches the Woodsman in the stomach again. Bigby steps forward.",
  ["env_fabletown_woodlandscell_woodsman_cs_woodygoodcopwin_12"] = "Bigby grabs Bluebeard and pulls him off the Woodsman.",
  -- Bad cop ending: Bigby slams Crane into the wall (plaster_fall with the punch impact at 1.7 s, no pain sound from
  -- Crane), holds him there (Crane plays the borrowed woodsman_..._idle_bigbyHoldWoodsmanAgainstWall), then Snow
  -- walks in (bg_fabletown_woodlandsCell_snowEnters: Snow walks in, Bigby steps back and turns, fade-out 2.4 s
  -- after it starts; in _13 Snow already walks at 5.0 s, right after a fade-in). No line names her in these chores.
  ["env_fabletown_woodlandscell_woodsman_cs_woodybadcopwin_14"] = { { t = 0.4, text = "Bigby grabs Crane by the shirt and slams him against the wall." }, { t = 1.6, text = "He punches: plaster falls from the wall." } },
  ["env_fabletown_woodlandscell_woodsman_cs_woodybadcopwin_10"] = { { t = 5.2, text = "Snow enters the cell. Bigby lets go of Crane and turns around." } },
  ["env_fabletown_woodlandscell_woodsman_cs_woodybadcopwin_11"] = { { t = 6.3, text = "Snow enters the cell. Bigby lets go of Crane and turns around." } },
  ["env_fabletown_woodlandscell_woodsman_cs_woodybadcopwin_12"] = { { t = 4.3, text = "Bigby turns around: Snow enters the cell." } },
  ["env_fabletown_woodlandscell_woodsman_cs_woodybadcopwin_13"] = { { t = 4.9, text = "Snow enters the cell. Bigby lets go of Crane and turns around." } },
  -- env_fabletown_woodlandsCell and _woodsman: chores used by both interrogations (Dee or the Woodsman
  -- sits in the chair, so the prisoner is not named). End of the Bluebeard fight: cs_snowenters_1
  -- (Bigby pins Bluebeard) or _1_bluebeard (Bluebeard pins Bigby); vault door 0.7 s, Snow's walk ends
  -- 1.9 s, Bigby walks 9.0 s, Bufkin flies in 9.9 s and lands 15.1 s.
  ["env_fabletown_woodlandscell_cs_snowenters_1"] = { { t = 0.5, text = "The heavy door opens: Snow enters the cell." }, { t = 8.9, text = "Bigby lets go of Bluebeard and walks toward her." }, { t = 9.8, text = "Bufkin flies in at full speed." } },
  ["env_fabletown_woodlandscell_cs_snowenters_1_bluebeard"] = { { t = 0.5, text = "The heavy door opens: Snow enters the cell." }, { t = 8.9, text = "Bigby walks toward her." }, { t = 9.8, text = "Bufkin flies in at full speed." } },
  ["env_fabletown_woodlandscell_use_dee_72"] = "Bigby picks up a photo lying on the table.",
  -- env_businessoffice_questionTJ (episode 2): Snow's business office, Crapaud brings TJ, Bufkin, the Magic Mirror.
  -- Arrival. Toad and TJ stand at the mirror (background loops adv_businessoffice_toadinfrontofmirror and
  -- _kidtoadinfrontofmirror); Bigby and Snow walk until 11.9 s; Bufkin's wings 17.3 s, landing 19.0 s.
  ["env_businessoffice_questiontj_cs_enter_26"] = { { t = 0.5, text = "Bigby and Snow walk into the office. Farther on, Toad and TJ stand in front of the Magic Mirror." }, { t = 17.1, text = "Bufkin flies in and lands." }, { t = 21.2, text = "Snow walks up to him." } },
  ["env_businessoffice_questiontj_cs_enter_27"] = { { t = 0.0, text = "Bufkin flies in at top speed." } },
  -- Toad caught at the mirror (magicMirror_headEnter at 0.0 s, action_mrToadSurprizedByBigby at 4.1 s with
  -- look-behind motions). What the mirror showed him is not described: no timed block proves it.
  ["env_businessoffice_questiontj_cs_starttoadtj_2"] = { { t = 0.0, text = "The Mirror's face appears in front of Toad and TJ." }, { t = 3.9, text = "Toad jumps when he finds Bigby behind him." } },
  ["env_businessoffice_questiontj_cs_enter_2"] = { { t = 0.0, text = "Toad turns around and comes up to Bigby." }, { t = 2.8, text = "Snow joins them." } },
  ["env_businessoffice_questiontj_cs_enter_3"] = { { t = 0.0, text = "Toad turns around and comes up to Bigby." }, { t = 2.9, text = "Snow joins them." }, { t = 11.0, text = "Snow crouches down." } },
  ["env_businessoffice_questiontj_cs_enter_4"] = { { t = 0.0, text = "Toad turns toward Bigby." } },
  ["env_businessoffice_questiontj_cs_enter_5"] = { { t = 0.0, text = "Toad shrugs. Snow joins them." } },
  ["env_businessoffice_questiontj_cs_enter_10"] = { { t = 1.5, text = "TJ wipes his eyes, in tears." } },
  ["env_businessoffice_questiontj_cs_enter_11"] = { { t = 0.0, text = "Snow crouches down." } },
  ["env_businessoffice_questiontj_cs_enter_25"] = { { t = 26.4, text = "Snow crouches down." } },
  -- Convincing TJ. TJ plays Toad's walk motions (rule 5: described as TJ walking).
  ["env_businessoffice_questiontj_cs_convincetj_3"] = { { t = 1.1, text = "TJ takes a few steps." } },
  ["env_businessoffice_questiontj_cs_convincetj_4"] = { { t = 0.0, text = "TJ takes a few steps." } },
  ["env_businessoffice_questiontj_cs_talktotj_1"] = { { t = 3.5, text = "Bigby crouches down too." } },
  ["env_businessoffice_questiontj_cs_talktotj_9"] = { { t = 0.5, text = "TJ wipes his eyes." } },
  -- TJ's story.
  ["env_businessoffice_questiontj_cs_thestorybegins_12"] = { { t = 12.0, text = "Toad puts his hand on TJ's back." }, { t = 17.9, text = "TJ wipes his eyes and bursts into tears." } },
  ["env_businessoffice_questiontj_cs_thestorybegins_13"] = { { t = 0.9, text = "Bigby reaches out to TJ." }, { t = 2.6, text = "TJ backs away." } },
  ["env_businessoffice_questiontj_cs_thestorybegins_17"] = { { t = 0.2, text = "Toad pats TJ on the back." } },
  -- End of the story: Toad storms out (endOfTheStory_34, stormOut_*) or leaves calmly (theyLeave_*).
  ["env_businessoffice_questiontj_cs_endofthestory_34"] = { { t = 7.7, text = "Toad grabs TJ." } },
  ["env_businessoffice_questiontj_cs_stormout_1"] = { { t = 0.0, text = "Toad leads TJ away, an arm around him. Bigby follows them." } },
  ["env_businessoffice_questiontj_cs_stormout_6"] = { { t = 0.0, text = "Toad turns around." }, { t = 1.9, text = "He stamps his foot." } },
  ["env_businessoffice_questiontj_cs_stormout_2"] = { { t = 2.9, text = "Toad turns on his heel and leaves with TJ." } },
  ["env_businessoffice_questiontj_cs_stormout_3"] = { { t = 2.9, text = "Toad turns on his heel and leaves with TJ." } },
  ["env_businessoffice_questiontj_cs_stormout_4"] = { { t = 2.9, text = "Toad turns on his heel and leaves with TJ." } },
  ["env_businessoffice_questiontj_cs_theyleave_6"] = { { t = 2.8, text = "Toad pats TJ on the back." } },
  ["env_businessoffice_questiontj_cs_theyleave_7"] = { { t = 0.2, text = "Toad walks off with TJ, an arm around him." }, { t = 2.8, text = "Snow stands back up." } },
  -- After Toad leaves (magicMirror_headExit), Bufkin takes the box (obj_boxAutopsy..._Bufkin), fade at 10.2 / 13.8 s.
  ["env_businessoffice_questiontj_cs_theyleave_15"] = { { t = 0.0, text = "The Mirror's face disappears." } },
  ["env_businessoffice_questiontj_cs_byetj_5"] = { { t = 0.8, text = "The Mirror's face disappears." } },
  ["env_businessoffice_questiontj_cs_byetj_4"] = { { t = 2.0, text = "Snow walks away." } },
  ["env_businessoffice_questiontj_cs_byetj_2"] = { { t = 1.5, text = "Bigby and Snow set off." }, { t = 7.1, text = "Bufkin grabs a box and flies off with it." } },
  ["env_businessoffice_questiontj_use_snowbufkin_7"] = { { t = 0.4, text = "Bufkin takes off." }, { t = 5.0, text = "He grabs a box and carries it away." }, { t = 10.6, text = "Bigby and Snow set off." } },
  -- Crane arrives (marty_openDoorPushRight, a borrowed motion, and the door sounds at 0.0 s); time to go:
  -- Snow walks in timeToGo_10 (she comes along), not in timeToGo_9 (she stays).
  ["env_businessoffice_questiontj_cs_timetogo_1"] = { { t = 0.0, text = "Crane opens the door; the Mirror's face disappears." }, { t = 2.0, text = "Toad and TJ go out." }, { t = 7.3, text = "Crane walks toward Bigby and Snow." } },
  ["env_businessoffice_questiontj_cs_timetogo_2"] = { { t = 3.4, text = "Snow puts her hands on her hips." } },
  ["env_businessoffice_questiontj_cs_timetogo_9"] = { { t = 0.0, text = "Bigby leaves without Snow." } },
  ["env_businessoffice_questiontj_cs_timetogo_10"] = { { t = 0.0, text = "Bigby and Snow leave together." } },
  -- Things in the office. Tarot cards: pictures Fables102_ar_txmesh obj_cardTarotThreeOfSwords, obj_cardTarotMoon,
  -- obj_cardTarotHermit (agents obj_tarotCard*_bigby), turned over with the card sound at 0.7-0.9 s.
  -- The Moon: Bigby's line names it, so only the picture is said.
  -- The Book of Fables' double page (Fables102 obj_bookRecordsBusinessOfficeBPageLeft/Right): four hotspots,
  -- each "Observer" plays a chore with only Bigby's line; what each part of the picture shows.
  ["env_businessoffice_questiontj_use_beautybeastpicture_1"] = "In the picture, Beauty, in a red dress, holds out a horned beast's head to a man.",
  ["env_businessoffice_questiontj_use_faithpicture_1"] = "In the picture, Faith, wrapped in a donkey skin, stands between a dark-haired young man and a crowned king.",
  ["env_businessoffice_questiontj_use_bigbywoodsmanpicture_1"] = "In the picture, a big gray wolf bares its fangs. A woodsman raises his axe, near Little Red Riding Hood.",
  ["env_businessoffice_questiontj_use_snowpicture_1"] = "In the picture, Snow, apple in hand, surrounded by the seven dwarfs.",
  ["env_businessoffice_questiontj_use_snowpicture_2"] = "In the picture, Snow, apple in hand, surrounded by the seven dwarfs.",
  ["env_businessoffice_questiontj_use_tarotcards_1"] = { { t = 0.7, text = "Bigby turns over a tarot card: the Three of Swords, a red heart pierced by three swords, in the rain." } },
  ["env_businessoffice_questiontj_use_tarotcards_2"] = { { t = 0.6, text = "Bigby turns over a tarot card: a moon with a human face; below it, a dog and a wolf howl." } },
  ["env_businessoffice_questiontj_use_tarotcards_3"] = { { t = 0.7, text = "Bigby turns over a tarot card: the Hermit, a hooded, bearded old man leaning on a staff, a lantern in his hand." } },
  ["env_businessoffice_questiontj_use_bookoffables_1"] = { { t = 0.3, text = "Bigby leans over the book." } },
  ["env_businessoffice_questiontj_use_lamp_1"] = { { t = 2.0, text = "Bigby rubs the lamp." }, { t = 6.6, text = "He shrugs." } },
  -- Forsworn Knight: Remastered pictures ReBase_ar_txmesh ForswornKnight_01 and forswornTex (an armour hanging
  -- from a rope). The chore name exists in all five episodes: episode-2-only key.
  ["102:env_businessoffice_use_forswornknight_1"] = { { t = 0.0, text = "Bigby stops in front of a knight's suit of armor, hanging from the end of a rope." } },
  -- The Magic Mirror. magicMirror_headEnter / headExit = the face appears / disappears (as in episode 1).
  ["env_businessoffice_questiontj_use_magicmirror_2"] = { { t = 1.3, text = "The Mirror's face appears." } },
  ["env_businessoffice_questiontj_use_magicmirror_16"] = { { t = 0.2, text = "The Mirror's face appears." } },
  ["env_businessoffice_questiontj_use_magicmirror_8"] = { { t = 0.0, text = "The Mirror's face disappears." } },
  -- Visions: a 3D character in front of a flat backdrop set by the chore (texture named in the chore file,
  -- picture in Fables102_ar_txmesh). Placed just before the character's first animation.
  -- _9: Woodsman, lee_drinkBooze (borrowed) 7.6 s, obj_bottleWhiskeyFatVicRemovableCap, obj_magicMirror_alleyWoodsman_flat.
  -- _10: Dee, first animation 5.5 s, obj_magicMirror_apartmentBigby_flat and Bigby's fridge objects; his two
  -- overlapping actions (deeLiftsUpBed, deeSwattingFlies, no bed object) are left out.
  -- _11: Dum, beastSitA (borrowed) 6.5 s, obj_carCrane, obj_magicMirror_streetSidewalk_flat (a road seen from above).
  -- _13: Holly, hollyCleansGlassesOffBar 7.4 s, Trip Trap taps, obj_magicMirror_barTripTrap_flat. _12 (Lily): refused, nothing shown.
  ["env_businessoffice_questiontj_use_magicmirror_9"] = { { t = 7.4, text = "The mirror shows the Woodsman in an alley, at night. He drinks whiskey straight from the bottle." } },
  ["env_businessoffice_questiontj_use_magicmirror_10"] = { { t = 5.3, text = "The mirror shows Dee, in Bigby's apartment." } },
  ["env_businessoffice_questiontj_use_magicmirror_11"] = { { t = 6.3, text = "The mirror shows Dum, sitting, on a street where a car is parked." } },
  ["env_businessoffice_questiontj_use_magicmirror_13"] = { { t = 7.2, text = "The mirror shows Holly at the Trip Trap, behind the bar, collecting glasses." } },
  -- env_witchingwellexamination: arrival at the Witching Well, the body on the table.
  ["env_witchingwellexamination_cs_enter_9"] = { { t = 0.0, text = "Bigby and Snow enter a room with rock walls. Bufkin flies in, a box in his arms." } },
  ["env_witchingwellexamination_cs_enter_2"] = { { t = 0.0, text = "On an examination table lies the body of a woman who looks like Snow, in a stained beige coat. Snow comes closer, arms crossed." } },
  -- env_witchingwellexamination: the well. Its inside, from the Remastered concept art (Bonus gallery 071,
  -- "Puits Enchanté remasterisé"): only darkness with a faint purple glow, no bottom in sight.
  ["env_witchingwellexamination_use_witchingwell_1"] = { { t = 0.0, text = "Bigby leans over the old stone well and looks down: there is only darkness, tinged with a faint purple glow." } },
  -- env_witchingwellexamination: examining the body (head, neck, brooch, ankles).
  ["env_witchingwellexamination_use_head_1"] = { { t = 5.8, text = "Bigby pries the body's jaws apart and looks into its mouth." } },
  ["env_witchingwellexamination_use_head_2"] = { { t = 4.7, text = "Bigby pries the body's jaws apart and looks into its mouth." } },
  ["env_witchingwellexamination_use_neckmark_1"] = { { t = 0.0, text = "Bigby examines the wound on the neck." } },
  ["env_witchingwellexamination_use_neckmark_2"] = { { t = 0.0, text = "Bigby examines the wound on the neck." } },
  ["env_witchingwellexamination_use_neckmark_4"] = { { t = 0.0, text = "Bigby leans down and sniffs the body's neck." } },
  ["env_witchingwellexamination_use_neckmark_5"] = { { t = 0.0, text = "Bigby leans down and sniffs the body's neck." } },
  ["env_witchingwellexamination_use_brooch_1"] = { { t = 0.8, text = "Bigby unpins a brooch from the body and hands it to Snow: a brass piece of jewelry made of loops and spirals." } },
  ["env_witchingwellexamination_use_brooch_2"] = { { t = 0.9, text = "Bigby unpins a brooch from the body and hands it to Snow: a brass piece of jewelry made of loops and spirals." } },
  ["env_witchingwellexamination_use_brooch_3"] = { { t = 0.8, text = "Bigby unpins a brooch from the body and hands it to Snow: a brass piece of jewelry made of loops and spirals." } },
  ["env_witchingwellexamination_use_ropemark_1"] = { { t = 0.0, text = "Bigby looks at the body's ankles." } },
  -- env_witchingwellexamination: the clenched fist.
  ["env_witchingwellexamination_use_fist_2"] = { { t = 8.3, text = "Bigby tries to pry open the clenched fingers, without success." } },
  ["env_witchingwellexamination_use_fist_4"] = { { t = 0.0, text = "Bigby takes the body's hand and forces the fingers." } },
  ["env_witchingwellexamination_logic_fiststrugglefinish_1"] = { { t = 0.0, text = "The fingers give way. In the palm, small crushed purple flowers." } },
  ["env_witchingwellexamination_use_purplelilacs_2"] = { { t = 0.0, text = "Bigby takes the flowers." } },
  -- env_witchingwellexamination: the coat buttons, Snow opens the coat, Crane arrives.
  ["env_witchingwellexamination_cs_noticebuttons_1"] = { { t = 0.4, text = "Snow leans over the body and points." } },
  ["env_witchingwellexamination_cs_noticebuttons_6"] = { { t = 19.9, text = "Snow leans in and touches the coat's buttons." }, { t = 24.7, text = "She points at one." } },
  ["env_witchingwellexamination_use_coatbuttons_1"] = { { t = 0.0, text = "Snow opens the body's coat herself. Underneath, blue lingerie with a snowflake pattern." } },
  ["env_witchingwellexamination_cs_seeinsidecoat_3"] = { { t = 0.0, text = "Snow steps back a few paces and turns away." } },
  ["env_witchingwellexamination_cs_seeinsidecoat_9"] = { { t = 2.7, text = "Crane arrives. Snow turns around, then steps aside." } },
  ["env_witchingwellexamination_cs_seeinsidecoat_10"] = { { t = 2.8, text = "Crane arrives and crosses his arms. Snow turns around." } },
  -- env_witchingwellexamination: the pockets, the perfume (note read on obj_perfumeBottleSnow) and the cylinder.
  ["env_witchingwellexamination_use_pocket1_4"] = { { t = 0.0, text = "Bigby takes a purple perfume bottle out of the pocket. A paper is stuck to it, handwritten: Use this." } },
  ["env_witchingwellexamination_use_pocket1_6"] = { { t = 0.1, text = "Bigby sniffs the bottle." } },
  ["env_witchingwellexamination_use_pocket1_9"] = { { t = 0.0, text = "Bigby searches a coat pocket." } },
  ["env_witchingwellexamination_use_pocket1_10"] = { { t = 0.0, text = "Bigby searches a coat pocket." } },
  ["env_witchingwellexamination_use_pocket2_1"] = { { t = 0.0, text = "Bigby searches a coat pocket." } },
  ["env_witchingwellexamination_use_pocket2_2"] = { { t = 0.0, text = "Bigby searches a coat pocket." } },
  ["env_witchingwellexamination_cs_findcylinder_1"] = { { t = 0.0, text = "Bigby holds a cylinder taken from the pocket, made of rings painted with patterns and closed by a lid." } },
  ["env_witchingwellexamination_cs_findcylinder_7"] = { { t = 0.3, text = "Bigby shakes the cylinder." } },
  ["env_witchingwellexamination_cs_findcylinder_15"] = { { t = 0.4, text = "Bigby turns the cylinder's rings." } },
  ["env_witchingwellexamination_cs_opencylinder_2"] = { { t = 0.0, text = "The aligned rings form a picture: a white animal leaping between black branches." }, { t = 2.8, text = "The lid opens with a click." }, { t = 4.6, text = "Bigby tips the cylinder over: out come a rolled-up photo and a lock of black hair." } },
  -- env_witchingwellexamination: the body changes (the lines then say a troll, later Lily).
  ["env_witchingwellexamination_cs_breakglamour_20"] = { { t = 0.3, text = "A flash, a cloud of dust: the body transforms. Grayish skin, a wide wrinkled face, horns on the head." }, { t = 2.6, text = "Snow puts her hand to her mouth, Bufkin flies up and Crane jumps." } },
  ["env_witchingwellexamination_cs_breakglamour_1"] = { { t = 0.7, text = "Bufkin leans in for a better look, hands on his knees." } },
  ["env_witchingwellexamination_cs_breakglamour_21"] = { { t = 0.0, text = "On the body's ankle, a tattoo: a sprig of holly." } },
  -- env_witchingwellexamination: the photo and the lock of hair from the cylinder.
  ["env_witchingwellexamination_use_cu_snowphoto_5"] = { { t = 0.0, text = "Bigby unrolls the photo: Snow smiles in it, a woman's hand on her shoulder. The right side is torn off." }, { t = 4.0, text = "Snow takes it from his hands." } },
  ["env_witchingwellexamination_use_cu_snowphoto_6"] = { { t = 0.0, text = "Bigby unrolls the photo: Snow smiles in it, a woman's hand on her shoulder. The right side is torn off." }, { t = 5.0, text = "Snow takes it from his hands." } },
  ["env_witchingwellexamination_use_cu_lockofhair_5"] = { { t = 0.0, text = "Bigby takes the lock of black hair." }, { t = 4.9, text = "He sniffs it." } },
  ["env_witchingwellexamination_use_cu_lockofhair_6"] = { { t = 0.0, text = "Bigby takes the lock of black hair." }, { t = 3.3, text = "He sniffs it." } },
  -- env_witchingwellexamination: leaving.
  ["env_witchingwellexamination_cs_breakglamour2_44"] = { { t = 7.4, text = "Snow and Bigby set off." } },
  ["env_witchingwellexamination_cs_breakglamour2_23"] = { { t = 0.0, text = "Bigby walks away alone. Snow stays behind, arms crossed." } },
  ["env_witchingwellexamination_cs_breakglamour2_24"] = { { t = 0.0, text = "Bigby and Snow leave together. Crane crosses his arms." } },
  -- env_triptrapbar_confrontation (episode 2): the Trip Trap bar, Holly, Gren, Jack, then Snow
  -- Arrival (barTalk1): Holly looks for the darts, Bigby comes in; Jack's look (brief) in the silent gap after Bigby's entrance
  ["env_triptrapbar_confrontation_cs_bartalk1_1"] = { { t = 0.0, text = "At the Trip Trap, Holly rummages behind the bar." }, { t = 20.0, text = "Bigby comes in, drops his cigarette and crushes it underfoot." }, { t = 23.8, text = "Jack is a brown-haired man in a white tank top with a red star, under a denim vest." } },
  ["env_triptrapbar_confrontation_cs_bartalk1_6"] = { { t = 3.0, text = "Holly clears the glasses off the bar." } },
  ["env_triptrapbar_confrontation_cs_bartalk1_8"] = "Jack comes up to Bigby and puts an arm around his shoulders.",
  -- The news (newsBroke): "[Mettre Jack à la porte]" branch (10, 11, then 18 or 40, then 19), Holly's reaction (30), Jack backs off when he stays (31)
  ["env_triptrapbar_confrontation_cs_newsbroke_10"] = "Bigby grabs Jack by the shirt.",
  ["env_triptrapbar_confrontation_cs_newsbroke_11"] = "Bigby throws him against the wall.",
  ["env_triptrapbar_confrontation_cs_newsbroke_18"] = { { t = 0.3, text = "Bigby pushes Jack toward the door." } },
  ["env_triptrapbar_confrontation_cs_newsbroke_19"] = { { t = 5.6, text = "Jack leaves the bar." } },
  ["env_triptrapbar_confrontation_cs_newsbroke_30"] = { { t = 0.5, text = "Holly turns away." } },
  ["env_triptrapbar_confrontation_cs_newsbroke_31"] = { { t = 11.8, text = "Jack turns away." } },
  -- Gren's anger (angryStuff): the crushed bottle, then Holly leaves the counter
  ["env_triptrapbar_confrontation_cs_angrystuff_12"] = { { t = 4.6, text = "Gren gets up from his stool and paces." }, { t = 15.7, text = "Holly crushes a bottle in her hand." } },
  ["env_triptrapbar_confrontation_cs_angrystuff_27"] = { { t = 1.3, text = "Holly straightens up and turns away from the bar." } },
  -- Snow (snowHelp): Holly sits at a table; Snow already there (1) or coming in (2); the brooch (19, picture obj_broochBrass)
  ["env_triptrapbar_confrontation_cs_snowhelp_1"] = { { t = 0.6, text = "Holly goes to sit at a table, wearily." } },
  ["env_triptrapbar_confrontation_cs_snowhelp_2"] = { { t = 1.2, text = "Holly goes to sit at a table, wearily." }, { t = 7.0, text = "Snow comes into the bar." } },
  ["env_triptrapbar_confrontation_cs_snowhelp_11"] = "Snow walks up to Holly.",
  ["env_triptrapbar_confrontation_cs_snowhelp_19"] = { { t = 8.4, text = "Snow steps forward and holds out a copper wire brooch to Holly." }, { t = 18.0, text = "Holly takes the brooch." } },
  -- Questions to Holly (bigbyQuestions): Gren goes out alone (3) or with Jack (2), Holly drinks
  ["env_triptrapbar_confrontation_cs_bigbyquestions_3"] = { { t = 1.4, text = "Gren heads for the door and leaves the bar." } },
  ["env_triptrapbar_confrontation_cs_bigbyquestions_2"] = { { t = 1.4, text = "Gren heads for the door." }, { t = 5.2, text = "Jack follows him, and they both leave the bar." } },
  ["env_triptrapbar_confrontation_cs_bigbyquestions_4"] = { { t = 7.2, text = "Holly drinks a glass of whiskey." }, { t = 15.5, text = "Then she sits down." } },
  -- Ending: Holly gets up (2, 4, 5; in 3 the chair sound lies past the chore's end), everyone leaves, fade out (9)
  ["env_triptrapbar_confrontation_cs_ending_2"] = { { t = 19.2, text = "Holly gets up." } },
  ["env_triptrapbar_confrontation_cs_ending_4"] = { { t = 11.0, text = "Holly gets up." } },
  ["env_triptrapbar_confrontation_cs_ending_5"] = { { t = 8.3, text = "Holly gets up." } },
  ["env_triptrapbar_confrontation_cs_ending_6"] = "Holly walks away.",
  ["env_triptrapbar_confrontation_cs_ending_9"] = { { t = 0.0, text = "Snow leaves." }, { t = 5.6, text = "Bigby leaves too." } },
-- env_puddinpie, part "Pudding N Pie": the taxi, Viviane at the door, the club, Georgie and the dancer, the questions.
["env_puddinpie_cs_enter_16"] = { { t = 1.0, text = "Night. Bigby sits in the back of a moving taxi." }, { t = 19.1, text = "The taxi stops. Leaning against a wall, a blonde woman with red lips, dressed in purple, smokes a cigarette." }, { t = 22.9, text = "Bigby gets out of the taxi." }, { t = 26.8, text = "The woman crushes her cigarette underfoot." } },
["env_puddinpie_cs_enter_8"] = { { t = 2.3, text = "Vivian turns to the door and unlocks it with a key." } },
["env_puddinpie_cs_enter_3"] = { { t = 0.0, text = "Vivian opens the door and, with a gesture, invites Bigby in." }, { t = 4.9, text = "Bigby goes in, and Vivian follows him." } },
["env_puddinpie_cs_enterclub_5"] = { { t = 2.0, text = "On stage, at a pole, a young woman dances: wavy brown hair, a white flower in her hair and a purple ribbon tied around her neck." } },
["env_puddinpie_cs_enterclub_7"] = { { t = 0.8, text = "Vivian turns on her heel." } },
-- Georgie's look: said where Bigby comes up to him (no line there); the boombox use reaches him without cs_georgie_sees_you_1.
["env_puddinpie_cs_georgie_sees_you_1"] = "Georgie, sitting, notices Bigby: a stocky man in a black hat, with tattooed arms and a teardrop tattooed under his eye.",
["env_puddinpie_use_boombox_1"] = { { t = 0.8, text = "Bigby presses a button on the boombox, next to Georgie: a stocky man in a black hat, with tattooed arms and a teardrop tattooed under his eye." } },
["env_puddinpie_cs_meet_georgie_2"] = { { t = 11.5, text = "Georgie turns on his boombox." } },
["env_puddinpie_cs_question_georgie_7"] = { { t = 0.2, text = "Bigby steps toward Georgie, ready to fight." } },
["env_puddinpie_cs_question_georgie_19"] = { { t = 8.9, text = "Georgie spits." } },
["env_puddinpie_cs_question_georgie_20"] = { { t = 1.5, text = "Bigby holds a small decorated cylinder under his nose." } },
["env_puddinpie_cs_question_georgie_21"] = { { t = 0.6, text = "Bigby holds a photo of Snow under his nose." } },
["env_puddinpie_cs_question_georgie_22"] = { { t = 0.5, text = "Bigby holds a lock of black hair under his nose." } },
["env_puddinpie_cs_question_georgie_24"] = { { t = 0.7, text = "Georgie presses a button on his boombox." }, { t = 8.6, text = "The dancer goes back to her pole." } },
["env_puddinpie_cs_question_georgie_5"] = "Georgie stands up.",
["env_puddinpie_cs_question_georgie_29"] = { { t = 0.9, text = "Bigby hits Georgie. The boombox falls and breaks." } },
["env_puddinpie_cs_question_georgie_31"] = "Georgie backs away and trips over his chair with a crash.",
["env_puddinpie_cs_question_georgie_6"] = { { t = 0.2, text = "Georgie turns back to his boombox." }, { t = 9.5, text = "The dancer leaves." } },
-- env_puddinpie, part "- Book" (findbook): Hans, the cricket bat, the smashing, the floor safe.
["env_puddinpie_cs_setup_for_walk_n_smash_1"] = { { t = 2.2, text = "A man with a broom comes over." }, { t = 5.3, text = "Georgie picks up his broken boombox." }, { t = 9.7, text = "He shoves it into the arms of the man with the broom." } },
["env_puddinpie_cs_setup_for_walk_n_smash_6"] = "Hans walks away, the boombox in his arms.",
["env_puddinpie_cs_setup_for_walk_n_smash_5"] = { { t = 0.0, text = "Hans puts the boombox on the bar." }, { t = 32.5, text = "Georgie grabs a cricket bat lying on the bar." }, { t = 38.1, text = "Bigby snatches the bat out of his hands." } },
["env_puddinpie_cs_walk_n_smash_5"] = { { t = 0.2, text = "Bigby walks along the bar, bat in hand. Hans steps aside." }, { t = 11.6, text = "Glasses fall off the bar and shatter." } },
["env_puddinpie_cs_walk_n_smash_3"] = { { t = 0.6, text = "With a swing of the bat, Bigby smashes the boombox on the bar." } },
["env_puddinpie_cs_walk_n_smash_33"] = { { t = 0.4, text = "With a swing of the bat, Bigby smashes the cigarette machine. Georgie leaps aside." }, { t = 5.0, text = "A pack of cigarettes falls out of the machine." } },
["env_puddinpie_cs_walk_n_smash_34"] = { { t = 1.0, text = "With a swing of the bat, Bigby smashes the television in a shower of sparks. Georgie ducks." } },
["env_puddinpie_cs_walk_n_smash_18"] = { { t = 1.9, text = "Bigby puts his foot on a keg." } },
["env_puddinpie_cs_walk_n_smash_14"] = { { t = 10.0, text = "Bigby pushes the keg aside." } },
["env_puddinpie_cs_walk_n_smash_35"] = { { t = 0.2, text = "Bigby kicks the keg over." } },
["env_puddinpie_cs_walk_n_smash_16"] = { { t = 7.0, text = "Bigby pushes the keg aside." } },
["env_puddinpie_cs_walk_n_smash_38"] = { { t = 0.2, text = "Bigby hits Georgie with the bat. Georgie doubles over, then spits." } },
["env_puddinpie_cs_walk_n_smash_36"] = { { t = 0.3, text = "With a swing of the bat, Bigby breaks the Pudding and Pie neon sign. Sparks fly." } },
["env_puddinpie_cs_walk_n_smash_28"] = { { t = 0.3, text = "Bigby advances, bat in hand; Georgie backs away." } },
["env_puddinpie_cs_walk_n_smash_37"] = { { t = 0.2, text = "Swinging the bat, Bigby smashes the DJ booth and knocks it over." }, { t = 9.5, text = "In the wreckage, Georgie picks up a Swan Lake cassette, a ballerina on the cover, and takes a key out of it." } },
["env_puddinpie_cs_walk_n_smash_31"] = { { t = 3.6, text = "Georgie takes a Swan Lake cassette from the DJ booth and takes a key out of it." } },
["env_puddinpie_cs_georgie_gives_up_new_4"] = { { t = 2.3, text = "Georgie crouches by the safe and opens it with the key." }, { t = 10.7, text = "He takes out a red booklet decorated with a butterfly and hands it to Bigby." } },
-- The floor safe close-up (the book, the money).
["env_puddinpie_use_floorsafe_2"] = "Bigby kneels in front of the floor safe.",
["env_puddinpie_use_appointmentbook_1"] = { { t = 0.2, text = "Bigby takes a red booklet decorated with a butterfly out of the safe." } },
["env_puddinpie_use_topcash_2"] = { { t = 0.2, text = "Bigby takes the cash." } },
["env_puddinpie_use_topcash_4"] = { { t = 2.3, text = "He puts it in his pocket." } },
["env_puddinpie_use_topcash_5"] = { { t = 0.3, text = "Bigby puts the cash back in the safe." } },
["env_puddinpie_use_bottomcash_3"] = { { t = 0.4, text = "Bigby takes the cash from the bottom of the safe." } },
["env_puddinpie_use_bottomcash_2"] = { { t = 2.3, text = "He puts it in his pocket." } },
["env_puddinpie_use_bottomcash_4"] = { { t = 0.3, text = "Bigby puts the cash back in the safe." } },
-- env_puddinpie, part "- Phone" (afterbook): the book on the bar, Georgie on the phone, the club.
-- Page of the book: Fables102 obj_bookAppointmentRedPagesB_detail (ReFables102 obj_puddingNPieBookAppointmentRedPagest_lines):
-- "Name(s) / Place/Time", e.g. "Lily (Snow White) - Mr. Smith - 207".
["env_puddinpie_cs_confront_georgie_1"] = { { t = 0.0, text = "Bigby opens the booklet on the bar: appointments, each with a first name, a client and a number. Next to Lily's name, in parentheses: Snow White." }, { t = 32.1, text = "The dancer opens a door a crack and peeks out." }, { t = 50.5, text = "Georgie holds a cell phone to his ear. Bigby walks away." } },
["env_puddinpie_use_georgie_11"] = "Georgie is still on the phone.",
["env_puddinpie_use_georgie_12"] = { { t = 0.5, text = "Still on the phone, Georgie signals to him with a finger." } },
["env_puddinpie_use_georgie_13"] = { { t = 0.5, text = "Still on the phone, Georgie signals to him with a finger." } },
["env_puddinpie_use_hans_2"] = "Hans keeps sweeping.",
["env_puddinpie_use_packofcigarettes_8"] = { { t = 0.6, text = "Bigby picks up a pack of cigarettes from the wreckage of the machine." } },
["env_puddinpie_use_packofcigarettes_6"] = { { t = 0.2, text = "He takes out a cigarette and lights it with his lighter." } },
["env_puddinpie_use_backstagedoor_1"] = "Bigby opens the backstage door and goes through.",
["env_puddinpie_use_doortoclub_1"] = "Bigby pushes the door open and goes back into the club.",
-- The dressing room: the cubbies (name tags ReBase env_nameTagsPuddingNPieShelves; Faith's things are obj_*Faith), the note, the make-up.
["env_puddinpie_use_cubby_1"] = "Bigby stops in front of a cubby, Faith's.",
["env_puddinpie_use_cubbylily_1"] = "Bigby looks at Lily's cubby.",
["env_puddinpie_use_note_1"] = "Bigby picks up a small folded note and unfolds it.",
["env_puddinpie_use_cosmetics_1"] = "Bigby kneels in front of some makeup.",
["env_puddinpie_use_cosmetics_3"] = "Bigby picks up a compact.",
["env_puddinpie_use_jewelrybox_1"] = "Bigby examines a jewelry box.",
["env_puddinpie_use_makeupcase_1"] = "Bigby looks at a makeup case.",
-- Nerissa, the appointment, the key (key tag: Fables102 obj_keyOpenArmsLobbyUpstairs_detail, "OPEN ARMS 204";
-- last line of the book's page: "Nerissa - Mr. Knight - 204").
["env_puddinpie_cs_nerissa_24"] = "In the dressing room, the dancer sits in front of a mirror, doing her makeup.",
["env_puddinpie_cs_nerissa_book_1"] = { { t = 0.1, text = "Bigby sets the open booklet in front of Nerissa and points at a page." } },
["env_puddinpie_cs_nerissa_makeadate_1"] = { { t = 2.2, text = "Nerissa takes a pen and writes in the booklet. On the last line: Nerissa, Mr. Knight, 204." } },
["env_puddinpie_cs_nerissa_makeadate_2"] = { { t = 0.6, text = "Bigby takes out some bills and lays them one by one in front of Nerissa." }, { t = 8.7, text = "Nerissa takes the money and stands up." } },
["env_puddinpie_cs_nerissa_makeadate_3"] = { { t = 0.6, text = "Bigby takes out some bills and lays them one by one in front of Nerissa." }, { t = 6.3, text = "Nerissa takes the money and stands up." } },
["env_puddinpie_cs_nerissa_makeadate_11"] = { { t = 0.6, text = "Bigby takes out some bills and lays them one by one in front of Nerissa." }, { t = 9.4, text = "Nerissa takes the money and stands up." } },
["env_puddinpie_cs_nerissa_doesitforyou_1"] = { { t = 0.0, text = "Nerissa writes in the booklet. On the last line: Nerissa, Mr. Knight, 204." }, { t = 3.9, text = "She takes money from her things and stands up." } },
["env_puddinpie_cs_nerissa_key_1"] = { { t = 3.6, text = "Georgie hands Nerissa a key." }, { t = 9.6, text = "She comes back into the dressing room and holds the key out to Bigby. On the tag: Open Arms, and the number 204." } },
["env_puddinpie_cs_nerissa_key_2"] = { { t = 0.6, text = "Outside, Bigby leaves the club, key in hand, and turns it over in his fingers." }, { t = 5.1, text = "He slowly walks away." }, { t = 8.6, text = "A door opens: a man holds it, and a woman steps out, smoking." }, { t = 14.0, text = "She throws her arms around his neck and strokes his cheek." }, { t = 19.3, text = "Then they walk away." }, { t = 25.2, text = "Bigby stops and turns to watch them." }, { t = 28.9, text = "Then he goes on his way." } },
  -- env_openarms: the Open Arms lobby, Belle at the reception.
  -- Rates sign: Fables102_ar_txmesh env_openArmsLobbyWallArtB_text ("WELCOME TO THE OPEN ARMS HOTEL
  -- RATES": single $35, M suite $53, double $65, hourly $15, extra adults $15.00 each).
  -- Cola machine: Fables102_ar_txmesh env_openArmsLobbyVendingC / VendingCSign ("COLA").
  -- Bigby's key: Fables102_ar_txmesh obj_keyOpenArmsLobbyUpstairs_detail (wooden tag "OPEN ARMS 204");
  -- the same key object unlocks room 204 in env_openarmsupstairs_use_room204_1.
  ["env_openarms_cs_enter_1"] = { { t = 1.0, text = "Bigby pushes the door open and enters the hotel lobby." }, { t = 5.0, text = "He takes out a cigarette and lights it." } },
  ["env_openarms_use_ratessign_1"] = "The Open Arms Hotel rates board: single room 35 dollars, double 65, suite 53, or 15 dollars an hour.",
  ["env_openarms_use_stairs_1"] = { { t = 1.3, text = "Bigby turns back." } },
  ["env_openarms_use_stairs_5"] = "Bigby crosses his arms, without answering.",
  ["env_openarms_use_lobbybell_1"] = { { t = 0.0, text = "Bigby taps the bell on the counter." }, { t = 2.2, text = "The back room door opens, and someone comes in." } },
  ["env_openarms_use_fan_1"] = "Bigby turns off the fan.",
  ["env_openarms_use_fan_2"] = "Bigby turns on the fan.",
  ["env_openarms_use_colamachine_1"] = { { t = 0.0, text = "A drink vending machine, marked Cola." }, { t = 1.6, text = "Bigby draws on his cigarette." } },
  ["env_openarms_use_phone_1"] = { { t = 1.4, text = "Bigby crouches in front of the pay phone." } },
  -- env_openarms: the talk with Belle.
  ["env_openarms_cs_beautyintro_1"] = { { t = 0.0, text = "Behind the window, Beauty leans on the counter." }, { t = 3.0, text = "She slides the window open." } },
  ["env_openarms_cs_beautytalk_22"] = { { t = 1.3, text = "Bigby puts his hotel key on the counter, the one for room 204." } },
  ["env_openarms_cs_beautytalk2_20"] = { { t = 18.5, text = "Beauty raises a hand to her head." } },
  ["env_openarms_cs_beautytalk_15"] = { { t = 9.2, text = "Bigby shrugs." } },
  ["env_openarms_cs_scenecapper_1"] = { { t = 0.0, text = "Bigby drops his cigarette and crushes it underfoot." }, { t = 1.5, text = "He turns to leave." } },
  ["env_openarms_cs_scenecapper_6"] = { { t = 5.3, text = "Beauty comes out through the office door and joins Bigby." }, { t = 14.1, text = "They go up the stairs together." } },
  -- env_openArmsUpstairs: the hallway with Belle, before the fight.
  ["env_openarmsupstairs_cs_enter_1"] = { { t = 0.0, text = "Beauty and Bigby walk down the upstairs hallway." } },
  ["env_openarmsupstairs_cs_enter_7"] = { { t = 1.9, text = "Beauty crosses her arms and waits." } },
  -- Doors: "Observer" (camera shot, no line), listening, knocking.
  ["env_openarmsupstairs_use_room203_1"] = "The closed door of room 203.",
  ["env_openarmsupstairs_use_room205_1"] = "The closed door of room 205.",
  ["env_openarmsupstairs_use_room206_1"] = "The closed door of room 206.",
  ["env_openarmsupstairs_use_room207_2"] = "The closed door of room 207.",
  ["env_openarmsupstairs_use_room203_2"] = "Bigby puts his hand on the door and listens.",
  ["env_openarmsupstairs_use_room205_2"] = "Bigby puts his hand on the door and listens.",
  ["env_openarmsupstairs_use_room206_2"] = "Bigby presses his ear to the door.",
  ["env_openarmsupstairs_use_room207_3"] = "Bigby presses his ear to the door.",
  ["env_openarmsupstairs_use_room203_3"] = "Bigby knocks on the door.",
  ["env_openarmsupstairs_use_room205_3"] = "Bigby knocks on the door.",
  ["env_openarmsupstairs_use_room206_3"] = "Bigby knocks on the door.",
  ["env_openarmsupstairs_use_room207_4"] = "Bigby knocks on the door.",
  ["env_openarmsupstairs_use_room207_5"] = { { t = 1.4, text = "Beauty comes to stand in front of the door." } },
  -- Locked doors and Belle's key.
  ["env_openarmsupstairs_ask_to_open_door_1"] = { { t = 0.4, text = "Bigby tries to open the door: it is locked." } },
  ["env_openarmsupstairs_ask_to_open_door_23"] = { { t = 0.4, text = "Bigby tries to open the door: it is locked." } },
  ["env_openarmsupstairs_ask_to_open_door_28"] = { { t = 0.4, text = "Bigby tries to open the door: it is locked." } },
  ["env_openarmslobbyupstairs_asktoopendoor_room205_1"] = { { t = 0.4, text = "Bigby tries to open the door: it is locked." } },
  ["env_openarmslobbyupstairs_asktoopendoor_room206_1"] = { { t = 0.4, text = "Bigby tries to open the door: it is locked." } },
  ["env_openarmsupstairs_ask_to_open_door_20"] = "Beauty steps toward the door, and Bigby steps back.",
  ["env_openarmsupstairs_ask_to_open_door_37"] = "Beauty steps toward the door, and Bigby steps back.",
  ["env_openarmsupstairs_ask_to_open_door_38"] = "Beauty steps toward the door, and Bigby steps back.",
  ["env_openarmsupstairs_ask_to_open_door_21"] = "Beauty steps toward the door.",
  ["env_openarmsupstairs_ask_to_open_door_22"] = "Beauty steps toward the door.",
  ["env_openarmsupstairs_check_generic_room_7"] = { { t = 1.3, text = "Beauty unlocks the door with her key and opens it." }, { t = 4.5, text = "She steps aside and crosses her arms." } },
  ["env_openarmsupstairs_check_generic_room_8"] = { { t = 1.3, text = "Beauty unlocks the door with her key and opens it." }, { t = 4.3, text = "She steps aside and crosses her arms." } },
  ["env_openarmsupstairs_check_generic_room_5"] = { { t = 1.3, text = "Beauty unlocks the door with her key and opens it." }, { t = 4.5, text = "She steps aside." } },
  ["env_openarmsupstairs_check_generic_room_6"] = { { t = 1.3, text = "Beauty unlocks the door with her key and opens it." }, { t = 4.3, text = "She steps aside." } },
  ["env_openarmsupstairs_check_generic_room_4"] = { { t = 1.3, text = "Beauty unlocks the door with her key." }, { t = 4.5, text = "She steps aside." } },
  ["env_openarmsupstairs_check_generic_room_18"] = "Bigby glances into the room.",
  ["env_openarmsupstairs_check_generic_room_28"] = "Bigby glances into the room.",
  ["env_openarmsupstairs_check_generic_room_22"] = { { t = 0.5, text = "Bigby opens the door: inside, a man and a woman." } },
  -- Room 204 (Bigby's key). The bed: Fables102_ar_txmesh env_blanketGenericOpenArmsLobbyUpstairs
  -- (pink blanket, large brown stain); the "Generic" room set is room 204 (its door is
  -- obj_doorRoomGenericOpenArmsLobbyUpstairs in use_room204_1 and bigbyexitroom204).
  ["env_openarmsupstairs_use_room204_1"] = { { t = 1.0, text = "Bigby unlocks the door of room 204 with his key." }, { t = 3.8, text = "The door opens. Bigby and Beauty enter the room." } },
  ["env_openarmsupstairs_use_bed204_1"] = "On the bed, a pink blanket with a large brown stain.",
  ["adv_openarmsupstairs_bigbyexitroom204"] = "Bigby leaves the room, and the door closes.",
  -- env_openArmsUpstairs_fight: Belle tries room 207, Bête arrives (his look, human form:
  -- ReBase sk54_beast_glamoured_*), the quarrel.
  ["env_openarmsupstairs_fight_cs_enter_1"] = { { t = 0.0, text = "Beauty tries to open the door of 207 with her key." }, { t = 8.6, text = "Beast comes down the hallway: a brown-haired man in a dark gray V-neck sweater and beige pants." }, { t = 15.6, text = "Beauty walks toward Beast." }, { t = 19.2, text = "Beast paces." } },
  ["env_openarmsupstairs_fight_cs_enter_2"] = { { t = 2.6, text = "Beauty puts her hand on Bigby's shoulder. Beast holds his head in his hands." } },
  ["env_openarmsupstairs_fight_cs_enter_3"] = { { t = 3.9, text = "Beauty puts her hand on Bigby's shoulder. Beast holds his head in his hands." } },
  ["env_openarmsupstairs_fight_cs_enter_4"] = { { t = 2.3, text = "Beauty puts her hand on Bigby's shoulder. Beast holds his head in his hands." } },
  ["env_openarmsupstairs_fight_cs_enter_5"] = { { t = 0.8, text = "Beauty puts her hand on Bigby's shoulder. Beast holds his head in his hands." } },
  ["env_openarmsupstairs_fight_cs_enter_7"] = { { t = 6.0, text = "Beast charges at Bigby and grabs him by the collar." } },
  ["env_openarmsupstairs_fight_cs_enter_8"] = { { t = 3.4, text = "Beast lets go of Bigby, and they step back." } },
  ["env_openarmsupstairs_fight_cs_enter_9"] = { { t = 3.4, text = "Beast lets go of Bigby, and they step back." } },
  ["env_openarmsupstairs_fight_cs_enter_10"] = { { t = 3.4, text = "Beast lets go of Bigby, and they step back." } },
  ["env_openarmsupstairs_fight_cs_enter_11"] = { { t = 2.3, text = "Beast lets go of Bigby, and they step back." } },
  -- Fight: punch, claws.
  ["env_openarmsupstairs_fight_timer_beastpunch_1"] = "Beast throws a punch!",
  ["env_openarmsupstairs_fight_fail_beastpunch_1"] = "Beast punches Bigby in the face.",
  ["env_openarmsupstairs_fight_timer_beastclaws_1"] = { { t = 4.9, text = "Beast slashes with his claws!" } },
  ["env_openarmsupstairs_fight_fail_beastclaws_1"] = { { t = 0.0, text = "Beast's claws slash Bigby. Beauty holds Beast back." }, { t = 8.8, text = "Beast lunges at Bigby." } },
  -- Fight: the struggle and the throws (radiator on one side; on the other, the hallway's
  -- stained-glass panel: obj_stainedGlassFrameOpenArmsLobbyUpstairs, picture Fables102_ar_txmesh
  -- env_stainedGlassFrameOpenArmsLobbyUpstairs, although the action names say "Mirror").
  ["env_openarmsupstairs_fight_timer_strugglebeast_1"] = "Bigby and Beast grapple!",
  ["env_openarmsupstairs_fight_timer_strugglebeastsecond_1"] = "They grapple again!",
  ["env_openarmsupstairs_fight_strugglewallthrow_1"] = "Bigby grabs Beast: where to throw him?",
  ["env_openarmsupstairs_fight_use_beastrighttoss_1"] = "Bigby throws Beast against the radiator.",
  ["env_openarmsupstairs_fight_use_beastlefttoss_1"] = "Bigby throws Beast against the stained glass, which shatters.",
  ["env_openarmsupstairs_fight_use_beastrighttoss_2"] = { { t = 0.6, text = "Bigby grabs Beast and lifts him up against the wall." } },
  ["env_openarmsupstairs_fight_use_beastlefttoss_2"] = { { t = 0.6, text = "Bigby grabs Beast and lifts him up against the wall." } },
  ["env_openarmsupstairs_fight_use_beastrighttoss_3"] = "Beauty steps between them, and Bigby backs off. Beast gets up.",
  ["env_openarmsupstairs_fight_use_beastlefttoss_3"] = { { t = 0.0, text = "Beauty steps between them, and Bigby backs off. Beast gets up." }, { t = 2.3, text = "Beast staggers." } },
  ["env_openarmsupstairs_fight_fail_beaststruggle_1"] = { { t = 0.0, text = "Beast throws Bigby against the radiator." }, { t = 1.6, text = "Beast lifts him by the collar." } },
  ["env_openarmsupstairs_fight_fail_beaststruggle_2"] = { { t = 0.0, text = "Beast throws Bigby against the stained glass, which shatters." }, { t = 1.5, text = "Beast lifts him up and hits him." } },
  ["env_openarmsupstairs_fight_fail_beaststruggle_3"] = "Beast grabs Bigby and sends him flying.",
  -- Fight: the pipe and the choke.
  ["env_openarmsupstairs_fight_timer_beastpipeswing_1"] = { { t = 0.7, text = "Beast rips a pipe off the wall!" }, { t = 4.0, text = "Pipe swing!" } },
  ["env_openarmsupstairs_fight_fail_beastpipeswing_1"] = "The pipe hits Bigby!",
  ["env_openarmsupstairs_fight_timer_beastchoke_2"] = { { t = 0.1, text = "Beast pins Bigby against the wall!" } },
  ["env_openarmsupstairs_fight_timer_beastchoke_1"] = "Beast chokes Bigby with the pipe!",
  ["env_openarmsupstairs_fight_use_beastface_1"] = { { t = 0.3, text = "Bigby claws Beast's face!" }, { t = 4.8, text = "Bigby pins him to the floor." } },
  ["env_openarmsupstairs_fight_fail_beastchoke_1"] = { { t = 3.3, text = "Bigby collapses." } },
  -- Fight: Bigby on top of Bête.
  ["env_openarmsupstairs_fight_timer_hitbeast_1"] = "Bigby holds Beast down.",
  ["env_openarmsupstairs_fight_use_beastpunch_1"] = "Bigby punches Beast. Blood spurts.",
  ["env_openarmsupstairs_fight_fail_hitbeast_1"] = { { t = 2.3, text = "Beast grabs a bottle and smashes it on Bigby, who falls." } },
  ["env_openarmsupstairs_fight_cs_punchsecondtimechoice_1"] = "Bigby is on top of Beast, who no longer fights back.",
  ["env_openarmsupstairs_fight_cs_punchsecondtimechoice_2"] = "Bigby hits Beast one more time.",
  ["env_openarmsupstairs_fight_cs_punchsecondtimechoice_3"] = "Bigby holds back his punch and straightens up.",
  -- Fight: the end, through the door of room 207.
  ["env_openarmsupstairs_fight_timer_beastatdoor_1"] = { { t = 1.1, text = "Beauty crouches beside Beast, who is down." }, { t = 2.5, text = "Beast gets up." }, { t = 9.2, text = "Beast charges at Bigby!" } },
  ["env_openarmsupstairs_fight_cs_beastfinishesfight_1"] = { { t = 1.4, text = "Beast charges at Bigby!" } },
  ["env_openarmsupstairs_fight_cs_beastcrashdoor_1"] = { { t = 0.0, text = "Bigby charges Beast!" }, { t = 1.0, text = "They smash through the door of 207." } },
  ["env_openarmsupstairs_fight_cs_bigbycrashdoor_1"] = "Beast throws Bigby through the door of 207!",
  -- env_openArmsUpstairs: right after the fight, in room 207 (the room itself belongs to the
  -- investigation group).
  ["env_openarmsupstairs_cs_room207_1"] = { { t = 3.4, text = "In the room, Beast gets up." }, { t = 7.4, text = "Beauty reaches the door." }, { t = 12.9, text = "Beast recoils sharply." } },
  ["env_openarmsupstairs_cs_room207_2"] = { { t = 0.3, text = "In the room, Bigby gets up. Beast advances, menacing." }, { t = 2.2, text = "Beast stops short." }, { t = 4.3, text = "Beauty reaches the door." } },
  -- env_openArmsUpstairs, room 207 (after the Beast fight): the discovery of the room. Blood on the bed:
  -- obj_bloodSpatterOpenArmsBed; flowers: env_lilacOpenArmsLobbyUpstairs (lilacs); lines of use_bed207_8/9.
  ["env_openarmsupstairs_cs_discoverblood_6"] = { { t = 6.2, text = "Bigby looks around the room: on the bed, a large splatter of blood, and all around it, purple lilacs." } },
  ["env_openarmsupstairs_cs_discoverblood_7"] = "Beauty arrives in turn and claps a hand over her mouth.",
  ["env_openarmsupstairs_cs_discoverblood_21"] = { { t = 10.5, text = "Beauty turns to Beast and puts her hand on his shoulder." }, { t = 14.6, text = "Beast turns on his heel and leaves. Bigby takes a few steps, hands on his hips." } },
  -- Room 207, the bed (use_bed207_2 is a camera shot of the bed; bed_44: obj_lilacCrushed_bigby).
  ["env_openarmsupstairs_use_bed207_2"] = "A close view of the bed and the large bloodstain spreading over the sheets.",
  ["env_openarmsupstairs_use_bed207_44"] = { { t = 1.5, text = "Bigby takes a small crushed purple flower out of his pocket." } },
  -- Room 207, the apple on the floor (obj_appleOpenArmsLobbyUpstairs; the bite: lines of use_apple_7/8/9).
  ["env_openarmsupstairs_use_apple_1"] = "Bigby crouches by an apple lying on the floor, sniffs it and picks it up: someone has bitten into it.",
  ["env_openarmsupstairs_use_apple_43"] = "Bigby puts the apple down and stands up.",
  -- After "Non. Juste une odeur de pomme." (use_apple_1): 9 s with no line (player, 2026-11-13
  -- 16:17:50-59: a long silence before control came back). Bigby: sk54_bigbyCrouch_toBigby 0.0 s,
  -- holding the object 1.0 s, sk54_bigby_putObjectDownMedium_add 4.2 s.
  ["env_openarmsupstairs_use_apple_3"] = { { t = 0.3, text = "Bigby stands up, the apple in his hand." }, { t = 4.2, text = "He puts it down." } },
  -- Room 207, the closet and the dress (ReBase obj_dress_env_princessDressOpenArmsLobbyUpstairs).
  ["env_openarmsupstairs_use_dress_1"] = "Bigby slides the closet door open: inside, an old-fashioned dress with puffed, red-striped sleeves.",
  -- Room 207, the book (obj_bookSnowWhiteLore: ReFables102 Cover, PageA = dress, PageB = apple, PageC = coffin).
  ["env_openarmsupstairs_use_journal_1"] = "Bigby opens a red-bound book, Grimm's Märchen: Grimm's fairy tales. On the cover, an apple in a spider web.",
  ["env_openarmsupstairs_dress_page_1"] = { { t = 5.8, text = "On the page, the start of the tale in German and a picture of Snow White in the forest. A yellow sticky note: Beautiful." } },
  ["env_openarmsupstairs_apple_page_1"] = { { t = 2.5, text = "In the picture, Snow White holds a red apple. A yellow sticky note lists apple varieties: Fuji? Red Delicious? Empire?" } },
  ["env_openarmsupstairs_coffin_page_1"] = { { t = 8.4, text = "In the picture, the glass coffin surrounded by flowers, in a forest. A yellow sticky note asks: Was she breathing?" } },
  -- Room 207, the ashtray, the cassette player and the cassette (ReBase obj_cassettePlayerOpenArmsLobbyUpstairs).
  ["env_openarmsupstairs_use_ashtray_1"] = { { t = 0.5, text = "Bigby takes a crushed cigarette butt from the ashtray and sniffs it." } },
  ["env_openarmsupstairs_use_cassetteplayer_2"] = "A close view of the clock radio: a gray box with a wooden front and a cassette player.",
  ["env_openarmsupstairs_use_cassetteplayer_3"] = { { t = 0.5, text = "Bigby presses the clock radio's buttons, and it starts the cassette." } },
  ["env_openarmsupstairs_use_cassette_1"] = { { t = 0.5, text = "Bigby takes the cassette out of the clock radio." }, { t = 4.7, text = "He slips it into his pocket." } },
  -- Room 207, the hidden envelope: one place per variant (bed, dress, apple, book), then Bigby takes it.
  ["env_openarmsupstairs_cs_revealenvelopebed_1"] = { { t = 4.3, text = "Bigby turns toward the bed and crouches: a large envelope is hidden underneath." } },
  ["env_openarmsupstairs_cs_revealenvelopedress_1"] = { { t = 2.2, text = "Bigby sniffs the air near the dress." }, { t = 8.3, text = "He crouches: a large envelope is hidden at the bottom of the closet." } },
  ["env_openarmsupstairs_cs_revealenvelopeapple_1"] = "Bigby, still crouching, sniffs the air and spots a large envelope hidden close by.",
  ["env_openarmsupstairs_cs_revealenvelopebook_1"] = { { t = 0.9, text = "Bigby turns another page of the book: a large envelope is tucked inside." } },
  ["env_openarmsupstairs_use_envelopebed_1"] = { { t = 0.4, text = "Bigby pulls the envelope out from under the bed and stands up." } },
  ["env_openarmsupstairs_use_envelopedress_1"] = { { t = 0.1, text = "Bigby picks up the envelope and stands up." } },
  ["env_openarmsupstairs_use_envelopeapple_1"] = { { t = 0.3, text = "Bigby picks up the envelope and stands up." } },
  ["env_openarmsupstairs_use_envelopebook_1"] = { { t = 0.2, text = "Bigby takes the envelope out of the book." } },
  -- Room 207, the photos (Fables102 obj_photosSnowEnvelopeA/B; photo E is Crane's, see Fables103
  -- obj_photoSnowEnvelopeE_bigby_sk54_action_bigbyHandsSnowCranePhoto), then Crane smashes the Magic Mirror.
  ["env_openarmsupstairs_cs_endinvestigation_1"] = { { t = 1.2, text = "Bigby opens the envelope and takes out photos: all show a dark-haired woman who looks like Snow, photographed from a distance." }, { t = 36.2, text = "In another photo, a balding older man with small glasses leans over a dark-haired woman in a red blouse, lying on purple flowers." }, { t = 45.4, text = "Elsewhere, in front of the Magic Mirror, Crane turns around." }, { t = 53.0, text = "He grabs a gold lamp and smashes the Mirror." } },
  -- ===================================================================================
  -- EPISODE 3 (Fables103, A Crooked Mile). Written 2026-11-13 from extracted\ad\worklists\103 by
  -- helper agents under tools\ad-writing-rules.md and extracted\ad\drafts\103\BRIEF.md, reviewed by
  -- Claude (pictures of the documents, looks and portraits checked by eye). Keys "103:<chore>" are said
  -- in episode 3 only. Place names as the French lines say them: le Guindal Guindé (Trip Trap), le
  -- Sacré Bandit (Pudding N Pie), le Puits Enchanté (Witching Well); texts written on objects stay as written.
  -- ===================================================================================
  -- ===================================================================================
  -- EPISODE 3, group "bridge": the recap of episode 2, the Open Arms lobby, Lily's funeral and the
  -- fight on Buckingham Bridge. Written 2026-11-13 from extracted\ad\worklists\103 and choretimes.tsv;
  -- dialog order read from the .dlog graphs (scratch_bridge\lobby_graph.txt, bridge_graph.txt).
  -- ===================================================================================
  -- previouslyon_episode2 (recap). Each chore plays sub-chores previouslyOn_N from their own time 0
  -- (block start in the recap chore + the sub-chore's row times). The recap's lines exist
  -- (Fables103 previouslyon_episode2_french.landb, 27 texts) but are not dialog exchanges.
  -- _2 is the Woodsman branch, _3 the Dee branch (episode 1 choice): each names only its prisoner.
  -- Left out: _1 (fade-in on the business office set, only Crane's voice: nothing proven on screen),
  -- _5 (Bigby and Snow face to face, only hand gestures; the lines carry it).
  ["previouslyon_episode2_cs_enter_2"] = { { t = 0.2, text = "In a cell at the Woodlands, the Woodsman is tied to a chair." }, { t = 2.7, text = "Bigby walks slowly forward." } },
  ["previouslyon_episode2_cs_enter_3"] = { { t = 1.6, text = "In a cell at the Woodlands, Dee is tied to a chair. Bluebeard holds a knife." } },
  -- _4: the end of the Bluebeard fight replayed, at 0 everyone stands; Snow hands on hips.
  ["previouslyon_episode2_cs_enter_4"] = { { t = 0.1, text = "In the cell, Snow stands with her hands on her hips. Bigby, Crane and Bluebeard are there." } },
  -- _6: Witching Well set, obj_corpseLily and obj_headLily in the chore (line "Elle ressemble à Holly").
  ["previouslyon_episode2_cs_enter_6"] = { { t = 0.1, text = "At the Witching Well, Bigby and Snow stand near the body." } },
  -- _7: previouslyOn_8, Trip Trap: Holly behind the bar (hollyCleansGlassesOffBar), Gren seated.
  ["previouslyon_episode2_cs_enter_7"] = { { t = 0.2, text = "At the Trip Trap, Holly is behind the counter. Gren sits at the bar." } },
  -- _8: previouslyOn_10 (Vivian opens obj_doorPuddingNPie..., showsBigbyTheDoor) then previouslyOn_12
  -- (Nerissa's pole dance from 7.8 s).
  ["previouslyon_episode2_cs_enter_8"] = { { t = 0.2, text = "Outside the Pudding 'n' Pie, Vivian opens the door and invites Bigby in." }, { t = 7.7, text = "On stage, Nerissa dances on a pole." } },
  -- _9: previouslyOn_15, Trip Trap: Holly seated (idle_hollySitA), Bigby and Snow standing.
  ["previouslyon_episode2_cs_enter_9"] = { { t = 0.2, text = "At the Trip Trap, Holly is seated, with Bigby and Snow." } },
  -- _10: previouslyOn_11 (Georgie seated), _12 (pole), _13 (Nerissa at her make-up, dressing-room
  -- lights) from 5.8 s, _14 (action_bigbyTakesAppointmentBook 13.4 s).
  ["previouslyon_episode2_cs_enter_10"] = { { t = 0.2, text = "At the Pudding 'n' Pie, Georgie is seated." }, { t = 5.8, text = "In the dressing room, Nerissa does her makeup in front of a mirror." }, { t = 13.2, text = "Bigby takes the red appointment book." } },
  -- _11: previouslyOn_16 (fade-in, openDoorPushRight 0.9 s), _17 (Beauty leans on the counter 2.0 s,
  -- beautyOpensGlassDivide 5.2 s).
  ["previouslyon_episode2_cs_enter_11"] = { { t = 0.9, text = "Bigby pushes the hotel door open and walks into the lobby." }, { t = 2.1, text = "Behind the front desk window, Beauty leans on the counter." }, { t = 5.1, text = "She slides the glass panel open." } },
  -- _12: previouslyOn_18 (Beauty's hand over her mouth), _19 = the first 8.7 s of
  -- env_openArmsUpstairs_cs_endInvestigation_1 (examinesPhotosB from 4.9 s; Crane's photo comes later in
  -- that chore, so it is not said here).
  ["previouslyon_episode2_cs_enter_12"] = { { t = 0.1, text = "In room 207, Beauty claps a hand over her mouth." }, { t = 4.7, text = "Bigby takes photos out of a large envelope and examines them." } },
  -- env_openArmsLobby: the episode opens in room 207 (obj_wallRoomBackOpenArmsLobbyUpstairs), Bigby holding
  -- obj_photoSnowEnvelopeE (Crane's photo, Fables103 obj_photosSnowEnvelopeB: an old bald man in small
  -- glasses over a dark-haired woman on purple flowers) while the first choice is on screen; fade-in 1.4 s.
  ["env_openarmslobby_cs_enter_6"] = { { t = 1.4, text = "In room 207, Bigby stares at the photo: Crane leaning over a dark-haired woman lying on purple flowers." }, { t = 7.1, text = "Bigby clenches his fist." } },
  -- Bigby's answers (1 to 4): he turns to leave (turn180RightToWalk); in _3 the walk at 4.4 s lies past its end.
  ["env_openarmslobby_cs_enter_1"] = { { t = 0.6, text = "Bigby spins around to leave." } },
  ["env_openarmslobby_cs_enter_2"] = { { t = 0.6, text = "Bigby spins around to leave." } },
  ["env_openarmslobby_cs_enter_3"] = { { t = 1.6, text = "Bigby spins around to leave." } },
  ["env_openarmslobby_cs_enter_4"] = { { t = 0.6, text = "Bigby spins around to leave." } },
  ["env_openarmslobby_cs_enter_19"] = { { t = 0.0, text = "He strides out of the room; Beauty follows him." } },
  -- Down to the lobby: Bigby runs downstairs, Beast leaning on the wall pushes off it (1.4 s).
  ["env_openarmslobby_cs_enter_5"] = { { t = 0.0, text = "Bigby rushes down the stairs to the lobby." }, { t = 1.3, text = "Beast, leaning against the wall, straightens up." } },
  -- The pay phone (plays while Beast's question is on screen): pick-up 1.6 s, dialing 2.0 s.
  ["env_openarmslobby_cs_enter_12"] = { { t = 0.2, text = "Bigby goes to the pay phone, picks up and dials a number." } },
  ["env_openarmslobby_cs_enter_9"] = { { t = 2.4, text = "Beauty puts a hand to her head." } },
  -- Second block of action_bigbyAngrilyHangsUpPhone with wood_glass_slam_big at 3.5 s; Beauty startled 3.6 s.
  ["env_openarmslobby_cs_enter_11"] = { { t = 3.3, text = "Bigby slams the receiver down. Beauty jumps." } },
  ["env_openarmslobby_cs_enter_18"] = { { t = 0.0, text = "Bigby paces, hands on his hips." } },
  -- Silent answer: turnRight45 at 0.1 s.
  ["env_openarmslobby_cs_enter_16"] = { { t = 0.1, text = "Bigby turns away without a word." } },
  -- Out through obj_doorEntranceOpenArmsLobby (turn 16.4 s, door 18.5 s), Beauty follows (19.0 s); outside
  -- (obj_doorEntranceFabletownOpenArmsExterior), Beauty runs up to him (1.3 s).
  ["env_openarmslobby_cs_enter_17"] = { { t = 16.3, text = "Bigby turns on his heel and heads for the hotel door." }, { t = 18.9, text = "Beauty goes after him." } },
  ["env_openarmslobby_cs_beautywarning_1"] = { { t = 1.2, text = "Outside, Beauty runs to catch up with Bigby." } },
  ["env_openarmslobby_cs_beautywarning_4"] = { { t = 0.3, text = "Bigby turns away, but Beauty holds him back by the wrist." } },
  ["env_openarmslobby_cs_beautywarning_6"] = { { t = 10.1, text = "Bigby turns away and leaves." } },
  -- env_buckinghamBridge_fight: arrival (fade-in, rain fx, taxi stop 1.5 s, steps out 4.4 s, door close
  -- 10.6 s and taxi leaves, obj_gateBuckinghamBridge with a metal sliding sound 14.6 s, walk 17.5 s).
  ["env_buckinghambridge_fight_cs_enteringthefuneral_1"] = { { t = 1.0, text = "Night, in the rain. A taxi stops at the Buckingham Bridge; Bigby sits in the back." }, { t = 4.4, text = "Bigby gets out of the taxi." }, { t = 10.8, text = "The taxi drives off." }, { t = 14.4, text = "Bigby slides a metal gate open and walks in." } },
  -- Snow's speech (bg_snowSpeech 3 to 16, then 1 and 2, in a Sequence node); the guests sit
  -- (adv_*_funeralsit loops).
  ["env_buckinghambridge_fight_bg_snowspeech_3"] = { { t = 0.0, text = "Before the seated guests, Snow delivers the eulogy." } },
  ["env_buckinghambridge_fight_cs_snownoticesbigby_1"] = { { t = 0.4, text = "Snow notices Bigby." } },
  -- The offering table (close-up cam_closeUp_offeringTable). Cards: Fables103_ar_txmesh
  -- obj_cardFuneralVivian/Holly/Gren(_detail): front pictures (Viviane: white flourishes on blue; Holly:
  -- a stone bridge; Gren: a stone bridge, mountains and fir trees), inside text read by Bigby's line.
  -- Bottle: ReFables103_ar_txmesh obj_bottleFuneralLiquor_detail "BILLY GOAT RYE WHISKEY".
  ["env_buckinghambridge_fight_use_cardvivian_1"] = "Bigby picks up a sympathy card from the table, decorated with white swirls on blue, and opens it.",
  ["env_buckinghambridge_fight_use_cardholly_2"] = "Bigby picks up a sympathy card showing a stone bridge, and opens it.",
  ["env_buckinghambridge_fight_use_notegren_2"] = "Bigby picks up a sympathy card showing a stone bridge at the foot of mountains, and opens it.",
  ["env_buckinghambridge_fight_use_liquor_1"] = "Bigby lifts a bottle of Billy Goat whiskey, then sets it back down.",
  ["env_buckinghambridge_fight_closeup_offeringtable_exit_1"] = "Bigby steps away from the offering table.",
  -- No line: Bigby nods (billy_seriousNodYes_add 0.1 s) and waves (gerry_dismissiveWaveRight_add 0.0 and
  -- 1.3 s). use_snow_5 is one answer of the choice shown when Snow notices him.
  ["env_buckinghambridge_fight_use_snow_5"] = "Bigby nods and gestures with his hand.",
  ["env_buckinghambridge_fight_use_snow_10"] = "Bigby nods and gestures with his hand.",
  -- Holly confronts Bigby: the seated guests look over their shoulders, Holly stands and walks.
  ["env_buckinghambridge_fight_cs_talktosnow_36"] = { { t = 0.0, text = "Snow walks toward Bigby." }, { t = 3.4, text = "The guests turn around; Holly stands up and walks toward him." } },
  ["env_buckinghambridge_fight_cs_talktosnow_1"] = { { t = 0.0, text = "The guests turn around; Holly stands up and walks toward Bigby." } },
  -- Exchanges that play while a choice is on screen (talkToSnow_6, _34): one short part at once.
  ["env_buckinghambridge_fight_cs_talktosnow_6"] = { { t = 0.0, text = "Holly crosses her arms." } },
  ["env_buckinghambridge_fight_cs_talktosnow_20"] = { { t = 0.0, text = "Lawrence takes a step forward." } },
  ["env_buckinghambridge_fight_cs_talktosnow_34"] = { { t = 0.0, text = "Gren stands up and turns to Bigby." } },
  -- The crowd departs (crowdDeparts_7 plays while a choice is on screen); holly_walkTired 11.2 s.
  ["env_buckinghambridge_fight_cs_crowddeparts_7"] = { { t = 0.0, text = "Holly walks up to Bigby and crosses her arms." } },
  ["env_buckinghambridge_fight_cs_crowddeparts_13"] = { { t = 6.2, text = "Holly turns away and walks off wearily." }, { t = 12.0, text = "Vivian and Nerissa follow her." }, { t = 15.4, text = "Snow walks off to one side; Bigby follows her." } },
  -- Snow's first reaction once alone with Bigby (four alternative openers, snowStandA_toSnowArmsCrossed at 0).
  ["env_buckinghambridge_fight_cs_crowddeparts_15"] = { { t = 0.0, text = "Snow crosses her arms." } },
  ["env_buckinghambridge_fight_cs_crowddeparts_16"] = { { t = 0.0, text = "Snow crosses her arms." } },
  ["env_buckinghambridge_fight_cs_crowddeparts_17"] = { { t = 0.0, text = "Snow crosses her arms." } },
  ["env_buckinghambridge_fight_cs_crowddeparts_18"] = { { t = 0.0, text = "Snow crosses her arms." } },
  -- snowFinish: quick 180-degree turns (laura_turn180*Quick, direction unknown), Crane's photo
  -- (bigbyHandsSnowCranePhoto 0 s, snowLooksAtCranePhoto 5.4 s, snowGivesCranePhotoBackToBigby 7.2 s), Nerissa.
  ["env_buckinghambridge_fight_cs_snowfinish_1"] = { { t = 0.0, text = "Snow spins around." } },
  ["env_buckinghambridge_fight_cs_snowfinish_9"] = { { t = 0.0, text = "Snow spins around." } },
  ["env_buckinghambridge_fight_cs_snowfinish_15"] = { { t = 0.2, text = "Bigby hands Snow a photo." }, { t = 5.3, text = "She looks at the photo: Crane leaning over the dark-haired woman." }, { t = 7.2, text = "She hands it back to him." } },
  ["env_buckinghambridge_fight_cs_snowfinish_18"] = { { t = 0.0, text = "Nerissa comes over." } },
  ["env_buckinghambridge_fight_cs_snowfinish_24"] = { { t = 0.0, text = "Snow walks away. Nerissa turns to Bigby." } },
  ["env_buckinghambridge_fight_cs_snowfinish_29"] = { { t = 4.7, text = "Nerissa turns on her heel and leaves." } },
  -- The Tweedles (Li's first line 6.9 s, deeJabsBigbyWithGun 8.2 s; again in tweedleEnter_8 at 0).
  ["env_buckinghambridge_fight_cs_tweedleenter_1"] = { { t = 6.7, text = "Dee and Dum are there, armed with shotguns." }, { t = 8.1, text = "Dee jabs Bigby with the barrel of his shotgun." } },
  ["env_buckinghambridge_fight_cs_tweedleenter_8"] = { { t = 0.0, text = "Dee jabs Bigby with the barrel of his shotgun again." } },
  -- The guests come back (tweedlesAggrivated_2 plays while a choice is on screen).
  ["env_buckinghambridge_fight_cs_tweedlesaggrivated_6"] = { { t = 0.0, text = "Holly, Gren and Snow come closer." } },
  ["env_buckinghambridge_fight_cs_tweedlesaggrivated_2"] = { { t = 0.0, text = "Holly comes closer, Snow behind her." } },
  ["env_buckinghambridge_fight_cs_tweedlesaggrivated_7"] = { { t = 0.0, text = "Dee steps away from Bigby, spreads his arms and raises his shotgun." }, { t = 6.8, text = "Nerissa and Vivian come closer too." } },
  -- Holly and Gren drop their glamours (fx_dustPoofFables* and light_fx_glamorGren at 0, Holly's transform
  -- growl 0.3 s): agents HollyTroll and Grendel from here on. No look for either (brief).
  ["env_buckinghambridge_fight_cs_hollyangered_1"] = { { t = 0.1, text = "In a cloud of dust, Holly and Gren drop their human appearance: Holly becomes a troll, Gren turns back into Grendel." }, { t = 8.7, text = "Grendel stomps forward." }, { t = 11.4, text = "Dee aims his shotgun." } },
  ["env_buckinghambridge_fight_cs_hollyangered_2"] = { { t = 0.0, text = "Dum aims his shotgun too." } },
  -- The fight starts: roar 5.8 s, grendelAttacksDum 9.7 s, Dee plays hollyTrollAttackDee 9.8 s, Dee fires
  -- 11.3 s (flash, Holly's cry, crash and body fall 11.8 s), Dum's gun drops 13.5 s, strangling 15.5 s.
  ["env_buckinghambridge_fight_cs_hollyangered_7"] = { { t = 5.7, text = "Holly roars!" }, { t = 9.6, text = "Grendel leaps on Dum, Holly charges Dee!" }, { t = 11.2, text = "Dee fires: Holly is hit!" }, { t = 15.3, text = "Dum has lost his shotgun; Grendel is strangling him." } },
  -- Fight graph: timer_defendGrendel -> use_shotgunDee (or timeout fail_grabShotgun) -> struggle_shotGun
  -- 1-3 -> lost: timer_shotGunStruggle_1 then _2 (Grendel already down) or _3; won: _4 then _5 or _6.
  -- Other branch: use_grabDee -> timer_chooseTarget -> use_shotgun / use_tackleDee / fail_chooseTarget.
  -- All end in cs_conclusion_1. Quick-time parts kept to a few words.
  ["env_buckinghambridge_fight_timer_defendgrendel_1"] = "Dee aims at Grendel!",
  ["env_buckinghambridge_fight_use_shotgundee_1"] = "Bigby lunges at Dee!",
  ["env_buckinghambridge_fight_fail_grabshotgun_1"] = { { t = 1.6, text = "Dee fires: Grendel collapses!" }, { t = 3.3, text = "Bigby lunges at Dee!" } },
  ["env_buckinghambridge_fight_struggle_shotgun_1"] = "Bigby grabs Dee's shotgun!",
  ["env_buckinghambridge_fight_struggle_shotgun_2"] = "The struggle goes on!",
  ["env_buckinghambridge_fight_struggle_shotgun_3"] = "Dee gets scared!",
  ["env_buckinghambridge_fight_timer_shotgunstruggle_1"] = { { t = 0.1, text = "The gun goes off: Snow is hit!" } },
  -- Snow's action_snowGetsShotByDee blocks inside _2 and _3 (1.5 s, 3.2 s) come with each blast: not said.
  ["env_buckinghambridge_fight_timer_shotgunstruggle_2"] = { { t = 0.6, text = "Bigby charges; Dee fires, Bigby falls!" }, { t = 2.3, text = "Dee and Dum run off." } },
  ["env_buckinghambridge_fight_timer_shotgunstruggle_3"] = { { t = 0.6, text = "Bigby charges; Dee fires, Bigby falls!" }, { t = 3.1, text = "Dum fires at Grendel!" }, { t = 4.3, text = "Dee and Dum run off." } },
  ["env_buckinghambridge_fight_timer_shotgunstruggle_4"] = { { t = 0.4, text = "Bigby wins and hits Dee!" } },
  ["env_buckinghambridge_fight_timer_shotgunstruggle_5"] = { { t = 0.0, text = "Dum cocks his shotgun!" }, { t = 2.2, text = "Bigby charges; Dum fires, Bigby falls!" }, { t = 3.3, text = "Dee and Dum run off." } },
  ["env_buckinghambridge_fight_timer_shotgunstruggle_6"] = { { t = 0.4, text = "Dum fires at Grendel!" }, { t = 2.4, text = "Bigby charges; Dum fires, Bigby falls!" }, { t = 3.4, text = "Dee and Dum run off." } },
  ["env_buckinghambridge_fight_use_grabdee_1"] = { { t = 0.0, text = "Bigby tackles Dee to the ground!" }, { t = 1.5, text = "His shotgun slides away." } },
  -- Grendel's agent plays idle_dumTriesToGrabShotgun (the strangling pair), the shotgun lies on the ground.
  ["env_buckinghambridge_fight_timer_choosetarget_1"] = "Dum reaches for his shotgun!",
  ["env_buckinghambridge_fight_use_shotgun_1"] = { { t = 1.2, text = "Bigby kicks Dum's shotgun away!" }, { t = 3.7, text = "Dee fires at Grendel!" }, { t = 5.8, text = "Bigby charges; Dee fires, Bigby falls!" }, { t = 10.0, text = "Dee and Dum run off." } },
  ["env_buckinghambridge_fight_use_tackledee_1"] = { { t = 0.3, text = "Bigby grabs Dee by the shirt!" }, { t = 4.4, text = "Dum fires at Grendel!" }, { t = 6.3, text = "Bigby charges; Dum fires, Bigby falls!" }, { t = 7.6, text = "Dee and Dum run off." } },
  ["env_buckinghambridge_fight_fail_choosetarget_1"] = { { t = 1.7, text = "Dum fires at Grendel!" }, { t = 3.7, text = "Bigby charges; Dum fires, Bigby falls!" }, { t = 4.8, text = "Dee and Dum run off." } },
  ["env_buckinghambridge_fight_cs_conclusion_1"] = { { t = 1.0, text = "Bigby gets back up." }, { t = 2.2, text = "Snow runs up and kneels. Grendel lies on the ground." } },
  -- env_businessOffice103_recreated (episode 3): the business office after the bridge fight. Times from the
  -- Fables103 rows of choretimes.tsv only (lines 327880-431214); the enter_* and use_bufkin_* names also exist
  -- in episodes 4 and 5, whose rows (Greenleaf, Toad, Tim, Gobe-Mouche at the elevator...) are left out.
  -- Voice timings: the unnamed 0x... rows of the speaking agents (one per line).
  -- Arrival: black until ui_overlay_fadeIn 7.0 s; Bigby sits on a desk (idle_bigbySitsOnDeskHurt), his shirt
  -- hangs apart (obj_shirtBigbyHangin, grabbed in snowAndBigby_1); Swineheart puts his tools away 8.5 s
  -- (obj_medicalToolsSwineheart*, obj_medicalBagSwineheart, rummage 11.2 s); Bufkin fixes the mirror from 7.0 s
  -- (obj_magicMirrorSmashable103Piece*, glass 9.4 s). First line 15.45 s, so Porcœur's look goes in the gap.
  -- Bigby gets up 34.3 s, "Mfh." 35.6 s. Credits titles (15.1, 21.8 s) are not described.
  ["103:env_businessoffice_cs_enter_1"] = { { t = 7.0, text = "In the Business Office, Bigby sits shirtless." }, { t = 8.3, text = "A balding man in a gray suit and red tie puts away medical instruments." }, { t = 9.3, text = "Bufkin pieces the broken Mirror back together." }, { t = 34.1, text = "Bigby stands up." } },
  -- Bigby rubs his head 1.2 s (bigbyStandA_rubsHead), Snow then asks what is wrong.
  ["103:env_businessoffice_cs_enter_6"] = { { t = 1.0, text = "Bigby rubs his head." } },
  -- Phone: Snow runs and answers 1.65 s, hangs up 6.8 s; Swineheart walks off with his bag 13.9 s.
  ["103:env_businessoffice_cs_enter_4"] = { { t = 1.5, text = "Snow runs to answer the phone." }, { t = 6.6, text = "She hangs up." }, { t = 13.8, text = "Swineheart leaves with his bag." } },
  -- Snow and Bigby: Bigby grabs his shirt 14.9 s (action_bigbyGrabsClothes on obj_shirtBigbyHangin), walks
  -- adjusting his clothes 23.4 s. _7: Bigby leans against the wall 2.55 s (idle lean in every chore after).
  -- _5: the silent answer, arms up 0.0 s.
  ["env_businessoffice_cs_snowandbigby_1"] = { { t = 14.7, text = "Bigby grabs his shirt and puts it on." } },
  ["env_businessoffice_cs_snowandbigby_7"] = { { t = 2.5, text = "Bigby goes to lean against the wall." } },
  ["env_businessoffice_cs_snowandbigby_5"] = "Bigby raises his arms.",
  -- Talk after the funeral: Bufkin shakes his cut hand (jess_shakeBugsOffHand, borrowed) with "Ouille" at 0.0 s;
  -- Snow takes a couple of steps 3.7 s (jess_coupleStepsForwards, borrowed); Snow turns away 0.5 s in snowAsks_1.
  ["env_businessoffice_cs_funeraltalk_1"] = "Bufkin shakes out his hand.",
  ["env_businessoffice_cs_funeraltalk_14"] = { { t = 3.6, text = "Snow takes two steps toward Bigby." } },
  ["env_businessoffice_cs_snowasks_1"] = { { t = 0.4, text = "Snow turns away." } },
  -- Bufkin can't fix the mirror: after "viens m'aider à chercher" (ends 12.9 s), Bigby turns to walk 13.4 s,
  -- Snow walks 14.9 s.
  ["env_businessoffice_cs_bufkincantfixit_12"] = { { t = 13.3, text = "Bigby and Snow walk away." } },
  -- The search. Crane's desk (obj_chairBusinessOfficeCrane, obj_businessOffice103DeskCraneDrawerA): Bigby stops
  -- at it (walk-to-stand 0.0 s) and turns away from it in exitDesk_1. Drawer: tries it 0.5 s (borrowed
  -- action_leeTryOfficeDoorLocked, jiggle sounds), forces it 6.2-6.8 s (wood splintering, lee_openDrawer).
  ["env_businessoffice_use_desk_1"] = "Bigby stops at Crane's desk.",
  ["env_businessoffice_use_deskdrawer_1"] = { { t = 0.4, text = "Bigby pulls at a desk drawer, but it is locked." }, { t = 6.1, text = "With a sharp jerk, he forces the drawer, and it gives way." } },
  -- The book (obj_bookMagicalSpells, borrowed book motions): taken out 0.0 s, set down 1.7 s, opened 4.3 s; first
  -- line 6.8 s. Pages: Fables103_ar_txmesh obj_pagesABookMagicalSpells (illustrated magic objects, each with an
  -- "Assigned Caretaker"; the torn page). Bufkin flies in 10.5 s and lands 13.9 s.
  ["env_businessoffice_cs_spellbookdiscovery_1"] = { { t = 0.0, text = "Bigby takes a book from the drawer, sets it down and opens it: pages illustrated with magic objects." }, { t = 12.0, text = "Bufkin flies in and lands." } },
  ["env_businessoffice_exitdesk_1"] = "Bigby turns away from the desk.",
  -- Room 207's key (obj_keyOpenArmsLobbyUpstairs207_Bigby): picked up 1.5 s (keys 1.4 s), turned over 2.7 s;
  -- tag "OPEN ARMS 207" on Fables103_ar_txmesh obj_keyOpenArmsLobbyUpstairs207_detail.
  ["env_businessoffice_use_openarmskey_1"] = { { t = 1.4, text = "Bigby picks up a key. On the tag: Open Arms, and the number 207." } },
  -- Forsworn Knight: ReBase_ar_txmesh ForswornKnight_01 (an armour hanging from a rope), as in episode 2.
  ["103:env_businessoffice_use_forswornknight_1"] = { { t = 0.0, text = "Bigby stops in front of a knight's armor hanging from a rope." } },
  -- Bluebeard: door slam 0.0 s, beast_walk (borrowed) 0.2 s. moreSnowAndBlue_1: he turns his back and walks
  -- 2.4 s, Snow follows 3.9 s.
  ["env_businessoffice_cs_snowandbluebeard_1"] = { { t = 0.0, text = "Bluebeard comes in, slamming the door, and walks forward." } },
  ["env_businessoffice_cs_moresnowandblue_1"] = { { t = 2.3, text = "Bluebeard turns his back and walks away; Snow follows him." } },
  -- Choice time: Snow steps forward 0.8 s and takes a deep breath 3.6 s (first line 5.0 s); _6: Bluebeard
  -- turns to leave 0.0 s, Snow walks after him 3.4 s, he stops and turns back 4.7-5.3 s; _12: Bluebeard paces,
  -- hands on hips, 2.5-19.2 s.
  ["env_businessoffice_cs_choicetime_1"] = { { t = 0.7, text = "Snow walks a few steps and takes a deep breath." } },
  ["env_businessoffice_cs_choicetime_6"] = { { t = 0.0, text = "Bluebeard turns to leave. Snow catches up with him." } },
  ["env_businessoffice_cs_choicetime_12"] = { { t = 2.4, text = "Bluebeard paces, hands on his hips." } },
  -- Exits (one per destination): Bluebeard turns to walk out (door 9.4-11.3 s); in _center and _right the phone
  -- rings and Snow runs to answer it (9.7 / 11.0 s). Fade-out at the end.
  ["env_businessoffice_cs_exit_left_1"] = { { t = 4.0, text = "Bluebeard turns on his heel and leaves." } },
  ["env_businessoffice_cs_exit_center_1"] = { { t = 3.9, text = "Bluebeard turns on his heel and leaves." }, { t = 9.6, text = "Snow runs to answer the phone." } },
  ["env_businessoffice_cs_exit_right_1"] = { { t = 5.1, text = "Bluebeard turns on his heel and leaves." }, { t = 10.9, text = "Snow runs to answer the phone." } },
  -- env_craneApt (episode 3): Crane's apartment in the Woodlands, two versions chosen by the dialog itself
  -- (CraneApartment.lua only opens the scene). Crane Apt I: elevator, room doors, the apartment explored, Jack in
  -- the bedroom, Snow arrives. Crane Apt (Trashed): Bufkin, the burnt things in the fireplace. Mary is only a voice
  -- on the answering machine: never described. Choice texts read from env_craneApt_french.landb; dialog graph
  -- dumped with TelltaleToolKit (scratch_craneapt\graph.txt): the exchange after a Choices node plays while the
  -- choices are on screen (rule 14). Hotspot names: Buste, Photo, Portrait, Armoire à vins, Statue, Cartable, Livres,
  -- Bureau, Notes, Enveloppe, Clé, Répondeur; Horloge brûlée, Photo brûlée, Livre brûlé.
  -- Crane Apt I: arrival (elevator bell 1.2 s, Bigby walks 4.5 s; door knock 0.9 s and creak 1.2 s, slow walk 5.1 s).
  ["env_craneapt_cs_exitelevatortf1_1"] = { { t = 1.1, text = "The elevator doors open. Bigby steps out into the hallway." } },
  ["env_craneapt_cs_entercranesapttf1_1"] = { { t = 0.8, text = "Bigby pushes the door, which creaks open." }, { t = 5.0, text = "He walks slowly into a luxurious apartment." } },
  -- Things looked at (rule 6). Bust: ReFables103 obj_craneBust_head/_hair/_cloths/__spectacles (white marble, Crane's
  -- face and glasses). Photo: obj_craneAptPhoto uses env_craneAptWallArtB (sepia: Crane grinning, shaking hands with a
  -- stout mustached man in a dress uniform with epaulettes; a dark-haired woman beside them, left out for length).
  -- Portrait: obj_craneApartmentPortraitLogical sits high (y 1.97) on the wall of obj_craneAptLivingRoomWallRight,
  -- whose mesh carries env_craneAptWallArtA (Crane in a purple 18th-century coat, hand on hip, holding a long gun);
  -- 4.5 s, no line. Statue: obj_headlessHorseman (Fables103 texture: bronze horse and rider on a plinth), 4.0 s, no line.
  -- Books: the same wall mesh carries env_craneAptLivRoomBooksE_text / F_text ("The Sensual Man", "Love Her Like A
  -- Princess", "The Joy of Lovemaking", "Overcoming Anxiety & Phobias", "I'm Fine, You're Fine", "Taming your
  -- Goblins", beside "Applied Mathematics", "Modern Science", "History of New England Witchcraft").
  ["env_craneapt_use_bust_1"] = "A white marble bust of Crane, glasses included.",
  ["env_craneapt_use_picture_1"] = "An old photo: Crane, beaming, shakes hands with a mustached man in military uniform.",
  ["env_craneapt_use_portrait_1"] = "On the wall, a painted portrait of Crane in old-fashioned clothes, one hand on his hip, the other holding a rifle.",
  ["env_craneapt_use_headlesshorseman_1"] = "A bronze statuette: the Headless Horseman on his horse.",
  ["env_craneapt_use_books_1"] = "Among the books on the shelf, guides to seduction and to overcoming anxiety.",
  ["env_craneapt_use_winecabinet_1"] = "Bigby crouches in front of the wine cabinet.",
  -- The satchel (Fables103 obj_satchelCrane, brown leather) and the notebook taken from it (obj_journalCrane,
  -- action_bigbyGetsDiaryFromBag 2.3 s, book opened 5.4 s).
  ["env_craneapt_use_teacherpouch_1"] = { { t = 0.0, text = "Bigby crouches by a leather satchel." }, { t = 2.3, text = "He takes out a notebook and opens it." } },
  -- The answering machine: the button 1.1 s (lee_pressButtonAnsweringMachine, borrowed). answeringMachine_2 is the
  -- message itself (Mary's voice only), started by CraneApartment_StartAnsweringMachine: nothing added.
  ["env_craneapt_use_answeringmachine_3"] = { { t = 0.9, text = "Bigby presses the answering machine's button." } },
  -- The bedroom door: locked (knob 0.9 s); forced (body impact 1.1 s, TriesDoor 1.3 s); opened with the key
  -- (UsesKeyToOpenDoor 2.5 s, unlock 4.9 s, door 5.5 s); knock (0.5 s).
  ["env_craneapt_use_bedroomdoor_1"] = { { t = 0.6, text = "Bigby turns the knob: the bedroom door is locked." } },
  ["env_craneapt_use_bedroomdoor_2"] = { { t = 0.5, text = "Bigby turns the knob again." } },
  ["env_craneapt_use_bedroomdoor_3"] = { { t = 0.9, text = "Bigby pushes hard on the door, in vain." } },
  ["env_craneapt_use_bedroomdoor_4"] = { { t = 2.3, text = "Bigby unlocks the bedroom door with the key and opens it." } },
  ["env_craneapt_use_bedroomdoor_5"] = { { t = 0.3, text = "Bigby knocks on the door." } },
  -- Crane's desk drawer (group_desk in adv_craneApartment.scene: notes, money envelope and key logicals together;
  -- obj_noteCraneA and the envelope attached to obj_drawerCraneAptDesk). The letter: ReFables103 obj_noteCraneA
  -- ("My dearest Snow ... -Ichabod"; the drawer mesh also carries obj_noteCraneB/C, two more letters to Snow signed
  -- Ichabod); Bigby reads parts aloud. The money note (Fables103 obj_envelopeCashNote) is read aloud in money_1.
  -- notes_2 and money_4 (2 s, no line, Bigby looks down, obj_key_TEMP / obj_key_left animated): played after the
  -- notes and after the money choice; the key logical starts unselectable, so these shots show the key in the drawer.
  -- Key: Fables103 ui_hud_inventory_craneKey (an old key with a scrolled bow); picked up 1.2 s.
  -- Money choice ([Confisquer l'argent] money_2, [Laisser l'argent] money_3); money_5 plays during it (envelope held,
  -- already said in money_1).
  ["env_craneapt_use_desk_1"] = { { t = 0.3, text = "Bigby opens a desk drawer: letters and an envelope." } },
  ["env_craneapt_use_notes_1"] = { { t = 0.0, text = "Bigby takes one of the letters from the drawer, all handwritten and signed Ichabod." } },
  ["env_craneapt_use_notes_2"] = "There is also a key in the drawer.",
  ["env_craneapt_use_key_1"] = { { t = 1.0, text = "Bigby takes the key, an ornate old key." } },
  ["env_craneapt_use_money_1"] = { { t = 0.0, text = "Bigby takes the envelope and pulls out a note." }, { t = 6.8, text = "The envelope also holds a wad of bills." } },
  ["env_craneapt_use_money_2"] = { { t = 0.5, text = "Bigby slips the bills into his pocket." } },
  ["env_craneapt_use_money_3"] = { { t = 0.5, text = "Bigby puts the money back in the envelope and returns it to the drawer." } },
  ["env_craneapt_use_money_4"] = "There is also a key in the drawer.",
  -- Jack in the bedroom. bigbyEntersBedroom_6 plays while the first choices are on screen (Jack crouched at the
  -- window, action_jackTriesToExitWindow, bag obj_bagJack_Jack and a bottle). Options: _2 "On ne bouge plus !",
  -- _3 "Tu vas quelque part ?", _4 "[L'attraper]" (GrabsJackAtWindow 0.0 s), _5 silence; the bottle breaks in each
  -- (2.2, 2.2, 1.5, 4.4 s). _13 plays during the next choices (Jack walks back 0.0 s); _12 ends with Jack running 20.1 s.
  ["env_craneapt_cs_bigbyentersbedroom_6"] = { { t = 0.2, text = "In the bedroom, Jack, crouched at the window, is trying to escape with a bag." } },
  ["env_craneapt_cs_bigbyentersbedroom_2"] = { { t = 1.0, text = "Jack turns around. A bottle slips from his hands and shatters." } },
  ["env_craneapt_cs_bigbyentersbedroom_3"] = { { t = 1.1, text = "Jack turns around. A bottle slips from his hands and shatters." } },
  ["env_craneapt_cs_bigbyentersbedroom_4"] = { { t = 0.2, text = "Bigby grabs Jack at the window. A bottle shatters." } },
  ["env_craneapt_cs_bigbyentersbedroom_5"] = { { t = 4.2, text = "A bottle shatters on the floor." } },
  ["env_craneapt_cs_bigbyentersbedroom_13"] = { { t = 0.0, text = "Bigby moves forward, Jack backs away." } },
  ["env_craneapt_cs_bigbyentersbedroom_12"] = { { t = 20.0, text = "Jack bolts!" } },
  -- Jack runs (quick-time window), then Bigby fails (his hurt arm: TriesToGrabJack, TryToPunchHurtArm) or catches him.
  -- fail_7 plays during the choice; fail_6 follows it (PinsJackAgainstWall 2.1 s, impact 2.4 s).
  ["env_craneapt_timer_jackruns_1"] = "He dashes for the window!",
  ["env_craneapt_fail_jackruns_1"] = { { t = 0.0, text = "Bigby tries to grab Jack, but the pain stops him." } },
  ["env_craneapt_fail_jackruns_6"] = { { t = 2.0, text = "Bigby pins Jack against the wall." } },
  ["env_craneapt_success_jackruns_1"] = { { t = 0.0, text = "Bigby catches Jack and pins him against the wall!" }, { t = 1.4, text = "He roughly spins him around." } },
  -- Questioning Jack against the wall: punches (fist swing 0.7 s), let go (1.2 s), collar grabs (0.3 s), the punch
  -- stopped by the hurt arm (_17, TryToPunchHurtArm).
  ["env_craneapt_cs_interrogatejack_3"] = { { t = 0.5, text = "Bigby punches Jack in the stomach." }, { t = 4.7, text = "He pins him against the wall again." } },
  ["env_craneapt_cs_interrogatejack_8"] = { { t = 1.1, text = "Bigby lets go of Jack." } },
  ["env_craneapt_cs_interrogatejack_15"] = { { t = 0.2, text = "Bigby grabs Jack by the collar." } },
  ["env_craneapt_cs_interrogatejack_16"] = { { t = 0.2, text = "Bigby grabs Jack by the collar." } },
  ["env_craneapt_cs_interrogatejack_17"] = { { t = 0.0, text = "Bigby raises his fist, but his hurt arm fails him." } },
  ["env_craneapt_cs_interrogatejack_18"] = { { t = 0.5, text = "Bigby punches Jack in the stomach." } },
  -- After the questions: _1 (from the collar grab) or _13; soreArmA, turn away, Jack paces (idle_bigbyHandsOnHipsPace,
  -- borrowed). _12: both step forward 7.3 s, Bigby crosses his arms 9.2 s ("tu bloques un peu le passage").
  ["env_craneapt_cs_endjackconvo_1"] = { { t = 0.8, text = "Bigby lets go of Jack and holds his sore arm." }, { t = 5.8, text = "He turns away. Jack paces, hands on his hips." } },
  ["env_craneapt_cs_endjackconvo_13"] = { { t = 0.0, text = "Bigby holds his sore arm." }, { t = 3.8, text = "He turns away. Jack paces, hands on his hips." } },
  ["env_craneapt_cs_endjackconvo_12"] = { { t = 7.2, text = "Jack steps forward to leave; Bigby blocks his way, arms crossed." } },
  -- The deal: [Le frapper] (punch 1.2 s, Jack doubled up 2.1 s), Jack holds out his hand during the choice (_22,
  -- 2.5 s), the handshake with a bone crack (2.3 s, crack 4.0 s), the fist into the hand (4.2 s, thump 5.2 s).
  ["env_craneapt_cs_quidproquo_20"] = { { t = 0.8, text = "Bigby punches Jack in the stomach. Jack doubles over." } },
  ["env_craneapt_cs_quidproquo_22"] = { { t = 2.4, text = "Jack holds out his hand." } },
  ["env_craneapt_cs_quidproquo_18"] = { { t = 2.2, text = "Bigby shakes Jack's hand hard enough to crack his bones." } },
  ["env_craneapt_cs_quidproquo_24"] = { { t = 4.1, text = "Bigby pounds his fist into his hand." } },
  -- Jack's bag (ReFables103 obj_bagJack, green canvas) and the glamour tubes (Fables103 obj_glamourCylinder, the
  -- episode 2 "petit cylindre décoré"; two more handed over by Jack: obj_glamourCylinder_Jack01/02 -> bigby01/02).
  ["env_craneapt_cs_quidproquo_35"] = { { t = 0.5, text = "Jack picks up his bag." }, { t = 3.8, text = "Bigby takes it from him." }, { t = 10.1, text = "He rummages through it." } },
  ["env_craneapt_use_glamourtubes_1"] = { { t = 2.4, text = "Bigby takes a small decorated cylinder out of the bag." } },
  ["env_craneapt_use_glamourtubes_2"] = { { t = 1.9, text = "Jack takes out two more cylinders and gives them to Bigby." } },
  ["env_craneapt_use_glamourtubes_3"] = { { t = 5.4, text = "Jack takes out two more cylinders and gives them to Bigby." } },
  ["env_craneapt_use_glamourtubes_4"] = { { t = 1.4, text = "Jack takes out two more cylinders and gives them to Bigby." } },
  ["env_craneapt_use_glamourtubes_5"] = { { t = 0.9, text = "Jack takes out two more cylinders and gives them to Bigby." } },
  -- Snow arrives (her voice first in _15; she walks in at the start of _21), then Bigby leaves and Jack backs off
  -- towards the window (_38: Bigby walks 9.2 s, jackTriesToExitWindow 9.5 s, Snow turns 11.9 s, arms crossed 13.0 s).
  ["env_craneapt_cs_exitcranesapt2_21"] = { { t = 0.0, text = "Snow walks into the room." } },
  ["env_craneapt_cs_exitcranesapt2_38"] = { { t = 8.9, text = "Bigby walks away. Behind him, Jack backs toward the window." }, { t = 11.8, text = "Snow turns around and crosses her arms." } },
  -- Crane Apt (Trashed): fade-in 0-4.05 s, Bigby walks in, Bufkin startled 2.3 s; crouch at the fireplace 21.4 s
  -- (adv_craneApartment_bigbyCrouchAtFireplace; the burnt things lie in it, light_env_burnedObjectsFireplace).
  ["env_craneapt_cs_entercraneapttf2_14"] = { { t = 2.5, text = "Bigby walks into Crane's trashed apartment. Bufkin is there." }, { t = 21.3, text = "Bigby crouches in front of the fireplace." } },
  -- The burnt things (rule 6): ReFables103 obj_craneAptBurnedClock (an ornate clock case, blackened, blank dial),
  -- obj_craneAptBurnedBook (charred covers); the photo mesh obj_craneAptBurnedPhoto uses the burnt-book texture, whose
  -- photo area is a charred brown sheet showing nothing. Picked up 1.4-1.5 s (grab sounds), no line.
  ["env_craneapt_use_burntclock_1"] = { { t = 1.2, text = "Bigby picks an ornate clock out of the fireplace, blackened by the fire." } },
  ["env_craneapt_use_burntpicture_1"] = { { t = 1.3, text = "Bigby pulls a charred photo from the ashes, burned beyond recognition." } },
  ["env_craneapt_use_burntbook_1"] = { { t = 1.0, text = "Bigby pulls a charred book from the ashes." } },
  -- Leaving: Bigby stands 5.8 s. _11 (after the Trip Trap): the address book (obj_addressBookLily_Bigby, clothing
  -- 3.2 s) for "Juste ça.", walk away 21.2 s, Bufkin takes off 24.1 s (fade 24.8 s). _9: Bufkin flies off 7.4 s.
  ["env_craneapt_cs_bigbyleavestf2_1"] = { { t = 5.7, text = "Bigby gets back up." } },
  ["env_craneapt_cs_bigbyleavestf2_11"] = { { t = 3.0, text = "Bigby shows the address book." }, { t = 21.1, text = "Bigby walks away. Behind him, Bufkin flies off." } },
  ["env_craneapt_cs_bigbyleavestf2_9"] = { { t = 7.3, text = "Bufkin flies off at full speed, and Bigby leaves." } },
  -- Left out on purpose: room1901/1902/1903 doors, answeringMachine_1, wineCabinet_2/_3 (the lines say it); money_5
  -- (envelope held during the money choice, already said in money_1); glamourTubes_6, bigbyEntersBedroom_14/_7/_8-_11,
  -- quidProQuo_1-_17 and _21-_34 except those above, interrogateJack and endJackConvo talk chores, exitCranesApt2 talk
  -- chores, enterCraneAptTF2_1-_15 except _14, bigbyLeavesTF2_2-_10: talk gestures, arms crossed, mood blends only;
  -- fail_jackRuns_2-_5/_7 (the same hurt-arm motion, fail_1 already says the pain); bigbyBurntObjectCounter_2, adv_*
  -- blockers, cam_* navigation, ambient clock chores (no picture, no action).
  -- env_tweedleOffice: the Tweedles' office (chapters Tweedles I, Tweedles (Trashed), Tweedles II of
  -- Fables103 Episode.lua). The dialog picks the entry: cs_enter_tF1 when no one came before Bigby,
  -- cs_enter_tF2 when Bluebeard came first (Gobe-Mouche speaks of him). Gobe-Mouche's look (ReBase and
  -- Fables103 sk54_flycatcher_*) is in both entries; his bruise: ReFables103
  -- sk54_flycatcher_headRightCheeckboneBruise, Fables103 sk54_flycatcher_headBlackEye.
  -- Entry tF1: Gobe-Mouche sweeps and hums, Bigby smokes, then goes into the office.
  ["env_tweedleoffice_cs_enter_tf1_1"] = { { t = 0.3, text = "A brown-haired man in orange work overalls sweeps the floor, humming. Bigby walks up." }, { t = 7.9, text = "The man turns around." }, { t = 18.5, text = "Bigby takes out a cigarette and lights it." } },
  ["env_tweedleoffice_cs_enter_tf1_13"] = { { t = 1.6, text = "The office door opens. Bigby walks in, and Flycatcher follows with his broom." } },
  ["env_tweedleoffice_cs_enter_tf1_14"] = { { t = 0.3, text = "Bigby drops his cigarette and crushes it underfoot." } },
  ["env_tweedleoffice_cs_enter_tf1_15"] = { { t = 0.2, text = "Bigby drops his cigarette and crushes it underfoot." } },
  ["env_tweedleoffice_cs_enter_tf1_16"] = { { t = 0.7, text = "Bigby drops his cigarette and crushes it underfoot." } },
  ["env_tweedleoffice_cs_enter_tf1_17"] = { { t = 0.4, text = "Bigby drops his cigarette and crushes it underfoot." } },
  -- Entry tF2 (Bluebeard came first): Gobe-Mouche alone, talking to no one (no other character in
  -- adv_tweedleOffice.scene; Bigby then asks who he was talking to), hides his bruised face; Bigby leaves at the end.
  ["env_tweedleoffice_cs_enter_tf2_1"] = { { t = 1.2, text = "Bigby walks in. A brown-haired man in orange work overalls is talking to himself." }, { t = 19.6, text = "The man turns away. He has a bruise near his eye." } },
  ["env_tweedleoffice_cs_enter_tf2_8"] = { { t = 0.9, text = "Flycatcher flinches." } },
  ["env_tweedleoffice_cs_enter_tf2_26"] = { { t = 8.0, text = "Bigby heads for the exit." } },
  ["env_tweedleoffice_cs_enter_tf2_29"] = { { t = 4.1, text = "Bigby pushes the door open and walks out." } },
  -- The office: the twins' letters (Fables103 obj_letterDeeDum, read aloud by Bigby; objects
  -- obj_tweedleOffice_inboxDumLogical / inboxDeeLogical), the lollipop cup (camera shot, ReFables103
  -- env_tweedleOfficeLollies), the cigar box and its key (ReFables103 env_tweedleOfficeCigarBox, obj_keySafe).
  ["env_tweedleoffice_use_inboxdum_1"] = { { t = 0.1, text = "Bigby takes a typed letter from Dum's mail tray." } },
  ["env_tweedleoffice_use_inboxdee_1"] = { { t = 0.1, text = "Bigby takes a typed letter from Dee's mail tray." } },
  ["env_tweedleoffice_use_lollipopcup_1"] = "Seen up close: a cup full of lollipops.",
  ["env_tweedleoffice_use_cigarbox_1"] = { { t = 0.4, text = "Bigby opens a wooden cigar box and rummages through it." }, { t = 2.9, text = "He takes out a key." } },
  -- The file cabinet and the files (Fables103 obj_fileCrane, obj_fileDonkeySkin, obj_fileBeauty,
  -- obj_fileKelsey, obj_fileCinderella; tabs Crane, Donkeyskin, Beauty, Brannigan, Cinderella).
  ["env_tweedleoffice_use_filecabinet_2"] = { { t = 1.5, text = "Bigby opens a drawer of the file cabinet." } },
  ["env_tweedleoffice_use_filecrane_1"] = { { t = 10.4, text = "The file also lists items procured from the Business Office, each with its price." } },
  ["env_tweedleoffice_use_filedonkeyskin_1"] = { { t = 2.9, text = "In the Donkeyskin file, a photo of a dark-haired woman with a purple ribbon, and a note: she stole a photo from Crane, find it at all costs." }, { t = 5.5, text = "Leads crossed out: her apartment, Lawrence, Woodsman. Remaining: Lily, and the hens at the Pudding 'n' Pie." } },
  ["env_tweedleoffice_use_filebeauty_1"] = { { t = 2.6, text = "In Beauty's file, her photo and a list of payments, one of them late." }, { t = 4.0, text = "A note: Georgie has an interest; wait till CM gives the go-ahead, then put the squeeze on." } },
  ["env_tweedleoffice_use_filebrannigan_1"] = { { t = 3.2, text = "In the Brannigan file, a newspaper clipping: an entire police precinct fell asleep for several hours. In the photo, Kelsey." } },
  ["env_tweedleoffice_use_filecindy_1"] = { { t = 3.0, text = "In the Cinderella file, a photo of a blonde woman with sunglasses on her head, and one of a shoe store." }, { t = 7.1, text = "A note: Cindy is on vacation, apparently, somewhere in Europe." } },
  -- The talk with Gobe-Mouche while Bigby searches (objectProgress).
  ["env_tweedleoffice_cs_objectprogress_24"] = { { t = 1.6, text = "Bigby paces, hands on his hips." } },
  ["env_tweedleoffice_cs_objectprogress_36"] = { { t = 1.2, text = "Bigby turns around, hands on his hips, and scratches his head." } },
  -- The door behind the file cabinet: the key, the hidden keyhole (camera shot), the false door
  -- (obj_falseDoorTweedleOffice, slide sounds), the stairs to the basement (cam_nav_basement).
  ["env_tweedleoffice_cs_revealdoor_1"] = { { t = 1.2, text = "Flycatcher walks a few steps with his broom, then turns around." } },
  ["env_tweedleoffice_success_movecabinet_2"] = { { t = 0.6, text = "Flycatcher takes a key out of a cigar box." }, { t = 6.2, text = "He hands it to Bigby." } },
  ["env_tweedleoffice_use_keyhole_1"] = "Seen up close: a hidden keyhole.",
  ["env_tweedleoffice_use_keyhole_2"] = { { t = 0.8, text = "Bigby turns the key in the lock." }, { t = 3.6, text = "With a rumble, the hidden door slides open." } },
  ["env_tweedleoffice_cs_getintodoor_1"] = { { t = 1.7, text = "Behind it, a staircase leads down to the basement. Bigby takes it, followed by Flycatcher." }, { t = 6.8, text = "Downstairs, shelves stacked with packages." }, { t = 21.4, text = "Flycatcher starts searching a shelf." } },
  -- The basement: the scale (ReFables103 env_tweedleOfficeScale, a dial scale), the packages (contents
  -- of butcher, crier and crookedA not shown on any picture found), the black book of the jersey package
  -- (Fables103 obj_bookBlackCover), the tin with Crane's money (obj_moneyRollSmall).
  ["env_tweedleoffice_use_scale_1"] = "Bigby points at a dial scale.",
  ["env_tweedleoffice_use_butcherpackage_1"] = { { t = 1.3, text = "Bigby opens the package." } },
  ["env_tweedleoffice_use_jerseypackage_1"] = { { t = 4.4, text = "Bigby opens a black book." } },
  ["env_tweedleoffice_use_jerseypackage_3"] = { { t = 2.1, text = "He puts the book down." } },
  ["env_tweedleoffice_use_crierpackage_1"] = { { t = 3.0, text = "Bigby opens the parcel." } },
  ["env_tweedleoffice_use_crookedpackagea_1"] = { { t = 4.3, text = "Bigby opens the package and finds a handwritten note inside." } },
  ["env_tweedleoffice_use_crookedpackageb_1"] = { { t = 1.5, text = "Bigby opens a tin box: inside, a roll of bills and a note." } },
  ["env_tweedleoffice_use_crookedpackageb_2"] = { { t = 0.3, text = "Bigby takes the roll of bills, then closes the box." } },
  ["env_tweedleoffice_use_crookedpackageb_3"] = { { t = 0.3, text = "Bigby leaves the money in the box and closes it." } },
  -- The Greenleaf package (Fables103 obj_hairLockSnow), Lily's address book in Tweedles II (Fables103
  -- obj_addressBookLilyPages_detail: AG, 1284 White Plains Ave, Brookhaven), the phone, leaving.
  ["env_tweedleoffice_use_greenleafpackage_1"] = "Bigby opens a package.",
  ["env_tweedleoffice_cs_exit_1"] = { { t = 0.2, text = "In the package, a lock of black hair. Bigby sniffs it." } },
  ["env_tweedleoffice_cs_exit_2"] = { { t = 1.0, text = "Bigby opens Lily's address book." }, { t = 6.4, text = "Next to the initials AG: 1284 White Plains Avenue, Brookhaven." } },
  ["env_tweedleoffice_cs_exit_21"] = "Bigby leaves.",
  ["env_tweedleoffice_cs_exit_8"] = { { t = 0.6, text = "Bigby picks up the phone and dials a number." } },
  ["env_tweedleoffice_cs_exit_15"] = { { t = 2.2, text = "Bigby picks up the phone and makes a call." } },
  -- env_barTripTrap (episode 3, Trip Trap I and II): the closed bar, Gren and the Bûcheron, the drinks, the
  -- struggle, Gren passes out, Holly asleep in her troll form, Lily's box, the phone call with Blanche.
  -- Arrival: taxi (obj_carTaxi, car_pull_away 0.0, fade-in 0-1.0), stairs 4.0; at the door (cs_enter_15) the
  -- closed sign of the scene (light_env_signClosedTripTrapExt; picture Fables103/ReFables103
  -- env_signClosedBarTripTrapExterior: "Sorry we're CLOSED", a taped paper "Due to Bereavement").
  ["env_bartriptrap_cs_enter_1"] = { { t = 0.9, text = "In the rain, the taxi drives off." }, { t = 3.8, text = "Bigby goes down the steps to the door of the Trip Trap." } },
  ["env_bartriptrap_cs_enter_15"] = { { t = 2.8, text = "On the door, a sign: Sorry, we're closed, with a taped-on paper: Due to Bereavement." } },
  -- The locked door: knocks (knock sounds 1.0-1.7), the knob and the shoulder (knob lock 2.6, wood crack 5.0), the kick (0.7).
  ["env_bartriptrap_use_door_1"] = "Bigby knocks on the door.",
  ["env_bartriptrap_use_door_2"] = "Bigby knocks on the door.",
  ["env_bartriptrap_use_door_3"] = "Bigby knocks on the door.",
  ["env_bartriptrap_use_door_4"] = { { t = 2.3, text = "Bigby turns the knob: the door is locked." }, { t = 4.8, text = "He rams the door with his shoulder; it holds." } },
  ["env_bartriptrap_use_door_5"] = "Bigby kicks the door.",
  -- Gren opens (door sound 0.4), the Bûcheron walks up (3.8) before Gren's line names him.
  ["env_bartriptrap_cs_dooropens_3"] = { { t = 0.2, text = "The door opens, and Gren is there." }, { t = 3.6, text = "The Woodsman comes up too." } },
  -- Inside (barTalk1): Bigby walks in 1.3, Gren stumbles 12.6; Gren rubs his shoulder (gerry_shoulderRub) in 5, 16, 17.
  ["env_bartriptrap_cs_bartalk1_1"] = { { t = 1.2, text = "Bigby walks into the bar." }, { t = 12.4, text = "Gren staggers away." } },
  ["env_bartriptrap_cs_bartalk1_5"] = "Gren rubs his shoulder.",
  ["env_bartriptrap_cs_bartalk1_16"] = { { t = 1.1, text = "Gren rubs his shoulder." } },
  ["env_bartriptrap_cs_bartalk1_17"] = { { t = 1.9, text = "Gren rubs his shoulder." } },
  ["env_bartriptrap_cs_bartalk1_7"] = { { t = 0.0, text = "The Woodsman sits at the bar." }, { t = 23.1, text = "Gren leans behind the bar to get a drink." } },
  ["env_bartriptrap_cs_bartalk1_13"] = { { t = 0.5, text = "Gren pours himself another drink." } },
  -- The drinks (barTalk2): Gren drinks 0.2 and pours again 16.4; gives the Bûcheron a glass 4.8; Bigby pours 0.0 and
  -- Gren toasts 4.8 before "Aux morts"; the slap (fist swing 0.3, glass break 0.9); everyone drinks (12, 13).
  ["env_bartriptrap_cs_bartalk2_1"] = { { t = 0.1, text = "Gren downs his drink in one gulp." }, { t = 16.2, text = "He pours himself another." } },
  ["env_bartriptrap_cs_bartalk2_7"] = { { t = 4.6, text = "Gren hands the Woodsman a glass." } },
  ["env_bartriptrap_cs_bartalk2_8"] = { { t = 0.0, text = "Bigby pours himself a drink." }, { t = 4.6, text = "Gren raises his glass." } },
  ["env_bartriptrap_cs_bartalk2_10"] = { { t = 0.0, text = "With a backhand, Bigby sends Gren's glass smashing." } },
  ["env_bartriptrap_cs_bartalk2_12"] = "Gren and the Woodsman down their drinks.",
  ["env_bartriptrap_cs_bartalk2_13"] = "Bigby takes a sip.",
  -- The struggle (miniStruggle): punch impact 3.6, the Bûcheron shoves 9.6, they grapple 14.1; Bigby breaks it up (2)
  -- or watches, arms crossed, until it ends (3: struggleEnds 3.1, hit 3.6, the Bûcheron's cry 4.3).
  ["env_bartriptrap_cs_ministruggle_1"] = { { t = 3.4, text = "Gren hits the Woodsman!" }, { t = 9.4, text = "The Woodsman shoves him back." }, { t = 13.9, text = "They grapple!" } },
  ["env_bartriptrap_cs_ministruggle_2"] = "Bigby forces them apart.",
  ["env_bartriptrap_cs_ministruggle_3"] = { { t = 0.0, text = "Bigby lets them fight." }, { t = 3.0, text = "They finally let go of each other." } },
  -- The Bûcheron leaves: turns away 2.9 (finishConversation_1); walks out, door slam 4.3 (grenCapper_1).
  ["env_bartriptrap_cs_finishconversation_1"] = { { t = 2.7, text = "The Woodsman turns on his heel." } },
  ["env_bartriptrap_cs_grencapper_1"] = { { t = 4.0, text = "The Woodsman walks out, slamming the door." } },
  -- Gren passes out (grenSitB_toSitPassedOut 3.1); Bigby shakes him (bigbyWakesColin, borrowed) or looks at him.
  ["env_bartriptrap_cs_grencapper_7"] = { { t = 3.0, text = "Gren slumps in his seat." }, { t = 6.0, text = "He stops moving." } },
  ["env_bartriptrap_use_gren_1"] = "Bigby shakes Gren to wake him. Gren doesn't move.",
  ["env_bartriptrap_use_gren_2"] = "Gren is slumped in his seat, motionless.",
  -- Holly's room: the door 0.0; HollyTroll asleep from the start (troll form, as episode 1 said it); no look.
  ["env_bartriptrap_cs_hollysroom_1"] = { { t = 0.0, text = "Bigby pushes open the door to Holly's room." }, { t = 1.8, text = "Holly is asleep there, in her troll form." } },
  ["env_bartriptrap_use_holly_3"] = { { t = 1.6, text = "Bigby shakes Holly. She doesn't wake up." } },
  ["env_bartriptrap_use_holly_4"] = { { t = 1.6, text = "Bigby shakes Holly. She doesn't wake up." } },
  ["env_bartriptrap_use_cot_1"] = "Bigby looks at the cot.",
  ["env_bartriptrap_use_crateofalcohol_1"] = "Bigby leans over a crate full of liquor bottles.",
  -- Lily's box (obj_boxLily, GetsBoxFromUnderCot, PutsBoxDown, rummage 0.4); Holly stirs 5.0 before "C'est toi, Woody ?".
  ["env_bartriptrap_use_box_1"] = "Bigby pulls a cardboard box out from under the cot.",
  ["env_bartriptrap_use_box_2"] = { { t = 0.0, text = "Bigby sets the box down and rummages through it." }, { t = 4.8, text = "Holly stirs in her sleep." } },
  -- Things looked at (rule 6). Bottle: ReFables103 obj_bottleBufkin (dark blue bottle, label "BORDEAUX"; the brand
  -- name is not legible, left out). Brooch: ReBase obj_broochBrass (brass loops and spirals, episode 2 wording).
  -- Cylinder: Fables103 obj_glamourCylinder (the episode 2 "petit cylindre décoré"), shaken 2.5.
  -- Photo: Fables103 obj_photoLilyFaith (no line names anyone: three young women with a ribbon at the neck, one
  -- with a white flower in her hair, a man in a cap behind them), held 1.2-8.8.
  ["env_bartriptrap_use_winebottle_1"] = "Bigby picks up a wine bottle and reads the label: a Bordeaux.",
  ["env_bartriptrap_use_brooch_1"] = "Bigby picks up a brass brooch made of loops and spirals.",
  ["env_bartriptrap_use_glamourtube_1"] = { { t = 0.0, text = "Bigby picks up a small decorated cylinder." }, { t = 2.4, text = "He shakes it." } },
  ["env_bartriptrap_use_photograph_1"] = { { t = 0.0, text = "Bigby picks up a photo: three smiling young women, ribbons tied at their necks, and behind them a man in a cap." }, { t = 4.5, text = "One has short black hair, another a white flower in her chestnut hair, the third long brown hair." } },
  -- The address book (obj_addressBookLily; pages Fables103 obj_addressBookLilyPages_detail / PagesB_detail: initials
  -- with addresses, "June 17 - GET GLAMOURS TODAY!!" at the top of the first page). Picked up in hollyStirs2_1
  -- (card sound 1.4, flipping 0.3; a hang-up motion at 0.0 overlaps, left out); the pages are said in phoneCall_1
  -- (8 s of flipping before "un de ces noms est celui de la sorcière").
  ["env_bartriptrap_cs_hollystirs2_1"] = "Bigby picks up an address book and leafs through it.",
  ["env_bartriptrap_cs_phonecall_1"] = { { t = 0.3, text = "In the book, initials, each followed by an address. At the top of a page, a June 17 note: get glamours today." } },
  -- The phone call: Bigby walks to the bar phone 1.2 and picks up 11.7 (phoneCall_4); hangs up and leaves before the
  -- fade-out (21: 13.2, 22: 14.3).
  ["env_bartriptrap_cs_phonecall_4"] = { { t = 1.1, text = "Bigby heads for the bar's phone." }, { t = 11.5, text = "He picks up." } },
  ["env_bartriptrap_cs_phonecall_21"] = { { t = 13.1, text = "Bigby hangs up and walks away." } },
  ["env_bartriptrap_cs_phonecall_22"] = { { t = 14.1, text = "Bigby hangs up and walks away." } },
  -- env_greenleafApt: Aunty Greenleaf's apartment (episode 3, act III). Written 2026-11-13 from
  -- extracted\ad\worklists\103\env_greenleafApt.txt, choretimes.tsv and the pictures named below.
  -- Arrival: fade-in 0-2.9 s; Bigby's walk-and-turn 1.7 s; Snow's run ends 4.5 s; both walk 9.2 s to door 23
  -- (env_doorNumbersGreenLeafApartment shows 22 and 23: a building corridor).
  ["env_greenleafapt_cs_enter_1"] = { { t = 1.8, text = "Bigby walks down an apartment building hallway." }, { t = 4.4, text = "Snow runs up to join him." }, { t = 9.1, text = "They walk down the hallway to a door." } },
  -- At the closed door: approach and leave (steps), knock (sounds 1.2 s), ear to the door, kick stopped by Snow
  -- (the door object is not animated in _8: no kick lands), Bigby backs off (_11, Snow: Merci).
  ["env_greenleafapt_use_greenleafdoor_1"] = "Bigby walks up to the door.",
  ["env_greenleafapt_use_greenleafdoor_5"] = { { t = 0.5, text = "Bigby steps away from the door." } },
  ["env_greenleafapt_use_greenleafdoor_6"] = { { t = 1.0, text = "Bigby knocks on the door." } },
  ["env_greenleafapt_use_greenleafdoor_7"] = { { t = 0.1, text = "Bigby presses his ear to the door." } },
  ["env_greenleafapt_use_greenleafdoor_8"] = { { t = 0.1, text = "Bigby steps back, ready to kick the door in." }, { t = 1.6, text = "Snow raises her hands to stop him." } },
  ["env_greenleafapt_use_greenleafdoor_11"] = { { t = 1.0, text = "Bigby takes a step back." } },
  -- The door kicked in (door and kick 1.0 s, Rachel cowers 1.35 s): Rachel's look (brief), first branch. Not
  -- named until she says "Rachel" (kickTheDoor_6), so "la fillette" in _2 to _5 and _7.
  ["env_greenleafapt_cs_kickthedoor_1"] = { { t = 0.9, text = "Bigby kicks the door in." }, { t = 1.3, text = "Right behind it, a brown-haired little girl in a yellow flowered dress cowers." } },
  ["env_greenleafapt_cs_kickthedoor_2"] = { { t = 5.9, text = "The girl straightens up and takes a few steps." } },
  ["env_greenleafapt_cs_kickthedoor_3"] = { { t = 7.8, text = "The girl straightens up and takes a few steps." } },
  ["env_greenleafapt_cs_kickthedoor_4"] = { { t = 8.7, text = "The girl straightens up and takes a few steps." } },
  ["env_greenleafapt_cs_kickthedoor_5"] = { { t = 8.7, text = "The girl straightens up and takes a few steps." } },
  ["env_greenleafapt_cs_kickthedoor_7"] = { { t = 0.5, text = "Snow crouches in front of the girl." } },
  ["env_greenleafapt_cs_kickthedoor_6"] = { { t = 5.7, text = "Snow stands back up." } },
  -- The door opens (door object 0.5 s, creaks): Rachel's look, second branch. Then she rubs her eyes and opens
  -- the door wider (action_rachelOpensDoor, creak); her name comes in the same exchange, so "la fillette".
  ["env_greenleafapt_cs_dooropens_1"] = { { t = 0.4, text = "The door opens: a brown-haired little girl in a yellow flowered dress appears." } },
  ["env_greenleafapt_cs_dooropens_16"] = "The girl rubs her eyes.",
  ["env_greenleafapt_cs_dooropens_8"] = { { t = 1.2, text = "The girl rubs her eyes." } },
  ["env_greenleafapt_cs_dooropens_4"] = { { t = 9.9, text = "The girl opens the door wide." } },
  ["env_greenleafapt_cs_dooropens_5"] = { { t = 9.2, text = "The girl opens the door wide." } },
  ["env_greenleafapt_cs_dooropens_6"] = { { t = 1.6, text = "The girl opens the door wide." } },
  ["env_greenleafapt_cs_dooropens_7"] = { { t = 2.2, text = "The girl opens the door wide." } },
  ["env_greenleafapt_cs_dooropens_10"] = { { t = 8.4, text = "The girl opens the door wide." } },
  ["env_greenleafapt_cs_dooropens_12"] = { { t = 6.3, text = "The girl opens the door wide." } },
  -- Going in: Bigby walks past Rachel (5.7 s, her hands to face 6.9 s), Snow crouches 9.0 s; lookAround_6 is the
  -- walk after lookAround_1/2/4; Rachel shuts the front door (door close sound 2.1 s) in the six freeWalk chores.
  ["env_greenleafapt_cs_lookaround_3"] = { { t = 5.7, text = "Bigby walks in past Rachel, who raises her hands to her face." }, { t = 8.9, text = "Snow crouches beside her." } },
  ["env_greenleafapt_cs_lookaround_6"] = "Bigby and Snow walk into the apartment.",
  ["env_greenleafapt_cs_freewalkfromsnow_1"] = { { t = 2.0, text = "Rachel closes the front door behind them." } },
  ["env_greenleafapt_cs_freewalkfromsnow_2"] = { { t = 2.0, text = "Rachel closes the front door behind them." } },
  ["env_greenleafapt_cs_freewalkfromsnow_3"] = { { t = 2.0, text = "Rachel closes the front door behind them." } },
  ["env_greenleafapt_cs_freewalkfrombigby_1"] = { { t = 2.0, text = "Rachel closes the front door behind them." } },
  ["env_greenleafapt_cs_freewalkfrombigby_2"] = { { t = 2.0, text = "Rachel closes the front door behind them." } },
  ["env_greenleafapt_cs_freewalkfrombigby_3"] = { { t = 2.0, text = "Rachel closes the front door behind them." } },
  -- Things in the apartment. Closet: door opened 0.0-3.2 s (sound 1.0 s), closed (sounds 1.5-2.1 s). The package
  -- (ReFables103_ar_txmesh obj_packageGreenLeafApartment: "Deliver to: Aunty Greenleaf", "Return Address: The
  -- Butcher", which Bigby reads aloud). Partition (scene object obj_partitionWallA, picture env_partitionsGreenLeafApartment:
  -- painted wooden panels, a free-standing screen): Bigby steps and leans forward 1.1 s. Wind chimes: head looks up
  -- from 0.0 s, chime sound 3.7 s. Portrait (hotspot obj_greenLeafPortraitLogical, picture ReFables103
  -- env_portraitAGreenLeafApartment, oval frame; the only portrait texture of this place, a woman with glasses
  -- holding the arm of a girl in Rachel's yellow flowered dress; Snow's later line asks for photos of Rachel). Deer skull (env_skullDeerGreenLeafApartment: skull, antlers,
  -- oval wooden plaque). Stove: crouch 0.0 s. Record player (env_cabinetMusicPlayerGreenLeafApartment).
  ["env_greenleafapt_use_closetdoor_1"] = { { t = 0.8, text = "Bigby opens a closet door." } },
  ["env_greenleafapt_use_closetdoor_2"] = "In the closet, a package addressed to Aunty Greenleaf.",
  ["env_greenleafapt_use_closetdoor_5"] = { { t = 1.4, text = "Bigby closes the closet." } },
  ["env_greenleafapt_use_partition_1"] = { { t = 1.0, text = "Bigby leans over to peek behind a folding screen." } },
  ["env_greenleafapt_use_windchimes_1"] = "Bigby looks up at a hanging wind chime.",
  ["env_greenleafapt_use_portrait_1"] = "An oval portrait: a woman in glasses, her hand on the arm of a little girl in a yellow flowered dress.",
  ["env_greenleafapt_use_deerskull_1"] = "On the wall, a deer skull with its antlers.",
  ["env_greenleafapt_use_stove_1"] = { { t = 0.1, text = "Bigby crouches in front of the stove." } },
  ["env_greenleafapt_use_recordplayer_1"] = "Bigby looks at a record player.",
  -- The tree (obj_treeLargeGreenLeafApartment, the one burnt later) and the glamour tube (picture Fables103_ar_txmesh
  -- obj_glamourCylinder: painted wood, a white stag among branches). Pick-up 1.1 s, Snow hands on knees 6.1 s;
  -- Bigby starts working the tube at 2.05 s (_2, _4, _5) or 5.05 s (_3); in _6 Snow stops Rachel 0.0 s, rumble
  -- 0.3 s with camera shake, Bigby stumbles back 0.7 s.
  ["env_greenleafapt_use_glamourtree_1"] = "Bigby stops in front of a large tree growing inside the apartment.",
  ["env_greenleafapt_use_glamourtube_1"] = { { t = 1.0, text = "Bigby picks up a painted wooden tube decorated with a white stag." }, { t = 6.0, text = "Snow leans toward Rachel, hands on her knees." } },
  ["env_greenleafapt_use_glamourtube_2"] = { { t = 1.9, text = "Bigby tries to open the tube." } },
  ["env_greenleafapt_use_glamourtube_3"] = { { t = 4.9, text = "Bigby tries to open the tube." } },
  ["env_greenleafapt_use_glamourtube_4"] = { { t = 1.9, text = "Bigby tries to open the tube." } },
  ["env_greenleafapt_use_glamourtube_5"] = { { t = 1.9, text = "Bigby tries to open the tube." } },
  ["env_greenleafapt_use_glamourtube_6"] = { { t = 0.0, text = "Snow holds Rachel back. A rumble shakes the room; Bigby staggers back." } },
  -- The glamour drops: the tube clicks open 0.0 s; Rachel's transform voice 2.2 s, then Greenleaf's 4.2 s; the
  -- Greenleaf agent lands 3.3 s and rises 3.8 s (Rachel has no timed block). Greenleaf's look (brief), not named:
  -- Snow says "Aunty Greenleaf" just after. Then neck stretch 0.0 s with a crack 0.6 s, Snow crosses arms 0.4 s.
  ["env_greenleafapt_cs_notrachelatall_1"] = { { t = 0.0, text = "Bigby opens the tube." }, { t = 2.2, text = "Rachel transforms: in her place rises a gray-haired woman in a pale dress with brown trim." } },
  ["env_greenleafapt_cs_notrachelatall_9"] = "Greenleaf cracks her neck. Snow crosses her arms.",
  ["env_greenleafapt_cs_notrachelatall_2"] = "Bigby advances on Greenleaf, menacing.",
  ["env_greenleafapt_cs_notrachelatall_7"] = "Bigby advances on Greenleaf, menacing.",
  ["env_greenleafapt_cs_mainauntiegthread_8"] = { { t = 3.2, text = "Greenleaf sits down." } },
  -- The tree. burnIt_1: Greenleaf stands 24.3 s, rumble 25.0 s, Bigby staggers 25.0 s (borrowed stumble).
  -- burnIt_7/_2/_14: Greenleaf runs and takes a stop-the-fight stance (beautyStandA_toStandStopFight).
  -- burnIt_3: Greenleaf plays a shoved reaction 1.75 s as Bigby walks up, lighter flame 3.95 s.
  -- bigbyBurnsTree_1 starts with the whole fire (fx_fireTree A/B/C, sparks, smoke), Bigby steps back 1.8 s,
  -- Greenleaf crouches 35.1 s, Snow and Bigby walk off 40.5-42.1 s, fade-out 42.6 s.
  ["env_greenleafapt_cs_burnit_1"] = { { t = 24.2, text = "Greenleaf stands up. A rumble shakes the room, and Bigby staggers." } },
  ["env_greenleafapt_cs_burnit_7"] = { { t = 14.1, text = "Greenleaf rushes over and steps in the way, arms spread wide." } },
  ["env_greenleafapt_cs_burnit_2"] = { { t = 3.3, text = "Greenleaf rushes over and steps in the way, arms spread wide." } },
  ["env_greenleafapt_cs_burnit_14"] = { { t = 27.0, text = "Greenleaf rushes over and steps in the way, arms spread wide." } },
  ["env_greenleafapt_cs_burnit_3"] = { { t = 1.2, text = "Bigby steps forward and pushes Greenleaf aside." }, { t = 3.5, text = "He flicks on his lighter and sets the tree on fire." } },
  ["env_greenleafapt_cs_bigbyburnstree_1"] = { { t = 0.0, text = "Flames engulf the whole tree. Bigby steps back." }, { t = 35.0, text = "Greenleaf crouches down." }, { t = 40.4, text = "Snow and Bigby leave." } },
  -- Leaving without burning: both turn to go, Snow stops and turns back to Greenleaf; burnIt_11: Snow turns
  -- 6.7 s, Bigby 8.6 s; burnIt_23 walks them out (fade-out 4.3 s).
  -- Left out: Bigby's arms-out talk gestures (askedAboutCrane), Snow's crossed arms, Greenleaf's gestures in
  -- burnIt_22, Rachel's eye rub and walk in glamourTree_2, Snow standing up in glamourTube_7. Chores of this place
  -- missing from env_greenleafApt.dlog (use_bedroomDoor_1, rachel_ambients_4/6/9, burnIt_15/17/18/20) are not written.
  ["env_greenleafapt_cs_burnit_12"] = { { t = 1.8, text = "Bigby and Snow head for the exit." }, { t = 5.2, text = "Snow stops and turns back to Greenleaf." } },
  ["env_greenleafapt_cs_burnit_19"] = { { t = 1.8, text = "Bigby and Snow head for the exit." }, { t = 5.2, text = "Snow stops and turns back to Greenleaf." } },
  ["env_greenleafapt_cs_burnit_5"] = { { t = 9.9, text = "Bigby and Snow head for the exit." }, { t = 13.3, text = "Snow stops and turns back to Greenleaf." } },
  ["env_greenleafapt_cs_burnit_4"] = { { t = 4.9, text = "Bigby and Snow head for the exit." }, { t = 8.3, text = "Snow stops and turns back to Greenleaf." } },
  ["env_greenleafapt_cs_burnit_21"] = { { t = 43.4, text = "Bigby and Snow head for the exit." }, { t = 47.0, text = "Snow stops and turns back to Greenleaf." } },
  ["env_greenleafapt_cs_burnit_11"] = { { t = 6.6, text = "Snow turns on her heel, then Bigby does too." } },
  ["env_greenleafapt_cs_burnit_23"] = "Bigby and Snow leave the apartment.",
  -- env_puddingAndPie (episode 3): the taxi, the club, Georgie, then the dressing room with Crane, Nerissa and Viviane.
  -- Play order from the dialog graph (Fables103_ar_data env_puddingAndPie.dlog, read with a scratch copy of dlglines):
  -- cs_enter_12, cs_enter_1, 2 or 3, choice (cs_enter_11 plays while it is on screen) 4/5/6/7, cs_enter_8, 9 or 10,
  -- cs_enterDressingRoom_1, choice (7 on screen) 2/3/5/6, 8, choice (14) 9/10/11/12, 13, 15, choice (20) 16..19,
  -- cs_snow180_1, choice (snow180_7) 2..5, snow180_6, choice (11) 8/9/12/10, craneCrimes or whoDunnit branches,
  -- cs_arrestCrane_1, choice (2) 3/5/4/6, arrestCrane_7, choice (8) 9 or 9a/10/11/12, arrestCrane_13, then the back alley.
  -- dev_1/2/3 hang off a separate debug start: left out.
  -- Arrival: rain (fx_rainSphere*), taxi stops 1.0, Bigby steps out 2.97; Snow gets out 2.1 in cs_enter_1, taxi leaves
  -- 5.42; Bigby kicks the front door (action_bigbyKicksInWoodsmanDoor, imp_door_final_kick, obj_doorPuddingNPieFront) 11.32.
  ["env_puddingandpie_cs_enter_12"] = { { t = 0.8, text = "In the rain, a taxi stops in front of the Pudding 'n' Pie. Bigby gets out." } },
  ["env_puddingandpie_cs_enter_1"] = { { t = 2.0, text = "Snow gets out too, and the taxi drives off." }, { t = 11.1, text = "Bigby kicks the club's door open." } },
  ["env_puddingandpie_cs_enter_11"] = "Bigby and Snow walk forward.",
  ["env_puddingandpie_cs_enter_6"] = { { t = 0.5, text = "Bigby hits Georgie." } },
  -- cs_enter_8: Crane's voice from the back; Snow plays action_mrToadGlamourGrabsBigbyArm 4.54, Georgie stumbles 6.01
  -- (grab 6.14, body 6.23). cs_enter_9/10: phone dial tone 1.1 (fol_telephone_tone_fast_dial_7Digit).
  ["env_puddingandpie_cs_enter_8"] = { { t = 5.9, text = "Snow pushes Georgie aside, and he stumbles." } },
  ["env_puddingandpie_cs_enter_9"] = { { t = 1.0, text = "Georgie dials a number on his phone." } },
  ["env_puddingandpie_cs_enter_10"] = { { t = 1.0, text = "Georgie dials a number on his phone." } },
  -- The dressing room (obj_doorPuddingNPieDressingRoom): sk54_idle_craneShakesNerissa drives Crane and Nerissa;
  -- craneBacksAwayFromNerissa 1.82 / 3.06; the ring is obj_ringCrane_crane (craneStandCowers_fiddlesWithRing).
  ["env_puddingandpie_cs_enterdressingroom_1"] = { { t = 0.0, text = "Snow opens the dressing room door. Inside, Crane is shaking Nerissa." } },
  ["env_puddingandpie_cs_enterdressingroom_2"] = { { t = 1.7, text = "Crane lets go of Nerissa and backs away." } },
  ["env_puddingandpie_cs_enterdressingroom_5"] = { { t = 1.7, text = "Crane lets go of Nerissa and backs away." } },
  ["env_puddingandpie_cs_enterdressingroom_6"] = { { t = 2.9, text = "Crane lets go of Nerissa and backs away." } },
  ["env_puddingandpie_cs_enterdressingroom_3"] = { { t = 0.7, text = "Bigby grabs Crane by the shirt, ready to hit him." }, { t = 5.5, text = "He lets go, and Crane backs away." } },
  ["env_puddingandpie_cs_enterdressingroom_8"] = { { t = 0.0, text = "Vivian comforts Nerissa." }, { t = 4.7, text = "Crane fiddles with his ring." } },
  ["env_puddingandpie_cs_enterdressingroom_11"] = "Bigby slaps Crane.",
  ["env_puddingandpie_cs_enterdressingroom_13"] = { { t = 0.0, text = "Crane tries to use his ring on Nerissa." } },
  -- _15: bodyfall 2.30, idle_craneOnFloorCrying 3.91, weeping 8.33. _17: bigbyStandA_punchFist 8.12, imp_slap 8.79.
  ["env_puddingandpie_cs_enterdressingroom_15"] = { { t = 2.2, text = "Crane collapses to the floor, in tears." } },
  ["env_puddingandpie_cs_enterdressingroom_17"] = { { t = 8.0, text = "Bigby pounds his fist into his palm." } },
  ["env_puddingandpie_cs_snow180_1"] = { { t = 0.0, text = "Snow crouches next to Crane." } },
  ["env_puddingandpie_cs_cranecrimes_1"] = { { t = 7.0, text = "Bigby holds his head in his hands." } },
  ["env_puddingandpie_cs_cranecrimes_8"] = { { t = 0.5, text = "Bigby holds his head in his hands." } },
  -- The arrest: craneRisesToHisFeet 10.25; _9/_9a bigbyPunchesCrane, punch and bone crunch 1.2, fx_bloodSpurt 1.33
  -- (BackAlley.lua logic "3PuddingAndPie - Broke Crane's Nose"); _10/_11 bigbyGrabsCraneByCollar 1.23 / 1.84;
  -- _13 grabs Crane by the shirt 0.0 (grab 0.39), shoves (woodsmanShovesBigby borrowed), Crane stumbles 3.19,
  -- dressing room door closes 16.16.
  ["env_puddingandpie_cs_arrestcrane_7"] = { { t = 10.2, text = "Crane gets back up." } },
  ["env_puddingandpie_cs_arrestcrane_9"] = { { t = 0.9, text = "Bigby punches Crane and breaks his nose. Blood spurts." } },
  ["env_puddingandpie_cs_arrestcrane_9a"] = { { t = 0.9, text = "Bigby punches Crane and breaks his nose. Blood spurts." } },
  ["env_puddingandpie_cs_arrestcrane_10"] = { { t = 1.2, text = "Bigby grabs Crane by the collar." } },
  ["env_puddingandpie_cs_arrestcrane_11"] = { { t = 1.8, text = "Bigby grabs Crane by the collar." } },
  ["env_puddingandpie_cs_arrestcrane_13"] = { { t = 0.2, text = "Bigby grabs Crane by the shirt and shoves him ahead. Crane stumbles." }, { t = 15.9, text = "The dressing room door closes behind them." } },
  -- env_fabletownBackAlley (episode 3): the alley, Mary and the Tweedles, the fight, Bigby as a werewolf, the end.
  -- Play order from the dialog graph (env_fabletownBackAlley.dlog): cs_enter_1, choice (cs_enter_7 on screen) 2/3/4/5,
  -- cs_enter_6, cs_enter_8, choice (13 on screen) 9..12, cs_startFight_1, timer_openingDodge_1, success_openingDodge_1
  -- then fail_openingDodge_1 (always), walk 1 (loop_gauntlet / move_ chores are started by BackAlley.lua with
  -- ChorePlay, not as exchanges: left out; trigger_bigbyGetsShot_N are gun shots heard on their own: left out),
  -- cs_wallStagger_1, timer_wallStagger_1 or _2, walk 2, cs_kneeStagger_1, timer_kneeStagger_1 and/or _3,
  -- cs_fullWerewolf_1, timer_rageThrow_1, use_dumpster_1/2 or use_electricalBox_1/2 (then cs_quadrupedRun_1/2) or
  -- fail_rageThrow_1, timer_pounce_1 / fail_pounce_2, cs_liftDum_1, timer_airConditionerSlam_1 (use_slamDum_1..5),
  -- cs_shotInBack_1, timer_clawDee_1, use_dee_1 (timer_throwDee_1, use_bloodyMary_1 / use_neonSignTarget_1 /
  -- fail_throwDee_1) or fail_clawDee_1, timer_grabShotgun_1, success_ / fail_grabShotgun_1, choice
  -- (cs_grabDumByTheThroat_5 on screen) cs_murderDum_1 or cs_showMercy_1, cs_pinnedByMary_1, timer_futileStruggle_1,
  -- cs_snowSurrendersCrane_1, choice (6 on screen) 2/3/4/5, 7, 8 or 9, 10, end of the episode.
  -- cs_enter_1: lightning 2.46 / thunder 3.1; bigbyPushesCraneWhileWalking 7.91, body 8.30, puddle 8.73, Crane rises 9.22;
  -- obj_carGenericB stop 22.30, Bigby idle_bigbyFightB 28.04, obj_genericCarB_drivesOverCurb 30.57 (gravel skid 32.0),
  -- Snow stepBack 33.78, Snow/Crane turn and run 36.6-39.4, Crane stumble 41.03, carGenericB stop 42.47 (brakes 43.9),
  -- obj_carCrookedMan stop 55.23 then obj_carCrane/obj_carTweedle/obj_carGenericA 57.5-58.1; tweedlesExitCarWithGuns
  -- (obj_carTweedle) 62.56; Mary's first appearance: action_maryExitsCar (obj_carCrookedMan) 64.09, her look here
  -- (brief: ReBase sk55_bloodyMaryG_*, Fables103 sk55_bloodyMary_*); action_maryLoadsGun 81.9 (obj_gunRevolverBloodyMary).
  -- She is called "la femme" until cs_enter_8 (her name is first said there: "Bloody Mary, c'est ça").
  ["env_fabletownbackalley_cs_enter_1"] = { { t = 3.0, text = "In a thunderstorm, Bigby and Snow come out into an alley with Crane." }, { t = 7.7, text = "Bigby shoves Crane, who falls into a puddle." }, { t = 22.1, text = "A car pulls up and stops." }, { t = 27.9, text = "Bigby raises his guard." }, { t = 30.4, text = "The car takes off again and drives up onto the sidewalk. Snow steps back." }, { t = 36.5, text = "Snow and Crane turn and run." }, { t = 40.9, text = "Crane stumbles. The car blocks their way." }, { t = 55.1, text = "More cars pull up and stop." }, { t = 62.4, text = "Dee and Dum get out of a car, armed with shotguns." }, { t = 63.9, text = "A woman with black hair streaked with red, dressed in black, red symbols tattooed on her arms, gets out of another car." }, { t = 81.7, text = "The woman loads a revolver." } },
  -- cs_enter_6: sk55_action_snowPunchesCrane 0.90, punch 1.31 (Crane: "Ouf."; Mary later: "T'as bobo au ventre ?").
  ["env_fabletownbackalley_cs_enter_6"] = { { t = 0.8, text = "Snow punches Crane in the stomach." } },
  ["env_fabletownbackalley_cs_enter_8"] = { { t = 30.6, text = "Mary barks like a dog." } },
  -- The fight begins: Mary turns away 11.0, Dee/Dum raise their shotguns 11.9-12.0, cock 12.4; dodge: trash can shot.
  ["env_fabletownbackalley_cs_startfight_1"] = { { t = 10.9, text = "Mary walks away. Dee and Dum shoulder their shotguns." } },
  ["env_fabletownbackalley_timer_openingdodge_1"] = "They're about to fire!",
  ["env_fabletownbackalley_success_openingdodge_1"] = "Bigby dodges the shots!",
  -- fail_openingDodge_1: shots 0.0-3.1 with blood splats, Snow benson_handsToMouth 10.40, Bigby idle_bigbyWereStandA 28.59.
  ["env_fabletownbackalley_fail_openingdodge_1"] = { { t = 0.0, text = "Dee and Dum open fire: Bigby is riddled with buckshot." }, { t = 10.1, text = "Snow puts her hands to her mouth." }, { t = 28.4, text = "Bigby rises, hunched, facing Dee and Dum." } },
  -- The walk under fire: stagger to the wall, shot in the arm, knees, growls.
  ["env_fabletownbackalley_cs_wallstagger_1"] = "Hit, Bigby staggers against the wall.",
  ["env_fabletownbackalley_timer_wallstagger_1"] = "Bigby straightens up and moves on.",
  ["env_fabletownbackalley_timer_wallstagger_2"] = { { t = 0.0, text = "Hit in the arm!" }, { t = 2.2, text = "Bigby straightens up and moves on." } },
  ["env_fabletownbackalley_chorescrubber_wallstagger_1"] = "Bigby growls, leaning against the wall.",
  ["env_fabletownbackalley_cs_kneestagger_1"] = "Hit, Bigby falls to his knees.",
  ["env_fabletownbackalley_chorescrubber_kneestagger_1"] = "Bigby tries to get up.",
  ["env_fabletownbackalley_timer_kneestagger_1"] = "Bigby gets up, growling.",
  -- timer_kneeStagger_3: idle_bigbyWereStandScream 0.46, Tweedles walk backward 3.77. cs_fullWerewolf_1: BigbyWere
  -- stand B to C 0.02, howl (Wolf_out_weller) 0.8, slow motion camera.
  ["env_fabletownbackalley_timer_kneestagger_3"] = { { t = 0.4, text = "Bigby roars!" }, { t = 3.7, text = "Dee and Dum back away." } },
  ["env_fabletownbackalley_cs_fullwerewolf_1"] = "Bigby, now a werewolf, howls!",
  -- The throw: obj_dumpsterFabletownBackAlleyB (action_bigbyWereShovesDumpster, moves 1.5, Tweedles dodge 2.2) or
  -- obj_electricalPanelFabletownBackAlley (ripped off 1.1, crash and sparks 3.0, dodge 4.1); fail: bigbyScreams 0.0,
  -- runQuadruped 1.23.
  ["env_fabletownbackalley_timer_ragethrow_1"] = "Within reach: a dumpster, an electrical box.",
  ["env_fabletownbackalley_use_dumpster_1"] = { { t = 0.0, text = "Bigby shoves the dumpster at them!" }, { t = 2.1, text = "They dodge it." } },
  ["env_fabletownbackalley_use_dumpster_2"] = { { t = 0.0, text = "Bigby shoves the dumpster at them!" }, { t = 2.1, text = "They dodge it." } },
  ["env_fabletownbackalley_use_electricalbox_1"] = { { t = 1.0, text = "Bigby rips off an electrical box!" }, { t = 2.9, text = "He throws it; they dodge it." } },
  ["env_fabletownbackalley_use_electricalbox_2"] = { { t = 1.0, text = "Bigby rips off an electrical box!" }, { t = 2.9, text = "He throws it; they dodge it." } },
  ["env_fabletownbackalley_fail_ragethrow_1"] = { { t = 0.0, text = "Bigby howls!" }, { t = 1.2, text = "He charges on all fours!" } },
  ["env_fabletownbackalley_cs_quadrupedrun_1"] = "Bigby charges on all fours!",
  ["env_fabletownbackalley_cs_quadrupedrun_2"] = "Bigby charges on all fours!",
  -- Lère (Dum): action_bigbyWereAttacksDum 2.21 (timer) / 1.23 (fail); slams into obj_airConditionerFabletownBackAlley.
  ["env_fabletownbackalley_timer_pounce_1"] = { { t = 0.3, text = "They fire!" }, { t = 2.1, text = "Bigby pounces on Dum!" } },
  ["env_fabletownbackalley_fail_pounce_2"] = { { t = 0.0, text = "They fire!" }, { t = 1.1, text = "Bigby leaps on Dum and hits him!" } },
  ["env_fabletownbackalley_cs_liftdum_1"] = "Bigby pins Dum against an air conditioner!",
  ["env_fabletownbackalley_timer_airconditionerslam_1"] = "Dum is choking.",
  ["env_fabletownbackalley_use_slamdum_1"] = "Bigby slams him into the air conditioner!",
  ["env_fabletownbackalley_use_slamdum_2"] = "Again!",
  ["env_fabletownbackalley_use_slamdum_3"] = "Again!",
  ["env_fabletownbackalley_use_slamdum_4"] = "Again!",
  ["env_fabletownbackalley_use_slamdum_5"] = "Again!",
  -- Li (Dee): deeShootsBigbyWere 0.0; bigbyWereHitsDee 0.0, grabs him to throw 2.1, Mary maryLeansAgainstCar_tauntsBigby
  -- 4.8; fail: sk15_action_deeReactsToShrapnel, shot 1.32, metal hits 1.5, gun drop 1.82.
  ["env_fabletownbackalley_cs_shotinback_1"] = "Dee shoots Bigby in the back!",
  ["env_fabletownbackalley_timer_clawdee_1"] = "Bigby advances on Dee!",
  ["env_fabletownbackalley_use_dee_1"] = { { t = 0.0, text = "Bigby hits Dee!" }, { t = 2.0, text = "He lifts him up to throw him." }, { t = 4.7, text = "Leaning against a car, Mary taunts him." } },
  ["env_fabletownbackalley_fail_clawdee_1"] = { { t = 1.3, text = "Dee fires; shrapnel hits him." }, { t = 1.8, text = "He drops his shotgun." } },
  -- Throw targets: the car Mary leans on (maryDodgesDeeBeingThown 0.46, crash 1.24) or the neon sign
  -- obj_signFabletownBackAlleyNeonJazz (picture Fables103_ar_txmesh env_signBackAlleyJazz: "JAZZ LOUNGE", and its
  -- cracked version), sparks 1.24.
  ["env_fabletownbackalley_timer_throwdee_1"] = "Bigby holds Dee: where to throw him?",
  ["env_fabletownbackalley_fail_throwdee_1"] = "Hit, Bigby drops Dee!",
  ["env_fabletownbackalley_use_bloodymary_1"] = { { t = 0.0, text = "Bigby throws Dee at Mary!" }, { t = 1.0, text = "She dodges; Dee crashes into the car." } },
  ["env_fabletownbackalley_use_neonsigntarget_1"] = { { t = 0.0, text = "Bigby throws Dee into the Jazz Lounge sign!" }, { t = 1.1, text = "It bursts into sparks." } },
  -- The shotgun: dumSwingsGunAtBigbyWere 0.0; bigbyWereDisarmsDum, gun slides away 1.70, blows 2.9 / 4.88.
  ["env_fabletownbackalley_timer_grabshotgun_1"] = "Dum swings his shotgun down at Bigby!",
  ["env_fabletownbackalley_success_grabshotgun_1"] = { { t = 0.0, text = "Bigby rips the shotgun from Dum and throws it away." }, { t = 2.8, text = "He hits Dum." } },
  ["env_fabletownbackalley_fail_grabshotgun_1"] = { { t = 0.0, text = "Dum beats Bigby with his shotgun." }, { t = 1.6, text = "Bigby wrenches the gun away from him." }, { t = 4.8, text = "He hits Dum." } },
  -- Kill or spare: idle_bigbyWerePinsDumAgainstWall; bigbyWereLetsDumGo 5.42 (fall 6.42); bigbyWereRipsOutDumThroat 0.0.
  ["env_fabletownbackalley_cs_grabdumbythethroat_5"] = "Bigby holds Dum pinned against the wall.",
  ["env_fabletownbackalley_cs_showmercy_1"] = { { t = 5.3, text = "Bigby lets go of Dum, who falls to the ground." } },
  ["env_fabletownbackalley_cs_murderdum_1"] = "Bigby rips out Dum's throat.",
  -- Mary: maryStandA_toHoldsGun 8.2, shot (bigbyWereGetsShotSilverBullet) 11.53, fall (rubble) 21.78,
  -- maryGetsAxeFromCar (obj_carCrookedMan, obj_axeWoodsman_Mary) 29.3, maryWalk_dragsAxe 37.48; futile struggle:
  -- axe on shoulder 9.31, BigbyWere kicked over 14.75, maryHoldsAxeAboveBigby 20.77; lowers it 14.3 in _1.
  ["env_fabletownbackalley_cs_pinnedbymary_1"] = { { t = 8.1, text = "Mary aims her revolver at Bigby." }, { t = 11.4, text = "She fires. Bigby is hit." }, { t = 21.6, text = "Bigby collapses." }, { t = 29.2, text = "Mary takes an axe from her car." }, { t = 37.4, text = "She comes back, dragging the axe along the ground." } },
  ["env_fabletownbackalley_timer_futilestruggle_1"] = { { t = 9.1, text = "Mary rests the axe on her shoulder." }, { t = 14.6, text = "She rolls Bigby over with her foot." }, { t = 20.7, text = "She raises the axe above him!" } },
  ["env_fabletownbackalley_cs_snowsurrenderscrane_1"] = { { t = 14.2, text = "Mary lowers her axe." } },
  -- _7: action_crookedManGivesMarySignal on obj_carCrookedMan (agent CrookedMan inside, unnamed) 2.48, window 2.79;
  -- Snow runs 18.3, crouches 19.5, cakePrinceCradledBySnow 25.57; Crane walks 27.08 until Mary's belittlesCrane 43.45.
  ["env_fabletownbackalley_cs_snowsurrenderscrane_7"] = { { t = 2.4, text = "The window of Mary's car rolls down; inside, someone signals to her." }, { t = 18.2, text = "Snow runs over and kneels by Bigby." }, { t = 25.5, text = "She takes him in her arms." }, { t = 27.0, text = "Crane cautiously walks toward Mary." } },
  -- _10: maryBreaksBigbyWereArm 0.0 (bone break 0.53); Mary turns away 13.54; action_nerissaPeaksThroughDoor 23.58;
  -- door 29.42, obj_carCrookedMan_start 31.21; fade out 36.84.
  ["env_fabletownbackalley_cs_snowsurrenderscrane_10"] = { { t = 0.0, text = "Mary breaks Bigby's arm." }, { t = 13.4, text = "She turns on her heel and walks away." }, { t = 23.5, text = "Through a half-open door, Nerissa peeks out." }, { t = 29.3, text = "A car door slams; Mary's car starts and drives away." } },
  -- nexttimeon_episode4 (trailer of episode 4, after the end of episode 3). Order: nexttimeon_episode3_cs_enter_1 (title
  -- card, nothing shown), swineheart_1, snow_1, woodsman_1, nerissa_3, enter_4 (Lère killed) or enter_5 (spared),
  -- jack_1, enter_3. Shots begin at their ui_overlay_fadeIn. enter_4 left out: its only shot is a 0.3 s pose of
  -- sk15_dum103 whose content the data do not show.
  ["nexttimeon_episode4_cs_swineheart_1"] = { { t = 2.3, text = "Bigby lies on a couch, eyes closed." }, { t = 7.9, text = "Swineheart straightens up beside him." } },
  ["nexttimeon_episode4_cs_snow_1"] = { { t = 1.5, text = "Bigby gets up, and Snow spins around." } },
  ["nexttimeon_episode4_cs_woodsman_1"] = { { t = 1.5, text = "The Woodsman violently shoves Bigby." } },
  ["nexttimeon_episode4_cs_nerissa_3"] = { { t = 0.3, text = "In his office, Bigby leans back in his chair. Nerissa is seated." } },
  ["nexttimeon_episode4_cs_enter_5"] = { { t = 0.3, text = "Mary loads her revolver." } },
  ["nexttimeon_episode4_cs_jack_1"] = { { t = 1.0, text = "Bigby walks up to Jack." } },
  ["nexttimeon_episode4_cs_enter_3"] = { { t = 0.2, text = "Bufkin glues the pieces of the Magic Mirror back together." }, { t = 4.6, text = "In a car, someone gives a signal." }, { t = 10.2, text = "Bigby staggers backward." } },
  -- ===== Episode 4 (Fables104, "In Sheep's Clothing"), written 2026-11-14 from extracted\ad\drafts\104 (seven drafts, reviewed by Claude) =====
  -- ===================================================================================
  -- previouslyon_episode3 (recap of episode 3, Fables104). Each recap chore plays one PreviouslyOn104_
  -- copy of an episode 3 (or episode 1) chore, but NOT from its time 0: the sub-chore's control
  -- "Time" keys (read with scratch_bigbyapt\subchore.cs, output in scratch_bigbyapt\offsets.txt) give
  -- the part shown, e.g. _25 shows showMercy_1 from 5.46 s to 9.59 s. Times below = recap time.
  -- Play order (preload list of Fables104 PreviouslyOn.lua): 33, 2, 3, 9, 13, 14, 15, 7, 8, 23, 34,
  -- 25, 26, 27, 29 (12, 24 and 32 are not preloaded: alternatives or unused; written anyway).
  -- The recap's lines (previouslyon_episode3_french.landb, 37 texts) are not dialog exchanges.
  -- Left out: _2 (Bufkin, shown about 1.4 s between fade-in and fade-out, nothing but his lines).
  -- _33: env_fabletownAndersen_intro_cs_enter_6 (episode 1) from 0 to 10.3 s; Toad armsOut 6.04 s.
  ["previouslyon_episode3_cs_enter_33"] = { { t = 1.0, text = "Bigby, cigarette in hand, faces Toad." }, { t = 5.9, text = "Toad spreads his arms." } },
  -- _3: endInvestigation_1 from 55.8 s: craneSmashMirrorLamp (54.6-58.1), glass shatters at 0.5 s.
  ["previouslyon_episode3_cs_enter_3"] = { { t = 0.2, text = "Crane smashes the Magic Mirror with a golden lamp." } },
  -- _9: env_puddinpie_cs_nerissa_key_1 from 23.7 s: bigbyHoldsRoomKey_turnsOverKey (20.8-25.7); key tag
  -- "Open Arms" as described in episode 3.
  ["previouslyon_episode3_cs_enter_9"] = { { t = 0.2, text = "Bigby turns a key over in his fingers; the tag reads Open Arms." } },
  -- _12 and _13 replace each other (Beauty's line differs by an earlier choice): Beauty behind the
  -- ticket window (obj_previouslyOnFables103_ticketWindowOpenArmsLobby), arms crossed.
  ["previouslyon_episode3_cs_enter_12"] = { { t = 0.3, text = "At the Open Arms, behind the ticket window, Beauty has her arms crossed." } },
  ["previouslyon_episode3_cs_enter_13"] = { { t = 0.3, text = "At the Open Arms, behind the ticket window, Beauty has her arms crossed." } },
  -- _14: fight_cs_enter_1 from 12.3 s: Beast coupleStepsForward (9.0-17.1), Bigby coupleStepsBack (10.2-14.9).
  ["previouslyon_episode3_cs_enter_14"] = { { t = 0.3, text = "In the hotel hallway, Beast steps forward; Bigby backs away." } },
  -- _15: fight_cs_enter_7 from 5.8 s: beastTacklesBigby 6.1, beastGrabsBigbyCollar 6.5 (recap 0.3, 0.6).
  ["previouslyon_episode3_cs_enter_15"] = { { t = 0.2, text = "Beast charges Bigby and grabs him by the collar." } },
  -- _7: enterDressingRoom_1 from 0.8 s: idle_craneShakesNerissa.
  ["previouslyon_episode3_cs_enter_7"] = { { t = 0.2, text = "In the Pudding 'n' Pie dressing room, Crane shakes Nerissa." } },
  -- _8: snow180_1 from 8.4 s: Crane on the floor crying (craneOnFloorCrying), Snow stood up from beside him.
  ["previouslyon_episode3_cs_enter_8"] = { { t = 0.3, text = "Crane cries on the floor; Snow stands near him." } },
  -- _23: openingDodge_1 from 0 s: Dum fires 1.4, Dee 2.4 (shotgun sounds 0, 0.6, 1.4, 2.3); rain ambience.
  ["previouslyon_episode3_cs_enter_23"] = { { t = 0.1, text = "In the alley, in the rain, Dee and Dum open fire: Bigby is riddled with buckshot." } },
  -- _34: kneeStagger_3 from 0.5 s: BigbyWere walks (0-3.9) and growls (2.2); first BigbyWere shot of the recap.
  ["previouslyon_episode3_cs_enter_34"] = { { t = 0.1, text = "Bigby, transformed into a werewolf, advances with a growl." } },
  -- _24 / _25 (one per episode 3 ending): murderDum_1 from 0 s (ripsOutDumThroat); showMercy_1 from
  -- 5.46 s (bigbyWereLetsDumGo 5.42, body fall at recap 2.5).
  ["previouslyon_episode3_cs_enter_24"] = { { t = 0.1, text = "Bigby rips out Dum's throat." } },
  ["previouslyon_episode3_cs_enter_25"] = { { t = 0.2, text = "Bigby lets go of Dum, who falls to the ground." } },
  -- _26: pinnedByMary_1 from 11.6 s: bigbyWereGetsShotSilverBullet 11.5, shot sound at recap 0.
  ["previouslyon_episode3_cs_enter_26"] = { { t = 0.0, text = "Mary shoots Bigby, who is hit." } },
  -- _27: snowSurrendersCrane_7 from 29.3 s: Snow cradling Bigby (idle_snowComfortCakePrince), Crane walkCautious.
  ["previouslyon_episode3_cs_enter_27"] = { { t = 0.2, text = "Snow, kneeling, holds Bigby in her arms. Crane steps cautiously toward Mary." } },
  -- _29: snowSurrendersCrane_10 from 0 s (maryBreaksBigbyWereArm, bone crunch 0.5), then from 15.4 s at
  -- recap 4.3 (Mary turned away, walking: turn180LeftToWalk 13.5-17.8).
  ["previouslyon_episode3_cs_enter_29"] = { { t = 0.2, text = "Mary breaks Bigby's arm." }, { t = 4.3, text = "Mary walks away." } },
  -- _32: snowSurrendersCrane_10 from 33.1 s: obj_carCrookedMan_start (31.2-36.4).
  ["previouslyon_episode3_cs_enter_32"] = { { t = 0.1, text = "Mary's car drives off." } },
  -- killedDum / showMercyDum: these two chores are in the Fables105 archive (scene
  -- adv_previouslyOnFables104), same parts as _24 and _25 (murderDum from 0 s, showMercy from 5.46 s).
  ["previouslyon_episode3_killeddum"] = { { t = 0.1, text = "Bigby rips out Dum's throat." } },
  ["previouslyon_episode3_showmercydum"] = { { t = 0.2, text = "Bigby lets go of Dum, who falls to the ground." } },
  -- ===================================================================================
  -- env_bigbyApartment104_recreated (Bigby's apartment after the back alley). Dialog order read from the
  -- .dlog graph (scratch_bigbyapt\graph.txt). Rows of episode 4 only (enter_5 is 54.65 s long in
  -- Fables104; the 15.15 s rows are episode 1's).
  -- enter_5: idle_bigbyAsleepOnCouch 0-29.3 (fade-in to 5.2); Mary walks in holding the axe on her shoulder
  -- (maryWalkHoldAxeOnShoulder_toStandHoldAxe 22.7), raisesAxeToChopAtBigby 27.1; at 29.3 Bigby shirtless,
  -- sitting, swineHeartOperatesOnBigby, revealsBrokenArm 29.4 with left elbow bent backwards
  -- (lee_poseElbowLBendBackwards), swoosh 29.1; Snow walks in 47.6, arms crossed 49.6.
  ["104:env_bigbyapartment_cs_enter_5"] = { { t = 5.4, text = "In his apartment, Bigby, asleep on the couch, sits up." }, { t = 22.6, text = "Suddenly, Mary steps forward, an axe on her shoulder." }, { t = 26.9, text = "She raises the axe over Bigby!" }, { t = 29.2, text = "Bigby wakes with a start: Swineheart is operating on him." }, { t = 47.4, text = "Snow walks up and crosses her arms." } },
  -- enter_6: action_swineheartRemovesBulletFromBigby 5.9 (pincers). The later bullet removals are left out (rule 8).
  ["env_bigbyapartment_cs_enter_6"] = { { t = 5.7, text = "Swineheart pulls out a bullet with pincers." } },
  ["env_bigbyapartment_cs_enter2_5"] = { { t = 0.0, text = "Bigby lifts his broken arm." } },
  -- Left out: enter2_15 (snowStandA_toHandsOnKnees 3.7: sitting or bending, no sit sound; doubtful) and
  -- enter2_20 (Snow only turns, no walk follows); the bullet removals after enter_6 (rule 8).
  -- swineheartPart2_9: bandagesBigbysWounds 5.8, cleansHands 15.3.
  ["env_bigbyapartment_cs_swineheartpart2_9"] = { { t = 5.7, text = "Swineheart dresses Bigby's wounds." }, { t = 15.2, text = "He cleans his hands." } },
  -- snowTalk_1: Bigby puffs a cigarette 1.2; Swineheart putsAwayMedicalTools 2.9 (obj_medicalBagSwineheart).
  ["env_bigbyapartment_cs_snowtalk_1"] = { { t = 1.1, text = "Bigby smokes a cigarette. Swineheart puts his instruments away in his bag." } },
  -- snowTalk_8: Bigby stands holding his side 8.7; Swineheart walks out 10.4 (door 9.0); Bigby takes a bottle
  -- from the fridge 18.3 (fridge sounds 19.0-21.3) and drinks 21.8 (swig sounds).
  ["env_bigbyapartment_cs_snowtalk_8"] = { { t = 8.6, text = "Bigby stands, holding his side." }, { t = 10.3, text = "Swineheart leaves." }, { t = 18.2, text = "Bigby takes a bottle from the fridge and takes a swig." } },
  -- snowTalk_18: action_snowTouchesBigbyHurtArm 8.7.
  ["env_bigbyapartment_cs_snowtalk_18"] = { { t = 8.6, text = "Snow puts her hand on Bigby's hurt arm." } },
  -- snowTalk_24: Bigby walks 8.7-17.1 to obj_doorBigbyAptBedroom (door sound 17.4), grabs obj_shirtBigbyHangin 21.6.
  ["env_bigbyapartment_cs_snowtalk_24"] = { { t = 8.6, text = "Bigby heads for his bedroom door." }, { t = 21.4, text = "He takes down a shirt." } },
  -- snowTalk_29: adjustsTie 0, dustsShirtOff 2.2.
  ["env_bigbyapartment_cs_snowtalk_29"] = { { t = 0.0, text = "Bigby, now in a shirt, adjusts his tie." } },
  -- snowTalk_26/25/28/27 (Bigby's answers): beautySlamsDoorClosed on Bigby, obj_doorBigbyAptBedroom, door sound.
  ["env_bigbyapartment_cs_snowtalk_26"] = { { t = 0.7, text = "Bigby closes his bedroom door." } },
  ["env_bigbyapartment_cs_snowtalk_25"] = { { t = 0.9, text = "Bigby closes his bedroom door." } },
  ["env_bigbyapartment_cs_snowtalk_28"] = { { t = 0.7, text = "Bigby closes his bedroom door." } },
  ["env_bigbyapartment_cs_snowtalk_27"] = { { t = 1.3, text = "Bigby closes his bedroom door." } },
  -- snowDirectives_11: bigbyStandA_toSitA 12.2, chair sound 14.3.
  ["env_bigbyapartment_cs_snowdirectives_11"] = { { t = 12.1, text = "Bigby sits down." } },
  -- snowDirectives2_15: phone ringing at 0, action_snowRunsAndAnswersPhone 3.1 ("Résidence Wolf").
  ["env_bigbyapartment_cs_snowdirectives2_15"] = { { t = 3.0, text = "Snow rushes to answer the phone." } },
  -- snowDirectives2_24: Bigby gets up 2.6 and walks 4.9 (obj_doorBigbyAptHallway opens 5.5); Snow walks out
  -- 15.3, door closes 17.9.
  ["env_bigbyapartment_cs_snowdirectives2_24"] = { { t = 2.5, text = "Bigby gets up and walks Snow to the door." }, { t = 15.2, text = "Snow leaves." } },
  -- snowLeaves_2/5/3/4 (answers to Colin): Bigby toWalk then door open and close.
  ["env_bigbyapartment_cs_snowleaves_2"] = { { t = 9.4, text = "Bigby leaves the apartment." } },
  ["env_bigbyapartment_cs_snowleaves_5"] = { { t = 6.4, text = "Bigby leaves the apartment." } },
  ["env_bigbyapartment_cs_snowleaves_3"] = { { t = 12.1, text = "Bigby leaves the apartment." } },
  ["env_bigbyapartment_cs_snowleaves_4"] = { { t = 11.8, text = "Bigby leaves the apartment." } },
  -- snowLeaves_7: hallway with obj_doorHallwayBigbyOffice; Bigby walkSlow 1.5, hurt stance; Nerissa
  -- idle_nerissaStandHoldPurse from 4.6 (obj_purseFaith_nerissa); Bigby opens the office door 15.1 (sound
  -- 15.9); Nerissa happy 17.7.
  ["env_bigbyapartment_cs_snowleaves_7"] = { { t = 1.4, text = "Bigby walks slowly down a hallway. Further on, Nerissa waits, purse in hand." }, { t = 15.0, text = "He opens his office door." } },
  -- Bone setting (after Swineheart says he can set the fracture himself).
  -- use_brokenArm_2: bigbySitOnCouchHurt_toBigbySetsBrokenArmAttemptHoldsFingers.
  ["env_bigbyapartment_use_brokenarm_2"] = { { t = 0.0, text = "Bigby tries to straighten his broken arm." } },
  -- NEW_BONE_STUFF_1: setsBrokenArmAttempt, bone sound 0.0; Snow handCoversMouth 1.4.
  ["env_bigbyapartment_new_bone_stuff_1"] = { { t = 0.0, text = "Bigby pulls on his arm." }, { t = 1.3, text = "Snow covers her mouth." } },
  -- NEW_BONE_STUFF_3: bigbySitOnCouchHurtBrokenArm_toSitOnCouchHurt at 0; _4 and _5: grabs it again at 0.9.
  ["env_bigbyapartment_new_bone_stuff_3"] = { { t = 0.0, text = "Bigby lets go of his arm." } },
  ["env_bigbyapartment_new_bone_stuff_5"] = { { t = 2.2, text = "Bigby grabs his arm again." } },
  -- boneSetting_4: bigbySetsBrokenArmAttempt with bone crunch 0.1 (Swineheart's bandaging starts 3.4 of
  -- 4.04 s: too late to say).
  ["bg_bigbyapartment_bonesetting_4"] = { { t = 0.0, text = "Bigby straightens his arm with one sharp jerk." } },
  -- logic_boneSetting_1: action_swineheartSetsBigbysBrokenArm 0 (crunch 2.1), Snow scaredTake 3.4.
  ["env_bigbyapartment_logic_bonesetting_1"] = { { t = 0.0, text = "Swineheart grabs Bigby's broken arm and straightens it with one sharp jerk." }, { t = 3.3, text = "Snow jumps." } },
  -- env_bigbyOffice (episode 4, act I): Bigby's office, Nerissa's visit, then Blanche at the door and the
  -- walk to the elevator. Written 2026-11-14 from extracted\ad\worklists\104\env_bigbyOffice.txt and the
  -- episode 4 rows of choretimes.tsv (rows 433983-463600). No use_ chore in this dialog, so no object shot;
  -- Nerissa and Blanche already have their looks (no look here). Nerissa's ribbon is in her episode 2 look.
  -- Arrival (episode 4 rows, 41.3 s; episode 1 has another 13.2 s chore of the same name): title card
  -- 0-7 s (left out, as in episode 3), Nerissa standing with her purse 6.7 s, Bigby ends his walk 11.3 s
  -- and pushes the door 12.5 s (door sound 15.2 s), both walk in 17.0 / 20.8 s, Bigby sits 21.6 s with his
  -- hand to his head 22.4 s (borrowed taxi motion), Nerissa sits 22.1 s. ad-check.ps1 flags 21.4 s because it
  -- reads the first length row of this name (episode 1, 13.2 s); the episode 4 chore is 41.3 s.
  ["104:env_bigbyoffice_cs_enter_1"] = { { t = 7.0, text = "Outside Bigby's office, Nerissa stands waiting, purse in hand." }, { t = 11.2, text = "Bigby arrives and opens the door for her." }, { t = 21.4, text = "They go in. Bigby sits behind his desk and holds his head; Nerissa sits down." } },
  -- Bigby's answers to "Ça va ?": sits up 0.0, cough (bigbySitA_cough 1.55 s, 3.6 s in _6); the line "." is the cough.
  ["env_bigbyoffice_cs_enter_4"] = { { t = 1.4, text = "Bigby coughs." } },
  ["env_bigbyoffice_cs_enter_5"] = { { t = 1.4, text = "Bigby coughs." } },
  ["env_bigbyoffice_cs_enter_6"] = { { t = 3.5, text = "Bigby coughs." } },
  ["env_bigbyoffice_cs_enter_7"] = { { t = 1.4, text = "Bigby coughs." } },
  -- The cigarettes: Bigby offers the pack 0.0 (pack tap 2.4 s), Nerissa takes one 7.8 s (pull-out sound 9.0 s);
  -- Bigby lights his own (bigbySitA_lightsUpCigarette, flame 12.9 s), then hers (action_bigbyLightsNerissaCigarette
  -- 13.7-17.8 s, second flame 16.1 s, her cigarette animated from 13.7 s).
  ["env_bigbyoffice_cs_enter_11"] = { { t = 0.0, text = "Bigby holds out his pack of cigarettes to Nerissa." }, { t = 7.7, text = "She takes one." }, { t = 12.7, text = "Bigby lights his cigarette with his lighter." }, { t = 16.7, text = "Then he lights Nerissa's." } },
  -- Questions: Nerissa scratches at her ribbon 29.2 s (nerissaSitSmokeB_scratchesRibbon_add). Bigby's
  -- leaning, ash flicks and puffs (enter_12/13/14, questions_3 to _8) left out.
  ["env_bigbyoffice_cs_questions_1"] = { { t = 29.1, text = "Nerissa scratches at her ribbon." } },
  -- Nerissa's speech: faithStandSmoke_showsOffRibbon 32.5 s (the motion of Espoir showing her ribbon in episode 1).
  ["env_bigbyoffice_cs_nerissatalk_1"] = { { t = 32.4, text = "Nerissa shows her ribbon." } },
  -- bigbyHelps_7: rubs her neck 3.0 s, puts out her cigarette 8.8 s (ashtray sound 11.0 s), shows her ribbon
  -- 15.2 s ("Tu aimes ?"). bigbyHelps_1: wipes away tears 1.55 s. cs_bigbyHelps_1: scratches the ribbon 1.16 s.
  -- Bigby's arms-on-desk moves (bigbyHelps_2 to _5, _11 to _15) left out.
  ["env_bigbyoffice_bigbyhelps_7"] = { { t = 2.9, text = "Nerissa rubs her neck." }, { t = 8.7, text = "She stubs out her cigarette in the ashtray." }, { t = 15.1, text = "She shows her ribbon." } },
  ["env_bigbyoffice_bigbyhelps_1"] = { { t = 1.4, text = "Nerissa wipes away her tears." } },
  ["env_bigbyoffice_cs_bigbyhelps_1"] = { { t = 1.1, text = "Nerissa scratches at her ribbon." } },
  -- The ribbon. _1: Bigby puts out his cigarette 9.5 s (ashtray sound 12.0 s), stands 12.0 s (chair 13.4 s).
  -- _6: Bigby walks and steps forward 0.0, Nerissa looks at him. _2/_3/_4: reach motions from 0.0 and Bigby's
  -- part of the knock-over action (0.44 s; 4.83 s in _3, after the lines). _7: Nerissa jumps up and knocks
  -- the chair over 0.0 (chair hits the floor 0.9 s), Bigby picks it up 18.8 s (sounds 20.3-21.6 s), she sits
  -- 21.1 s then hunches 23.9 s, Bigby sits 24.8 s. _5: Bigby sits 4.85 s, Nerissa hunched 6.75 s (her borrowed
  -- standing motion 0.64 s runs under her sitting idle: left out).
  ["env_bigbyoffice_cs_nerissaribbon_1"] = { { t = 9.4, text = "Bigby stubs out his cigarette in the ashtray and stands up." } },
  ["env_bigbyoffice_cs_nerissaribbon_6"] = "Bigby takes a few steps toward Nerissa.",
  ["env_bigbyoffice_cs_nerissaribbon_2"] = { { t = 0.3, text = "Bigby reaches for Nerissa's ribbon." } },
  ["env_bigbyoffice_cs_nerissaribbon_4"] = { { t = 0.3, text = "Bigby reaches for Nerissa's ribbon." } },
  ["env_bigbyoffice_cs_nerissaribbon_3"] = { { t = 4.7, text = "Bigby reaches for Nerissa's ribbon." } },
  ["env_bigbyoffice_cs_nerissaribbon_7"] = { { t = 0.0, text = "Nerissa jumps up and knocks her chair over." }, { t = 18.7, text = "Bigby sets the chair back up." }, { t = 21.0, text = "Nerissa sits back down, hunched over, and Bigby sits back down too." } },
  ["env_bigbyoffice_cs_nerissaribbon_5"] = { { t = 4.7, text = "Bigby sits back down. Nerissa hunches over in her chair." } },
  -- Comfort: _6 Nerissa hunched and crying (no line); _4 Bigby's arm around her 0.13 s, knock 8.8 s; _10 she takes
  -- his hand 0.0 (holds it 1.0 s), knock 4.5 s; _9 she stands up with a start 0.0 (chair 0.9 s). _2, _3, _5 left out
  -- (gestures; the crying is heard).
  ["env_bigbyoffice_cs_bigbycomforts_6"] = "Nerissa cries.",
  ["env_bigbyoffice_cs_bigbycomforts_4"] = { { t = 0.1, text = "Bigby puts an arm around Nerissa." }, { t = 8.7, text = "Someone knocks at the door." } },
  ["env_bigbyoffice_cs_bigbycomforts_10"] = { { t = 0.0, text = "Nerissa takes Bigby's hand." }, { t = 4.4, text = "Someone knocks at the door." } },
  ["env_bigbyoffice_cs_bigbycomforts_9"] = "Nerissa starts and gets up.",
  -- Blanche arrives. snowArrives_1: both stand 0.12 s, Bigby starts walking 4.8 s, Nerissa grabs his wrist 5.3 s.
  -- convoAtDoor_1: Blanche pushes the door 0.5 s (sound 0.0), Nerissa lets go 1.0 s, Bigby turns and steps
  -- forward 2.8-4.3 s, Nerissa sits 5.2 / 6.6 s (chair 6.6 s).
  ["env_bigbyoffice_cs_snowarrives_1"] = { { t = 0.1, text = "Bigby stands up too." }, { t = 5.2, text = "Bigby heads for the door; Nerissa holds him back by the wrist." } },
  ["env_bigbyoffice_cs_convoatdoor_1"] = { { t = 0.3, text = "Snow opens the door. Nerissa lets go of Bigby's wrist." }, { t = 4.2, text = "Bigby joins Snow at the door, and Nerissa sits back down." } },
  -- convoAtDoor_8: Nerissa stands with her purse 5.9 s (purse 3.35 s, chair 9.0 s), walks off 21.5-25 s; Bigby
  -- turns and walks to his desk 29.7-35 s (drawer 33.5 s, the drawer is said in the answer chores).
  ["env_bigbyoffice_cs_convoatdoor_8"] = { { t = 5.8, text = "Nerissa stands, purse in hand." }, { t = 21.4, text = "Nerissa leaves." }, { t = 29.5, text = "Bigby goes back to his desk." } },
  -- Bigby's answers to "Qu'est-ce qu'elle t'a raconté ?": drawer 0.0 (sound 0.0), cigarette pack picked up 1.64 s
  -- (obj_cigarettePackBigby_Bigby). _20: throat-slit gesture 9.5 s with "C'est comme ça qu'Espoir et Lily sont
  -- mortes", Blanche's hand over her mouth 11.8 s. _10 and _12 hold the same gesture, a pack throw and the hand
  -- over the mouth, which do not fit their lines: left out. _14 to _19, _22, _23 (talk gestures) left out.
  ["env_bigbyoffice_cs_convoatdoor_9"] = "Bigby rummages in a drawer and takes out a pack of cigarettes.",
  ["env_bigbyoffice_cs_convoatdoor_10"] = "Bigby rummages in a drawer and takes out a pack of cigarettes.",
  ["env_bigbyoffice_cs_convoatdoor_12"] = "Bigby rummages in a drawer and takes out a pack of cigarettes.",
  ["env_bigbyoffice_cs_convoatdoor_20"] = { { t = 0.0, text = "Bigby rummages in a drawer and takes out a pack of cigarettes." }, { t = 9.4, text = "Bigby makes a throat-slitting gesture." }, { t = 11.7, text = "Snow puts her hand to her mouth." } },
  ["env_bigbyoffice_cs_convoatdoor_21"] = "Bigby rummages in a drawer and takes out a pack of cigarettes.",
  -- Leaving with Blanche. snowBusiness_9: Bigby pushes the door 0.0 (sound 0.2 s), both walk off 1.1-10.9 s,
  -- Blanche presses the elevator button 17.7 s (sound 18.3 s). snowBusiness_1 (other branch): Bigby lights a
  -- cigarette 0.0 (flame 0.7 s). snowBusiness_4: Blanche turns to walk 7.75 s, Bigby 9.3 s. snowBusiness_23:
  -- button 0.0 (sound 0.7 s).
  ["env_bigbyoffice_cs_snowbusiness_9"] = { { t = 0.0, text = "Bigby opens the door; he and Snow leave the office." }, { t = 17.6, text = "Snow presses the elevator button." } },
  ["env_bigbyoffice_cs_snowbusiness_1"] = "Bigby lights a cigarette.",
  ["env_bigbyoffice_cs_snowbusiness_4"] = { { t = 7.6, text = "Snow and Bigby start walking again." } },
  ["env_bigbyoffice_cs_snowbusiness_23"] = "Snow presses the elevator button.",
  -- expectations_16: elevator bell 1.9 s, doors open 4.4 s, Bigby walks in and turns round 4.8-10.7 s, Blanche
  -- looks at her watch 8.0 s, doors close 13.7 s, Blanche turns and walks away 14.4 / 15.8 s (fade 21.9 s never plays).
  ["env_bigbyoffice_cs_expectations_16"] = { { t = 4.5, text = "The elevator doors open; Bigby steps in and turns around." }, { t = 7.9, text = "Snow looks at her watch." }, { t = 13.5, text = "The doors close, and Snow walks away." } },
  -- env_beautyBeastApt: Belle and Bête's apartment (episode 4, act I, ends on the big choice). Written 2026-11-14
  -- from extracted\ad\worklists\104\env_beautyBeastApt.txt, choretimes.tsv and the pictures named below.
  -- Belle and Bête already described in episodes 1 to 3: no look.
  -- Arrival: elevator bell 0.0 s, Bigby starts walking 0.56 s, stops and turns 1.56 s; elevator closes 3.3 s.
  ["env_beautybeastapt_cs_enter_1"] = { { t = 0.4, text = "Bigby steps out of the elevator and walks down the hallway." } },
  -- The front door: knock (sounds 0.79-1.43 s), handle tried (locked sound 0.77 s).
  ["env_beautybeastapt_use_beautybeastdoor_1"] = { { t = 0.6, text = "Bigby knocks on the door." } },
  ["env_beautybeastapt_use_beautybeastdoor_2"] = { { t = 0.5, text = "Bigby tries to open it: the door is locked." } },
  -- Who opens (one or the other, by the lines): door peek anim 0.17 s, door sound 0.92 s (Belle);
  -- Bête's peek 0.53 s, door sound 1.22 s. The chain (obj_chainFaithApt) is animated only in the blockers,
  -- so it is said only when it is taken off (metal unlatch sound in _20 and beastAtDoor_1).
  ["env_beautybeastapt_closeup_beautybeastdoor_exit_1"] = { { t = 0.8, text = "The door opens a crack: Beauty peeks out." } },
  ["env_beautybeastapt_closeup_beautybeastdoor_exit_2"] = { { t = 1.0, text = "The door opens a crack: Beast peeks out." } },
  -- At the door: Bigby's wide-armed shrug 0.2 s. Neck stretches (gerry_ borrowed) and looks behind left out.
  ["env_beautybeastapt_cs_beautyatdoor_15"] = { { t = 0.1, text = "Bigby shrugs, arms spread." } },
  -- Let in: door slammed 0.96-0.99 s, chain unlatched 1.55 s, door opens 2.51 s (Bigby pushes it, tries-door
  -- anim 2.37 s), Bigby steps in 7.19 s (beastAtDoor_1: 8.14 s, no push). The room from the scene's own
  -- textures (ReFables104_ar_txmesh env_beautyBeastApartmentWoodenWallPanels, env_rugBeautyBeastApartment,
  -- env_beautyBeastApartmentChandelier, env_paintingsBeautyBeastApartment) and Bigby's lines on its price.
  ["env_beautybeastapt_cs_beautyatdoor_20"] = { { t = 0.8, text = "Beauty closes the door and takes off the chain." }, { t = 2.3, text = "Bigby pushes the door." }, { t = 7.0, text = "He steps into the apartment: wood paneling, rug, chandelier and paintings." } },
  ["env_beautybeastapt_cs_beastatdoor_1"] = { { t = 0.8, text = "Beast closes the door and takes off the chain." }, { t = 2.5, text = "The door opens again." }, { t = 8.0, text = "Bigby steps into the apartment: wood paneling, rug, chandelier and paintings." } },
  -- Belle and Bête leave Bigby for a private word: Bête pushes the side door open 1.03 s (wood door sound
  -- 0.0 s), Belle walks 0.37 s. Their quarrel (bg_hallway_1, bg_inside_1/2, background chores) is left out.
  ["env_beautybeastapt_cs_bigbyarrives_19"] = { { t = 0.3, text = "Beast pushes a door, and he and Beauty go into another room." } },
  -- Things in the living room. Painting: hotspot "oilpainting", next to obj_portraitBeautyBeastApartmentMesh in
  -- Fables104 adv_beautyBeastApartment.scene; picture ReFables104_ar_txmesh env_portraitBeautyBeastApartment
  -- (a man in a green coat holds a woman in a pink gown who holds a glowing red rose; red curtain, mountain).
  -- Chandelier: Bigby looks up (head only); picture env_beautyBeastApartmentChandelier (bronze rings).
  -- Urns: knock anim (tapsArmor / wakesColin borrowed) 0.0-0.18 s, knocks 1.10 and 1.45 s, vase tip sounds
  -- 1.35 and 2.02 s; picture env_urnBeautyBeastApartment (cream, blue roses, gold rim).
  -- Armoire (obj_armoireBeautyBeastAptartment): knock anim 1.03 s, knock sound 2.38 s.
  ["env_beautybeastapt_use_oilpainting_1"] = "On the wall, a portrait: a man in a green coat embraces a woman in a pink gown who holds a red rose.",
  ["env_beautybeastapt_use_chandelier_1"] = "Bigby looks up at the large chandelier.",
  ["env_beautybeastapt_use_ornateurns_1"] = { { t = 0.9, text = "Bigby taps a large urn decorated with blue roses, which wobbles." } },
  ["env_beautybeastapt_use_armoire_1"] = { { t = 2.2, text = "Bigby knocks on a wardrobe." } },
  -- Knocking on the side door (use_beautyBeast_1/2/3): knock from 0.0 s, wood door opens 0.62 s, Belle peeks
  -- 0.87 s and Bête 1.54 s (_2: only Bête peeks), Belle walks out 4.53 s, Bête 6.87 s (_2: 8.08 s).
  -- partingShot_1 (recheck): played after theDecision_1/_2 (jump to cs_partingShot), before theDecision_4 "Attends...":
  -- Bigby leeBodyB_openDoorPullRight_add 0.00 s, door sound 0.01 s, toWalk 0.74 s; Belle and Bête walking since -0.30 / -0.77 s.
  ["env_beautybeastapt_use_beautybeast_1"] = { { t = 0.4, text = "The door opens on Beauty and Beast." }, { t = 4.4, text = "They come back out of the room." } },
  ["env_beautybeastapt_use_beautybeast_2"] = { { t = 0.5, text = "The door opens on Beast." }, { t = 4.4, text = "Beauty and Beast come back out of the room." } },
  ["env_beautybeastapt_use_beautybeast_3"] = { { t = 0.7, text = "Bigby knocks on the door." } },
  ["env_beautybeastapt_cs_partingshot_1"] = "Bigby opens the door. Beauty and Beast follow him.",
  -- The talk. resistance_1/2: Bigby's hand to his head (borrowed bigbySitInTaxi_toSitInTaxiHandToHead) 3.62 /
  -- 3.28 s, then pacing hands on hips (turnAround 4.92 / 4.59 s). fears_15: arms out 3.11 s on "Regardez-vous".
  ["env_beautybeastapt_cs_resistance_1"] = { { t = 3.5, text = "Bigby puts a hand to his forehead, then paces, hands on his hips." } },
  ["env_beautybeastapt_cs_resistance_2"] = { { t = 3.2, text = "Bigby puts a hand to his forehead, then paces, hands on his hips." } },
  ["env_beautybeastapt_cs_fears_15"] = { { t = 2.8, text = "Bigby spreads his arms." } },
  -- The phone: rings 1.66 s (fol_80s_carPhone), Bigby turns 2.49 s. Belle or Bête starts toward it (fears_23 /
  -- fears_24, both toWalk at 0.0 s; the chore names amb_*MovesTowardsPhone). Answering it: Belle's pickup
  -- sound 1.09 s, hang-up 3.11-4.46 s; Bête's pickup 0.22 s, hang-up 3.22-4.60 s.
  ["env_beautybeastapt_cs_fears_18"] = { { t = 2.4, text = "Bigby turns toward the ringing phone." } },
  ["env_beautybeastapt_cs_fears_23"] = "Beauty steps toward the phone.",
  ["env_beautybeastapt_cs_fears_24"] = "Beast steps toward the phone.",
  ["env_beautybeastapt_amb_beautymovestowardsphone_2"] = { { t = 0.9, text = "Beauty picks up the phone, then hangs up." } },
  ["env_beautybeastapt_amb_beastmovestowardsphone_2"] = { { t = 0.1, text = "Beast picks up the phone, then hangs up." } },
  -- Or the answering machine: pickup sound 0.0 s, then Belle and Bête's recorded message (phone filter in
  -- bg_outgoingMessage_1), the beep, the CALLER's message (tape sounds 0.0 / 2.32 s). message_5: Bigby picks up
  -- (anims 2.35-2.63 s, sound 3.0 s), hangs up (anim 6.09 s, set down 7.46 s). message_8: the caller hangs up
  -- (filtered hang-up 3.23 s), tape stops 3.93 s.
  ["env_beautybeastapt_cs_message_1"] = "The answering machine kicks in.",
  ["env_beautybeastapt_cs_message_2"] = "A voice leaves a message on the answering machine.",
  ["env_beautybeastapt_cs_message_5"] = { { t = 2.8, text = "Bigby picks up the phone." }, { t = 7.2, text = "He hangs up." } },
  ["env_beautybeastapt_cs_message_8"] = { { t = 3.1, text = "The call cuts off, and the answering machine stops." } },
  -- Belle comforts Bête (action_beautyComfortsBeast 5.91 / 7.94 s); Bête comforts Belle (action_beastComfortsBeauty
  -- on Belle 3.11 s, soft pat sounds 4.2 s).
  ["env_beautybeastapt_cs_obstructed_11"] = { { t = 5.8, text = "Beauty comforts Beast with a gesture." } },
  ["env_beautybeastapt_cs_obstructed_12"] = { { t = 7.8, text = "Beauty comforts Beast with a gesture." } },
  ["env_beautybeastapt_cs_beautytalks_1"] = { { t = 3.0, text = "Beast comforts Beauty with a little pat." } },
  -- Bête talks: both sit 0.0 / 0.29 s (chair sound 0.96 s), Bête takes Belle's arm 11.33 s. insultBigby_1: Belle
  -- stands up 0.0 s, Bête 3.19 s. recap_9: Bigby's menacing walk 0.0 s.
  ["env_beautybeastapt_cs_beasttalks_1"] = { { t = 0.2, text = "Beast and Beauty sit down." }, { t = 11.2, text = "Beast takes Beauty's arm." } },
  -- Recheck: beastTalks_27, Belle (seated) takes Bête's arm: sub-chore sk55_beautySitA_grabsBeastArm 0.00 s (Beauty and Beast tracks), first line 2.09 s.
  ["env_beautybeastapt_cs_beasttalks_27"] = { { t = 0.0, text = "Beauty takes Beast's arm." } },
  ["env_beautybeastapt_cs_insultbigby_1"] = { { t = 0.0, text = "Beauty stands up." }, { t = 3.1, text = "Beast stands up too." } },
  ["env_beautybeastapt_cs_recap_9"] = "Bigby steps forward, menacing.",
  -- The decision: Bigby's answers end with him turning to leave (_5 turn180 16.45 s; _6/_7/_8 toWalk 3.27 s,
  -- _8 has no line); Bête's "Alors... où tu vas ?" (_11) follows, then the big choice: nothing in _11 (rule 14).
  ["env_beautybeastapt_cs_thedecision_5"] = { { t = 16.3, text = "Bigby turns around and walks away." } },
  ["env_beautybeastapt_cs_thedecision_6"] = { { t = 3.2, text = "Bigby walks away." } },
  ["env_beautybeastapt_cs_thedecision_7"] = { { t = 3.2, text = "Bigby walks away." } },
  ["env_beautybeastapt_cs_thedecision_8"] = { { t = 3.2, text = "Without a word, Bigby walks away." } },
  -- The big choice screen (previewChore_1 shows ui_beautyBeastApartment_choice_luckyPawn / _butcherShop and
  -- their neons; pictures Fables104_ar_txmesh ui_beautyBeastApartment_choice_image and _imageNeonSign: the
  -- neon signs "LUCKY PAWN" and "BUTCHER SHOP"). Short and at once (rule 14); the mod names the sides.
  ["env_beautybeastapt_bigchoice_previewchore_1"] = "Two neon signs appear: Lucky Pawn and Butcher Shop.",
  -- Leaving after the choice (pawn shop _1: walk 15.69 s; butcher shop _2: walk 13.52 s).
  ["env_beautybeastapt_cs_thedecision_1"] = { { t = 15.6, text = "Bigby leaves." } },
  ["env_beautybeastapt_cs_thedecision_2"] = { { t = 13.4, text = "Bigby leaves." } },
  -- env_butcherShop: the butcher shop (episode 4, act II). Written 2026-11-14 from extracted\ad\worklists\104\env_butcherShop.txt,
  -- choretimes.tsv and the pictures named below. Versions: the dialog graph (env_butcherShop.dlog, read with a scratch dump of its
  -- nodes) opens on a conditional whose case 0xb58f... checkpoints chk_butcherShopTF1 (Butcher Shop I, path 1) and case 0x729e...
  -- chk_butcherShopTF2 (Butcher Shop II, after the pawn shop). Shared by both: the entrance, deli_butcher_there_1 (the Butcher's
  -- first appearance), the front-room objects, end_deli_conversation, the meat area, lockedDoors, workTheFront, butcherStory, the
  -- delivery door, the black market and what_about_me. Version I only: deli_butcher_there_2/4/8/10-15/17/20/25-30/40,
  -- cs_butcherArrives_4, use_chalkboard_1/3, interog_counter, cs_endInterrogation, end_butcherInterrogation. Version II only:
  -- deli_butcher_there_3/5/7/9/21-24/31-37, cs_butcherArrives_1, use_chalkboard_4/6, glassMess, noticeCoat, craneCoat, wallet,
  -- snowPhoto, mirrorShard. ButcherShop.lua only swaps Bigby's textures for blood-spattered ones on path 1.
  -- Entrance (shared): door and bell 0.3 s, walk 1.7 s, puff 3.3 s. cs_enter_3: cigarette stepped out (tap 1.4 s, scrape 1.9 s).
  ["env_butchershop_cs_enter_1"] = { { t = 0.2, text = "Bigby walks into the butcher shop, a cigarette between his lips, and looks around." } },
  ["env_butchershop_cs_enter_2"] = { { t = 0.0, text = "A no-smoking sign is shown." } },
  ["env_butchershop_cs_enter_3"] = { { t = 1.3, text = "Bigby drops his cigarette and grinds it out with his foot." } },
  -- Front room before the Butcher comes (shared). Bell rung 0-2.2 s (pat 0.8 s); counter flap lifted 0.5 s (creak 1.0 s).
  ["env_butchershop_use_bell_1"] = { { t = 0.5, text = "Bigby hits the bell sitting on the counter." } },
  ["env_butchershop_use_counterdoor_1"] = { { t = 0.4, text = "Bigby lifts the counter flap." } },
  -- Sale sign: obj_butcherShopSaleSign is a logical object with no mesh, so which price card it is cannot be proven (the shop's
  -- signs, Fables104 env_signsFrontA/B, show many priced cuts). _2 is the second look, camera only (rule 6).
  ["env_butchershop_use_salesign_1"] = "Bigby looks at a sign advertising meat specials.",
  ["env_butchershop_use_salesign_2"] = "Bigby looks at the meat specials sign.",
  ["env_butchershop_use_emptyticketreel_1"] = "Bigby looks at the take-a-number ticket dispenser.",
  ["env_butchershop_use_delicase_1"] = { { t = 1.2, text = "Bigby leans over the meat display case." } },
  -- Camera-only shots (rule 6). Cold drinks: obj_bottleBanang (Fables104 obj_bottleBanang: a yellow label, a bunch of bananas,
  -- BANANG). Cut-above sign: logical object, no mesh found, so only what it is. The still: obj_machinePotionStillButcherShop
  -- (env_spiceDistillerTop/Bottom: weathered metal with a gauge).
  ["env_butchershop_use_colddrinks_1"] = "A close view of the cold drinks, including a bottle of Banang, a banana drink.",
  ["env_butchershop_use_cutabovesign_1"] = "A close view of the shop's sign: an orange pig and the words The Cut Above, Butcher Shoppe.",
  ["env_butchershop_use_still_1"] = "A close view of the still, a distilling apparatus.",
  -- The package at the counter (obj_packageCrookedManATweedleOfficeOpen; picture ReFables104 obj_tweedleOfficePackagesB: the logo
  -- is a spoked wheel ringed with spikes, a twisted shape across it). Grabbed 1.4 s, line 2.7 s.
  ["env_butchershop_use_packagepaper_1"] = { { t = 1.2, text = "Bigby examines an open package marked with a logo: a spoked wheel ringed with spikes." } },
  -- The Butcher's first appearance, in BOTH versions (this chore is the first exchange of the arrival node, before the version
  -- conditional): he walks in through the swinging doors 0-4.8 s, wiping his hands on his apron; line 4.16 s; startled 5.1 s.
  -- Look from the brief; "un homme" until his subtitle names him.
  ["env_butchershop_deli_butcher_there_1"] = { { t = 0.2, text = "Through the swinging doors comes a man with a round face and brown hair, in a white shirt and gray apron." }, { t = 5.0, text = "He flinches back." } },
  -- Butcher Shop I at the counter. _4: Bigby puffs (Butcher coughs), steps out the cigarette 6.9 s (tap 8.3 s, scrape 8.8 s).
  -- _8: the Butcher crouches 1.4 s, Bigby leans on the case 6.6 s. _26: he stands up wiping his hands 0 s. _25: arms crossed 5.3 s.
  ["env_butchershop_deli_butcher_there_4"] = { { t = 8.2, text = "Bigby drops his cigarette and grinds it out with his foot." } },
  ["env_butchershop_deli_butcher_there_8"] = { { t = 1.3, text = "The Butcher crouches behind the display case." }, { t = 6.5, text = "Bigby leans his elbows on the case." } },
  ["env_butchershop_deli_butcher_there_26"] = { { t = 0.0, text = "The Butcher stands up, wiping his hands on his apron." } },
  ["env_butchershop_deli_butcher_there_25"] = { { t = 5.2, text = "The Butcher crosses his arms." } },
  -- Butcher Shop II at the counter. _5: cigarette flicked away 0 s; cs_butcherArrives_1: stepped out 0 s. _7: punch on the
  -- counter 2.0 s (sounds 2.6 s). _9: the Butcher points far 2.9 s ("C'est juste au coin").
  ["env_butchershop_deli_butcher_there_5"] = { { t = 0.0, text = "Bigby flicks his cigarette away." } },
  ["env_butchershop_deli_butcher_there_7"] = { { t = 2.4, text = "Bigby slams his fist on the counter!" } },
  ["env_butchershop_deli_butcher_there_9"] = { { t = 2.8, text = "The Butcher holds out his arm to point the way." } },
  -- End of the counter talk (shared): button-push sound 7.58 s (later lines: "cet interrupteur"), he walks off 13.6 s (creak 13.5 s).
  ["env_butchershop_end_deli_conversation_1"] = { { t = 7.4, text = "The Butcher presses a switch." }, { t = 13.4, text = "He walks off toward the back of the shop." } },
  -- Behind the counter and into the meat area (shared). counterDoor_2: flap 0-2 s. meatArea_1: door 0 s, pushes meat 0 s and
  -- 16.9 s. meatArea_2 to _7 and _10 to _17 (choice answers) replay the same walk-and-push base chore: left out, as are _9, _11, _12.
  ["env_butchershop_use_counterdoor_2"] = { { t = 0.2, text = "Bigby lifts the counter flap and goes to the other side." } },
  ["env_butchershop_cs_meatarea_1"] = { { t = 0.0, text = "Bigby goes through the swinging doors and walks between hanging sides of meat." }, { t = 16.8, text = "He pushes a carcass aside with his hand." } },
  ["env_butchershop_cs_meatarea_8"] = { { t = 1.2, text = "Bigby goes deeper among the carcasses." } },
  ["env_butchershop_cs_meatarea_19"] = { { t = 6.4, text = "Bigby pushes the carcasses aside as he goes." } },
  -- The locked door (shared). _1: meat pushed aside to reveal the Butcher stacking a box 1.1 s. _2 to _5: he turns terrified and
  -- the box drops (crate 1.6 s, box sounds 2.5 s; _5 0.0 s and 0.8 s); _4: shoulder tap 1.0 s. _6: still stacking, back turned
  -- (_7: he yelps as he turns and sees Bigby). _7: hands up 0 s. _8: Bigby points 1.3 s. _9/_10: Bigby's hands up 0 s.
  -- _11: head slammed into the door (grab 0.4 s, bang 1.05 s), short (fight).
  ["env_butchershop_cs_lockeddoors_1"] = { { t = 0.0, text = "Bigby parts the carcasses with both hands: behind them, the Butcher is stacking boxes." } },
  ["env_butchershop_cs_lockeddoors_2"] = { { t = 1.7, text = "The Butcher spins around with a start and drops his box." } },
  ["env_butchershop_cs_lockeddoors_3"] = { { t = 1.5, text = "The Butcher spins around with a start and drops his box." } },
  ["env_butchershop_cs_lockeddoors_4"] = { { t = 1.0, text = "Bigby taps him on the shoulder. The Butcher jumps and drops his box." } },
  ["env_butchershop_cs_lockeddoors_5"] = { { t = 0.0, text = "The Butcher spins around with a start and drops his box." } },
  ["env_butchershop_cs_lockeddoors_6"] = { { t = 0.0, text = "The Butcher has his back to him." } },
  ["env_butchershop_cs_lockeddoors_7"] = { { t = 0.0, text = "The Butcher raises his hands in front of him." } },
  ["env_butchershop_cs_lockeddoors_8"] = { { t = 1.2, text = "Bigby points a finger at him." } },
  ["env_butchershop_cs_lockeddoors_9"] = { { t = 0.0, text = "Bigby raises his hands to calm him down." } },
  ["env_butchershop_cs_lockeddoors_10"] = { { t = 0.0, text = "Bigby raises his hands to calm him down." } },
  ["env_butchershop_cs_lockeddoors_11"] = { { t = 0.3, text = "Bigby slams his head into the door!" } },
  -- Work the front (shared; the held branch follows the slam). _1: held against the door (bang 0.4 s). _7: face squeezed 0 s.
  -- _9: dropped (bodyfall 0.85 s). _17 (other branch): punch, sound 1.3 s. Short parts (fight).
  ["env_butchershop_cs_workthefront_1"] = { { t = 0.0, text = "Bigby holds him pinned against the door." } },
  ["env_butchershop_cs_workthefront_7"] = { { t = 0.0, text = "Bigby squeezes his face!" } },
  ["env_butchershop_cs_workthefront_9"] = { { t = 0.3, text = "Bigby lets go. The Butcher collapses." } },
  ["env_butchershop_cs_workthefront_17"] = { { t = 1.0, text = "Bigby punches him!" } },
  -- The delivery door, a roll-up shutter (shared, close-up). deliveryDoor_1: Bigby takes hold 0 s; _2: listens 0 s. The scrubber
  -- chores animate the shutter going up (_2 with effort sounds 0 s).
  ["env_butchershop_use_deliverydoor_1"] = { { t = 0.0, text = "Bigby grabs the metal shutter." } },
  ["env_butchershop_use_deliverydoor_2"] = { { t = 0.0, text = "Bigby presses his ear to the metal shutter." } },
  ["env_butchershop_chorescrubber_doorstruggle_2"] = { { t = 0.0, text = "Bigby strains to raise the metal shutter." } },
  -- The black market (shared): shutter up 0 s, Bigby walks in 4.1 s (shelves of jars, spice-room tables, chemistry set in the
  -- scene), the Butcher rubs his hands 11.3 s and steps forward 12.4 s. enterBlackMarketArea_1: he turns away 7.2 s; _3/_4/_5:
  -- arms crossed 8.6 / 3.4 / 10.0 s. black_market_area_9: hands up, steps back 1.4 s.
  ["env_butchershop_black_market_area_1"] = { { t = 4.0, text = "Behind it, a hidden room: shelves full of jars and tables covered with chemistry equipment." }, { t = 11.2, text = "The Butcher follows him, rubbing his hands." } },
  ["env_butchershop_cs_enterblackmarketarea_1"] = { { t = 7.1, text = "The Butcher turns away." } },
  ["env_butchershop_cs_enterblackmarketarea_3"] = { { t = 8.5, text = "The Butcher crosses his arms." } },
  ["env_butchershop_cs_enterblackmarketarea_4"] = { { t = 3.3, text = "The Butcher crosses his arms." } },
  ["env_butchershop_cs_enterblackmarketarea_5"] = { { t = 9.9, text = "The Butcher crosses his arms." } },
  ["env_butchershop_black_market_area_9"] = { { t = 1.3, text = "The Butcher backs away, hands raised." } },
  -- Things in the black market. interrogateButcher_2: finds the glamour cylinders 3.4 s (box sounds 3.8 s). Jars: picture
  -- ReFables104 env_jarsLabelsAButcherShop (labels, each a name and a letter code). chemistryLab: the lab table.
  ["env_butchershop_cs_interrogatebutcher_2"] = { { t = 3.3, text = "Bigby searches a box and pulls out some cylinders." } },
  ["env_butchershop_use_mysteriousjars_1"] = { { t = 0.0, text = "On the jars, each label bears a name and a letter code: Wolf's Milk, Eye of Newt, Dragon Wort..." } },
  ["env_butchershop_use_chemistrylab_1"] = { { t = 0.2, text = "Bigby examines the chemistry equipment set up on the table." } },
  -- Chalkboards, Butcher Shop I (obj_chalkboardMoveable = ReFables104 env_chalkboardBButcherShopA: "STOCK", letters with numbers,
  -- "RESUPPLY", more letters; behind it obj_chalkboardWriting = env_chalkboardAButcherShop: names each followed by letter codes,
  -- Aunty Greenleaf, Crispin Cordwainer, Georgie, Goldilocks, Faith, Kay, Lily, Mary, Nerissa, Vivian..., and "To the Farm").
  -- _3: panel slid 0-4.7 s (slide sound 0.2 s), Bigby steps back 2.7 s, line 5.7 s.
  ["env_butchershop_use_chalkboard_1"] = { { t = 0.2, text = "On the chalkboard, under the word Stock, a column of letters followed by numbers, then Resupply and more letters." } },
  ["env_butchershop_use_chalkboard_3"] = { { t = 0.1, text = "Bigby slides the board aside." }, { t = 2.6, text = "Behind it, another board lists names followed by letters: Aunty Greenleaf, Georgie, Faith, Mary, Nerissa..." } },
  -- Chalkboards, Butcher Shop II (env_chalkboardErasedBButcherShop and env_chalkboardErasedButcherShop: both boards smeared over).
  ["env_butchershop_use_chalkboard_4"] = { { t = 0.2, text = "Bigby steps back from the chalkboard, covered in chalk smears." } },
  ["env_butchershop_use_chalkboard_6"] = { { t = 0.1, text = "Bigby slides the board aside. The one behind it is smeared too." } },
  -- End of the interrogation, Butcher Shop I. interog_counter_2: the panel slid 22.2 s (sound 23.0 s), revealing the names board.
  -- endInterrogation_5: fist on the table 8.7 s (pound and glass 8.9 s). end_butcherInterrogation_20: Bigby turns to go 6.4 s.
  ["env_butchershop_interog_counter_2"] = { { t = 22.0, text = "Bigby slides the chalkboard aside: behind it, names followed by letters, including Aunty Greenleaf, Georgie, Faith, Mary, Nerissa..." } },
  ["env_butchershop_cs_endinterrogation_5"] = { { t = 8.6, text = "Bigby slams his fist on the table." } },
  ["env_butchershop_end_butcherinterrogation_20"] = { { t = 6.4, text = "Bigby turns to leave." } },
  -- Butcher Shop II: the symbol among broken glass (obj_butcherShopGlassMess; logo as on the package above), Crane's coat under
  -- the sink (obj_jacketFloor_mesh, visible in case TF2 only; crouch 9.3 s, close-up under the sink next), picked up 0.45 s,
  -- hung on a meat hook 8.9 s, held open 14.4 s.
  ["env_butchershop_use_glassmess_3"] = { { t = 0.0, text = "Among broken glass, packages marked with a symbol: a spoked wheel ringed with spikes." } },
  ["env_butchershop_cs_noticecoat_1"] = { { t = 9.2, text = "Bigby crouches: under the sink, a coat lies on the floor." } },
  ["env_butchershop_use_cranecoat_1"] = { { t = 0.4, text = "Bigby picks up the coat." }, { t = 8.8, text = "He hangs it on a meat hook." }, { t = 14.3, text = "He pulls it open." } },
  -- The coat's pockets (Butcher Shop II): money roll out 0-2.4 s (bills 1.1 s); kept (_2, bills 2.3 s) or put back (_3, 0 s);
  -- the photo out 0-2.7 s (paper 1.1 s): the mesh of obj_photoSnow is not known and the atlas obj_photosSnowEnvelopeB holds
  -- several pictures, so what it shows is left out; the mirror shard out 0-2.5 s (glimmer, mirror sound 1.1 s).
  ["env_butchershop_use_wallet_1"] = { { t = 0.9, text = "Bigby takes a wad of bills out of the pocket." } },
  ["env_butchershop_use_wallet_2"] = { { t = 2.1, text = "Bigby keeps the bills for himself." } },
  ["env_butchershop_use_wallet_3"] = { { t = 0.2, text = "Bigby puts the bills back in the coat pocket." } },
  ["env_butchershop_use_snowphoto_1"] = { { t = 0.9, text = "Bigby takes a photo out of the coat pocket." } },
  ["env_butchershop_use_mirrorshard_1"] = { { t = 0.8, text = "Bigby takes a glittering mirror shard out of the pocket." } },
  -- What about me (shared). _6: the Butcher walks up 0.8 s. _8: he points (investigatePointRight 5.5 s, "C'est son emblème").
  -- _18 (no line): lighter 0.2-0.9 s, walks off (door pushes 4.75 and 11.8 s, which doors unclear: left out), sign flipped 9.1 s,
  -- front door and bell 12.2 s, fade 15.7 s.
  ["env_butchershop_what_about_me_6"] = { { t = 0.7, text = "The Butcher joins Bigby." } },
  ["env_butchershop_what_about_me_8"] = { { t = 5.4, text = "The Butcher points at the symbol." } },
  ["env_butchershop_what_about_me_18"] = { { t = 0.7, text = "Bigby lights a cigarette." }, { t = 9.0, text = "He flips the shop's sign around." }, { t = 12.1, text = "Then he steps out into the street." } },
  -- env_pawnShop: the pawn shop (episode 4, act II). Written 2026-11-14 from extracted\ad\worklists\104\env_pawnShop.txt,
  -- choretimes.tsv (voice blocks give the line times) and the pictures named below. Versions (Fables104 Episode.lua,
  -- chapter list): Pawn Shop I (path 2, "2 - TF1 Scene Choice" = pawnshop: Toad and Jack, Jack closes the shop, search
  -- with Jack, Jersey and the Woodsman arrive: cs_start, toadJackDilemna, toadLoan, theAxe, jackFinishConvo, use_*,
  -- woodysAxeMissing, heres_woody, tf1Ending) and Pawn Shop II (path 1, after the butcher shop: Jersey and the Woodsman
  -- already arguing behind the gate: cs_fightPreamble_3 first in PawnShop.lua's preload list, timer_moveGate, gateIntro,
  -- tf2Ending, Crane's coat). "Pawn Shop I/II - Fight" are checkpoint chapters (LogicSet "2PawnShop - Started Fight",
  -- dlog Game_Checkpoint "cs_fightPreamble"); the fight chores are shared.
  --
  -- ===== Pawn Shop I: arrival. The taxi pulls away (wheel spin 0.6 s), cigarette flicked 1.9 s, walk 3.0 s.
  ["env_pawnshop_cs_start_1"] = { { t = 1.7, text = "The taxi pulls away. Bigby tosses his cigarette and heads for the pawn shop." } },
  -- Inside (door open 0.0 s, closed 2.1 s): Toad sells a folded donkey-skin coat (obj_cloakDonkeySkinFolded_toad,
  -- grabbed later by Toad) to Jack. Jack and Toad already described in episodes 1 to 3: no look.
  ["env_pawnshop_cs_toadjackdilemna_1"] = { { t = 0.2, text = "Bigby walks in. At the counter, Toad and Jack are talking over a folded coat." } },
  ["env_pawnshop_cs_toadjackdilemna_6"] = { { t = 2.2, text = "Toad turns to Bigby." } },
  -- Toad takes the coat back (action_mrToadGrabsCoat 8.5 s), walks 14.1 s, throws it down 22.4 s (sound 22.9 s).
  ["env_pawnshop_cs_toadjackdilemna_11"] = { { t = 8.4, text = "Toad takes the coat back and walks off." }, { t = 22.3, text = "He throws the coat on the floor." } },
  -- toadLoan: Jack cups his hands to his mouth (lee_handsToMouthYell 14.1 s) for his slang line (13.8 s).
  ["env_pawnshop_cs_toadloan_1"] = { { t = 13.6, text = "Jack cups his hands around his mouth." } },
  -- Toad grabs the coat 2.2 s, walks 7.8 s, throws it down 12.8 s after Bigby's "Laisse le manteau" (10.2 s).
  ["env_pawnshop_cs_toadloan_13"] = { { t = 2.1, text = "Toad takes the coat back and walks off." }, { t = 12.6, text = "He throws it on the floor." } },
  -- Bigby's hand in his pocket (action_bigbyPullsOutCashFromPocket 0.0 s); in _16 he finds he has nothing left.
  ["env_pawnshop_cs_toadloan_15"] = { { t = 0.1, text = "Bigby digs in his pocket." } },
  ["env_pawnshop_cs_toadloan_16"] = { { t = 0.1, text = "Bigby digs in his pocket." } },
  -- Toad leaves with the coat: rude gesture (britishFlipOff 0.0 s), Jack waves (gerry_waveArms 0.0 s); Bigby's middle
  -- finger (_25); Toad walks away holding the coat (idle_mrToadHoldCoat + walk) in each answer, the door in _28.
  ["env_pawnshop_cs_toadloan_23"] = { { t = 0.1, text = "Toad makes a rude gesture. Jack waves him a big goodbye." } },
  ["env_pawnshop_cs_toadloan_25"] = { { t = 0.0, text = "Bigby gives him the finger." } },
  ["env_pawnshop_cs_toadloan_29"] = { { t = 2.0, text = "Toad turns and leaves with the coat." } },
  -- theAxe: Bigby leans on the counter with both hands (bigbyStandA_toHandsOnDeliCounter 0.2 s / 1.9 s).
  ["env_pawnshop_cs_theaxe_5"] = { { t = 0.1, text = "Bigby leans on the counter with both hands." } },
  ["env_pawnshop_cs_theaxe_29"] = { { t = 1.8, text = "Bigby leans on the counter with both hands." } },
  -- jackFinishConvo: Jack lifts the counter flap (obj_counterFlapPawnShop 6.5 s) and closes the metal gate
  -- (action_jackClosesGate 12.2 s, metal slide 14.2 s): Jersey later asks who closed the gate.
  ["env_pawnshop_cs_jackfinishconvo_1"] = { { t = 6.4, text = "Jack lifts the counter flap and comes out front." } },
  ["env_pawnshop_cs_jackfinishconvo_7"] = { { t = 12.1, text = "Jack pulls down the shop's metal gate." } },
  --
  -- ===== Pawn Shop I: the search (talk to Jack, things in the shop). Price labels: ReFables104_ar_txmesh
  -- env_pawnShopLabels (Royal Dagger: Previously Used; Enchanted Needles. Do not handle without gloves; Preconception
  -- unavailable due to crack, 50% off; Make Your Own Horseshoes! (hammer not included); Cleaving Axe. Previous owner:
  -- The Woodsman. Ensorcelled by Druids; an axe drawing: Axe blade is silver with ornate druidic design... EXTREMELY RARE!).
  -- Jack at his cash register (use_jack_1: 13 s, no line, useCashRegister 2.7 s).
  ["env_pawnshop_use_jack_1"] = { { t = 2.6, text = "Jack taps away at his cash register." } },
  -- Prince Lawrence's dagger: Fables104 env_pawnShopDaggerLawrence (silver, green stones) and its label.
  ["env_pawnshop_use_princelawrencesdagger_1"] = { { t = 0.0, text = "A dagger set with green stones, labeled: Royal Dagger, Previously Used." } },
  ["env_pawnshop_use_princelawrencesdagger_2"] = { { t = 0.0, text = "A dagger set with green stones, labeled: Royal Dagger, Previously Used." } },
  -- The headless horseman statue (Fables104 obj_headlessHorsemanPawnShop: bronze horse and rider). Jack raises his
  -- hands (nima_surrender 5.7 s) before "Je le jure" (7.6 s).
  ["env_pawnshop_use_headlesshorsemanstatue_2"] = { { t = 0.1, text = "Bigby looks at a bronze statuette: a headless rider on his horse." }, { t = 5.6, text = "Jack raises his hands." } },
  ["env_pawnshop_use_headlesshorsemanstatue_3"] = { { t = 0.0, text = "Bigby looks at a bronze statuette of a rider." } },
  -- The pincushion (obj_pinCushion; Fablespedia unlock "BriarRoseNeedles"): crouch 0.0 s; the label read in the gap
  -- between Bigby's line (1.0-2.7 s) and Jack's (3.4 s).
  ["env_pawnshop_use_pincushion_1"] = { { t = 0.0, text = "Bigby crouches before a pincushion bristling with needles." }, { t = 2.7, text = "The label says: Enchanted Needles, do not handle without gloves." } },
  -- The phoenix urn (ReFables104 obj_urnPhoenixPawnShop: red birds painted on it): Bigby taps it (tapsArmor 0.0 s),
  -- glass wobble 0.5 s, Jack reaches out 1.0 s.
  ["env_pawnshop_use_phoenixurn_1"] = { { t = 0.1, text = "Bigby taps an urn painted with red birds, which wobbles." } },
  -- The crystal ball (ReFables104 env_pawnShopCrystalBall_detail: crack lines on the whole ball) and its label, in the
  -- 5 s before "Manque de pot" (5.0 s).
  ["env_pawnshop_use_crystalball_1"] = { { t = 0.0, text = "Bigby crouches before a cracked crystal ball. Label: Preconception unavailable due to crack, 50% off." } },
  -- The anvil (obj_anvilPawnShop) and its label; the lines start at 0.0 s.
  ["env_pawnshop_use_anvil_1"] = { { t = 0.0, text = "An anvil, labeled: Make Your Own Horseshoes, hammer not included." } },
  -- Silent shots: treasure chest (crouch 0.0 s), centre and right display cases (crouch 0.0 s), the neon signs
  -- (12.9 s, Bigby looks up; ReFables104 env_pawnShopSignsNeon: LUCKY PAWN, INSTANT CASH, TOP PRICES for GOLD & SILVER).
  ["env_pawnshop_use_treasurechest_1"] = { { t = 0.1, text = "Bigby crouches before a treasure chest." } },
  ["env_pawnshop_use_centercaseinvestigation_1"] = { { t = 0.1, text = "Bigby crouches to examine the middle display case." } },
  ["env_pawnshop_use_rightcaseinvestigation_1"] = { { t = 0.1, text = "Bigby crouches to examine the right display case." } },
  ["env_pawnshop_use_neonsign_1"] = { { t = 0.2, text = "Bigby gazes at the shop's neon signs, including the Lucky Pawn one." } },
  -- A toy (obj_crusaderToy1): Bigby sniffs it (0.85 s).
  ["env_pawnshop_use_toysoldier_1"] = { { t = 0.7, text = "Bigby sniffs a toy." } },
  -- The Woodsman's axe is missing (obj_woodysAxeMissing): 8.7 s of silence before Bigby's line; the axe labels.
  ["env_pawnshop_use_woodysaxemissing_18"] = { { t = 0.2, text = "Bigby examines an empty spot. A label: Cleaving Axe, previous owner The Woodsman, ensorcelled by Druids." }, { t = 5.0, text = "A small sign with a drawing of an axe calls it extremely rare." } },
  -- Jack questioned: nervous (idle_milesJumpy) and stepping back 0.0 s; punched (_8: punch 0.6 s); hands up (_10);
  -- Bigby comes through the counter flap (_11, 0.0 s), Jack backs off (1.1 s); _9 (no line) Bigby closes in.
  ["env_pawnshop_use_woodysaxemissing_1"] = { { t = 0.0, text = "Jack backs away." } },
  ["env_pawnshop_use_woodysaxemissing_2"] = { { t = 0.0, text = "Jack backs away." } },
  ["env_pawnshop_use_woodysaxemissing_8"] = { { t = 0.3, text = "Bigby hits Jack." } },
  ["env_pawnshop_use_woodysaxemissing_9"] = { { t = 0.0, text = "Bigby closes in on Jack, who backs away." } },
  ["env_pawnshop_use_woodysaxemissing_10"] = { { t = 0.0, text = "Jack raises his hands." } },
  ["env_pawnshop_use_woodysaxemissing_11"] = { { t = 0.0, text = "Bigby lifts the counter flap and goes behind it. Jack backs away." } },
  --
  -- ===== Pawn Shop I: Jersey and the Woodsman arrive. Jersey (speaker JERSEY, named by the Woodsman's first line and
  -- speaking from 4.6 s) opens the door 8.2 s: his human look (brief) at his first appearance in this version; the
  -- Woodsman walks in 10.4 s; Jersey raises the gate 14.4 s (metal slide) after "Qui a fermé cette putain de grille ?".
  ["env_pawnshop_cs_heres_woody_01"] = { { t = 8.1, text = "Jersey walks in, followed by the Woodsman." }, { t = 14.3, text = "Jersey, a red-haired man in a gray shirt and suspenders, raises the gate." } },
  -- Bigby walks up to Jersey (toWalk 0.0 / 0.4 s, stops 2.2 / 2.5 s).
  ["env_pawnshop_cs_heres_woody_08"] = { { t = 0.0, text = "Bigby steps toward Jersey." } },
  ["env_pawnshop_cs_heres_woody_09"] = { { t = 0.0, text = "Bigby steps toward Jersey." } },
  ["env_pawnshop_cs_heres_woody_10"] = { { t = 0.0, text = "Bigby steps toward Jersey." } },
  ["env_pawnshop_cs_heres_woody_11"] = { { t = 1.0, text = "Bigby steps toward Jersey." } },
  -- Jack walks away backwards (kenny_walkBack 0.3-1.7 s) while saying he will leave them.
  ["env_pawnshop_cs_heres_woody_19"] = { { t = 0.1, text = "Jack slips away, walking backwards." } },
  --
  -- ===== Pawn Shop II: arrival (taxi pulls away 0.3 s, cigarette flicked 1.9 s, door 3.8-7.4 s). The Woodsman and Jersey behind the lowered
  -- gate; Jersey's first move 8.7 s: his human look (brief) at his first appearance in this version. Jack ducks under
  -- the gate (action_bigbyDucksUnderGate 8.8 s) and turns to run (18.8 s); the Woodsman shoves Jersey (19.0 s).
  ["env_pawnshop_cs_fightpreamble_3"] = { { t = 1.7, text = "The taxi pulls away. Bigby tosses his cigarette and walks into the pawn shop." }, { t = 8.5, text = "Behind a lowered gate, the Woodsman faces Jersey, a red-haired man in a gray shirt and suspenders." }, { t = 8.8, text = "Jack slips under the gate." }, { t = 18.7, text = "Jack runs off. The Woodsman shoves Jersey." } },
  -- Timeout: Jersey shoves the Woodsman into a display case (body 1.6 s, metal 2.1 s), Bigby ducks under the gate 3.1 s.
  ["env_pawnshop_cs_movegatetimeout_1"] = { { t = 1.4, text = "Jersey throws the Woodsman against a display case." }, { t = 3.0, text = "Bigby slips under the gate." } },
  -- Bigby raises the gate (action_bigbyRaisesGate 0.0 s, metal slide 0.8 s); the shove 1.5 s (hit 3.0 s, glass 3.8 s).
  ["env_pawnshop_use_gateintro_1"] = { { t = 0.2, text = "Bigby raises the gate." }, { t = 2.7, text = "Jersey throws the Woodsman against a display case." } },
  --
  -- ===== The fight (shared by both versions). Woodsman against Jersey: collar grab 7.6 s, Jersey's punch 9.8 s (10.3 s).
  ["env_pawnshop_cs_fight_preamble_1"] = { { t = 7.4, text = "The Woodsman grabs Jersey by the collar." }, { t = 9.9, text = "Jersey hits him." } },
  -- Woodsman's punch (Jersey hit 0.9 s, sound 1.3 s), Jersey's riposte 3.0 s (Woodsman back up from the floor 4.2 s),
  -- they meet in a struggle 6.7 s.
  ["env_pawnshop_cs_fight_preamble_2"] = { { t = 1.0, text = "The Woodsman hits Jersey." }, { t = 2.9, text = "Jersey strikes back and knocks the Woodsman down." }, { t = 6.6, text = "They grapple." } },
  -- Bigby separates them (action_bigbyEndsWoodsmanJerseyStruggle 1.0 s); _4 and _3 continue the same motion.
  ["env_pawnshop_cs_fight_preamble_21"] = { { t = 0.9, text = "Bigby pulls them apart." } },
  -- Bigby punches Jersey (Jersey: action_bigbyPunchesJerseyDevilGlamour, punch 1.3 s); Jersey laughs 2.1 s.
  ["env_pawnshop_cs_fight_preamble_8"] = { { t = 1.0, text = "Bigby hits Jersey." } },
  -- Jersey punches Bigby in the stomach (3.8 s, punch 4.5 s), Bigby doubled over 6.4 s.
  ["env_pawnshop_cs_fight_preamble_12"] = { { t = 4.2, text = "Jersey hits Bigby in the stomach. Bigby doubles over." } },
  -- Jersey hits Bigby on the back of the head (0.9 s, hits 1.7-2.0 s), Bigby ducks 2.0 s.
  ["env_pawnshop_cs_fight_preamble_19"] = { { t = 1.6, text = "Jersey hits Bigby on the back of the head." } },
  -- The Woodsman charges (0.0 s) and smashes Jersey into a glass case (0.9 s, glass 2.3 s).
  ["env_pawnshop_cs_fight_preamble_20"] = { { t = 0.1, text = "The Woodsman charges at Jersey." }, { t = 2.0, text = "He throws him into a display case!" } },
  -- Jersey knocks the Woodsman down (punch 1.0 s, body fall 2.3 s, on the floor 5.1 s).
  ["env_pawnshop_cs_jerseywinsstruggle_1"] = { { t = 0.9, text = "Jersey hits the Woodsman, who collapses." } },
  -- Bigby charges at the Woodsman (0.3 s, grab 1.0 s); pulls him off (timer_pullWoodyOff_2); or is shoved away.
  ["env_pawnshop_cs_fightstartwoody_1"] = { { t = 0.2, text = "Bigby charges at the Woodsman." } },
  ["env_pawnshop_timer_pullwoodyoff_2"] = { { t = 0.0, text = "Bigby pulls the Woodsman away!" } },
  ["env_pawnshop_fail_pullwoodyoff_1"] = { { t = 0.0, text = "The Woodsman shoves Bigby back." } },
  -- Arm lock on Jersey (action_bigbyGrabsJerseyDevilGlamourIntoArmLock 0.0 s). Glass cases: head smashed into the case
  -- (glass hit 1.8 s; the scene preloads sk54_jerseyDevilGlamour_headCracked / headGlassShards); second smash breaks it
  -- (0.6 s), the Woodsman pulls Bigby off (3.1 s / 2.8 s). Timeout: the Woodsman pulls Bigby off (0.0 s) and throws
  -- Jersey into the right case (1.1 s, glass 2.4 s).
  ["env_pawnshop_use_jerseyhead_1"] = { { t = 0.0, text = "Bigby puts Jersey in an arm lock." } },
  ["env_pawnshop_use_leftglasscase_1"] = { { t = 1.6, text = "Bigby smashes his head against the display case." } },
  ["env_pawnshop_use_leftglasscase_1a"] = { { t = 1.6, text = "Bigby smashes his head against the display case." } },
  ["env_pawnshop_use_leftglasscase_2"] = { { t = 0.4, text = "The display case shatters." }, { t = 3.0, text = "The Woodsman pulls Bigby away." } },
  ["env_pawnshop_use_leftglasscase_2a"] = { { t = 0.4, text = "The display case shatters." }, { t = 2.7, text = "The Woodsman pulls Bigby away." } },
  ["env_pawnshop_fail_glasscaseselect_1"] = { { t = 0.1, text = "The Woodsman pulls Bigby away." }, { t = 2.2, text = "He throws Jersey into the display case." } },
  -- Jersey rises in his true form (transform sound from -1.7 s, fx_glamorGren_lightFlash and dust poof 0.0 s, agent
  -- JerseyDevil: action_jerseyDevilRisesALT 0.2 s, roar 4.8 s): his true-form look (brief), here only. The Woodsman charges (9.2 s) and is knocked down (9.7-10.9 s),
  -- then mauled on the ground (11.6 s).
  ["env_pawnshop_cs_woodyfacesbigby_1"] = { { t = 0.0, text = "A flash: Jersey rises, transformed. A gray creature with an animal-skull head and long clawed fingers." }, { t = 9.1, text = "The Woodsman charges; the Jersey Devil knocks him down and mauls him." } },
  -- Bigby kicks the Devil off the Woodsman (kick 1.2 s, crash 1.6 s); or the Devil throws the Woodsman into a case
  -- (1.0 s, crash 3.3 s) and jumps onto the counter (3.1 s).
  ["env_pawnshop_use_jerseydevil_2"] = { { t = 1.0, text = "Bigby kicks the Devil away!" } },
  ["env_pawnshop_fail_devilslasheswoody_1"] = { { t = 0.9, text = "The Devil throws the Woodsman into a display case." }, { t = 3.0, text = "He leaps onto the counter." } },
  -- cs_bigbyWolfsOut: Bigby gets up growling (wolf growl, bigbyLayOnGround_toFightB 0.0 s); his wolf-out textures
  -- (sk54_bigbyWolfOut_head, _hair, _shirt) are set in use_jerseyGut_1 and reset to sk54_bigby_head in tf1Ending_1.
  ["env_pawnshop_cs_bigbywolfsout_4"] = { { t = 0.0, text = "Bigby gets up, growling." } },
  ["env_pawnshop_cs_bigbywolfsout_6"] = { { t = 0.1, text = "The Devil bursts out from behind the counter." }, { t = 3.6, text = "He leaps onto the counter." } },
  -- The leap off the counter (0.0 s): Bigby catches him mid-leap (action_bigbyStabsJerseyDevilNeckDuringLeap 2.0 s), or
  -- is tackled to the ground (fail).
  ["env_pawnshop_timer_devilleap_2"] = { { t = 0.0, text = "The Devil leaps at Bigby!" }, { t = 1.9, text = "Bigby hits him in midair!" } },
  ["env_pawnshop_fail_devilleap_1"] = { { t = 0.0, text = "The Devil tackles Bigby to the ground." } },
  -- Claw swipes and punches (jerseySlash timers), fails (slice sound 0.0 s).
  ["env_pawnshop_timer_jerseyslash_1"] = { { t = 0.0, text = "Claw swipe!" } },
  ["env_pawnshop_timer_jerseyslash_2"] = { { t = 0.0, text = "Another claw swipe!" } },
  ["env_pawnshop_timer_jerseyslash_3"] = { { t = 0.3, text = "Bigby hits him in the head!" } },
  ["env_pawnshop_timer_jerseyslash_5"] = { { t = 0.3, text = "Bigby hits again!" } },
  ["env_pawnshop_fail_jerseyslash_1"] = { { t = 0.0, text = "The claws hit Bigby." } },
  ["env_pawnshop_fail_secondslash_1"] = { { t = 0.0, text = "The claws slash Bigby." } },
  -- The horn: Bigby dodges and grabs it (1.9 / 2.8 s), pulls (struggle), tears it off (bone breaks 0.0-0.4 s, blood
  -- 0.5 s), holds it as a weapon (0.8 s), stabs the Devil's stomach (stab 0.6 s); thrown across the room.
  ["env_pawnshop_timer_jerseyslash_7"] = { { t = 1.8, text = "Bigby grabs a horn!" } },
  ["env_pawnshop_timer_tearhornoff_1"] = { { t = 0.0, text = "Bigby pulls on the horn!" } },
  ["env_pawnshop_timer_tearhornoff_2"] = { { t = 0.2, text = "He tears the horn off!" } },
  ["env_pawnshop_timer_gorejerseydevil_1"] = { { t = 0.7, text = "Bigby brandishes the torn-off horn." } },
  ["env_pawnshop_use_jerseygut_1"] = { { t = 0.4, text = "Bigby plunges the horn into his stomach!" } },
  ["env_pawnshop_use_jerseygut_2"] = { { t = 0.0, text = "The Devil throws Bigby across the room!" } },
  ["env_pawnshop_use_jerseygut_3"] = { { t = 0.0, text = "The Devil throws Bigby across the room!" } },
  -- Deaths: gored by the horn, throat bitten out.
  ["env_pawnshop_goredeath"] = { { t = 0.0, text = "The Devil gores Bigby with his horn." } },
  ["env_pawnshop_fail_bigbyatcounter_1"] = { { t = 0.0, text = "The Devil gores Bigby with his horn." } },
  ["env_pawnshop_fail_jerseychomp_1"] = { { t = 0.0, text = "The Devil rips out his throat." } },
  -- At the counter: headbutt and stagger (0.0 s, glass 0.2 s), the Devil leaps on him (2.4 s, landing 3.3 s), claws
  -- his hurt arm (4.1 s); open jaws (bigbyAtCounter_2), bite attempts (jerseyBite timers).
  ["env_pawnshop_cs_bigbyatcounter_1"] = { { t = 0.0, text = "A headbutt sends Bigby staggering." }, { t = 2.3, text = "The Devil leaps on him." }, { t = 4.0, text = "He sinks his claws into his arm." } },
  ["env_pawnshop_cs_bigbyatcounter_2"] = { { t = 0.0, text = "The Devil opens his jaws wide." } },
  ["env_pawnshop_timer_jerseybite_1"] = { { t = 0.0, text = "The Devil tries to bite!" } },
  ["env_pawnshop_timer_jerseybite_5"] = { { t = 0.0, text = "Bigby dodges the bite!" } },
  -- The security gate: Bigby grabs it (0.0 s), slams it on the Devil (smash 0.2 s, bone crunch 0.6 s), the Devil
  -- stops it (_11); the Devil gets up (_4), springs up and claws Bigby's face (_4a 0.7 s); Bigby thrown into a wall (_4b).
  ["env_pawnshop_cs_woodyrises_9"] = { { t = 0.0, text = "Bigby grabs the metal gate." } },
  ["env_pawnshop_cs_woodyrises_10"] = { { t = 0.1, text = "Bigby slams the gate down on the Devil!" } },
  ["env_pawnshop_cs_woodyrises_11"] = { { t = 0.1, text = "Bigby slams the gate again!" }, { t = 2.3, text = "The Devil blocks the gate!" } },
  ["env_pawnshop_cs_woodyrises_4"] = { { t = 0.0, text = "The Devil gets up." } },
  ["env_pawnshop_cs_woodyrises_4a"] = { { t = 0.5, text = "The Devil springs up and claws Bigby's face!" } },
  ["env_pawnshop_cs_woodyrises_4b"] = { { t = 0.0, text = "Bigby is thrown against the wall." } },
  -- The Woodsman finds his axe ("La voilà !"): pulls himself up on the counter (_2) or rolls onto his back (_2a).
  ["env_pawnshop_cs_woodyrises_2"] = { { t = 0.0, text = "The Woodsman pulls himself up, clinging to the counter." } },
  ["env_pawnshop_cs_woodyrises_2a"] = { { t = 0.0, text = "The Woodsman, on the floor, rolls onto his back." } },
  -- The axe in the Devil's head (swing 3.1 s, slice 3.2 s, roar 3.3 s); he staggers back trying to pull it out.
  ["env_pawnshop_cs_woodybringsaxedown_1"] = { { t = 3.0, text = "The Woodsman sinks his axe into the Devil's skull." } },
  ["env_pawnshop_cs_woodybringsaxedown_2"] = { { t = 0.0, text = "The Devil staggers back and tries to pull out the axe." } },
  -- Heavy objects: anvil (use_statueThrow_1 picks up the anvil) or statue (_1a), thrown at his head (1.0-1.3 s).
  ["env_pawnshop_use_statuethrow_1"] = { { t = 0.0, text = "Bigby lifts the anvil!" } },
  ["env_pawnshop_use_statuethrow_1a"] = { { t = 0.0, text = "Bigby lifts the statuette!" } },
  ["env_pawnshop_use_jerseydevilthrow_1anvil"] = { { t = 0.9, text = "Bigby throws the anvil at his head!" } },
  ["env_pawnshop_use_jerseydevilthrow_1"] = { { t = 0.8, text = "Bigby throws the statuette at his head!" } },
  --
  -- ===== Endings. The Woodsman pulls his axe out of the Devil's head (5.1 s) and holds it to his neck (11.5 s).
  ["env_pawnshop_cs_tf1ending_1"] = { { t = 5.0, text = "The Woodsman pulls his axe out of the Devil's skull." }, { t = 11.4, text = "He puts the blade to his throat." } },
  ["env_pawnshop_cs_tf1ending_2"] = { { t = 0.0, text = "Bigby crouches by the Devil." } },
  -- Bigby stands and kicks him in the face (1.2 s, bone breaks 1.9 s), crouches again 5.0 s.
  ["env_pawnshop_cs_tf1ending_11"] = { { t = 1.0, text = "Bigby stands and kicks him in the face." } },
  ["env_pawnshop_cs_tf1ending_18"] = { { t = 5.2, text = "Bigby stands and walks away." } },
  -- The Devil crawls (0.0 s) and collapses (3.3 s) before the Woodsman's "Il ne va nulle part" (8.5 s).
  ["env_pawnshop_cs_tf1ending_19"] = { { t = 0.1, text = "The Devil tries to crawl away." }, { t = 3.2, text = "He collapses." } },
  -- Pawn Shop II ending: Bigby crouches (0.0 s); jumps over the counter to Crane's things (0.2 s).
  ["env_pawnshop_cs_tf2ending_9"] = { { t = 0.0, text = "Bigby crouches by the Devil." } },
  ["env_pawnshop_cs_tf2ending_11"] = { { t = 0.0, text = "Bigby jumps over the counter." } },
  -- Crane's coat (obj_jacketHanging; the mod says "Gros plan" for cam_closeUp_craneCoat). The envelope (agent
  -- obj_snowphoto, idle_bigbyHoldsLargeEnvelope 1.3 s): HYPOTHESIS that its picture is Fables104
  -- obj_photosSnowEnvelopeB (photos of a dark-haired woman with Snow's face, as in room 207), so no detail beyond that.
  ["env_pawnshop_use_snowphoto_2"] = { { t = 1.2, text = "Bigby takes a large envelope of photos out of the pocket." } },
  -- The money (obj_wallet = obj_moneyRollSmall, 1.6 s); kept (_3) or put back (_4).
  ["env_pawnshop_use_wallet_1"] = { { t = 1.4, text = "Bigby takes a roll of bills out of the pocket." } },
  ["env_pawnshop_use_wallet_3"] = { { t = 0.4, text = "Bigby keeps the bills." } },
  ["env_pawnshop_use_wallet_4"] = { { t = 0.0, text = "Bigby puts the bills back in the coat pocket." } },
  -- The mirror shard (falling glass 0.8 s, fx_glimmerMagicMirrorShard, magic mirror sound 1.3 s); back over the
  -- counter (action_leeJumpCounter 6.2 s).
  ["env_pawnshop_use_mirrorshard_2"] = { { t = 0.7, text = "Bigby pulls a glittering mirror shard out of the pocket." }, { t = 6.1, text = "He climbs back over the counter." } },
  -- Jersey's last words: he sits up (1.3 s); Bigby kicks him in the face (1.6 s, kick 2.2 s); Bigby leaves (_4: door 2.7 s).
  ["env_pawnshop_cs_jerseyconclusion_1"] = { { t = 1.2, text = "The Devil sits up on the floor." } },
  ["env_pawnshop_cs_jerseyconclusion_2"] = { { t = 1.9, text = "Bigby kicks him in the face." } },
  ["env_pawnshop_cs_jerseyconclusion_4"] = { { t = 1.6, text = "Bigby leaves the shop." } },
  --
  -- ===== Outside with the Woodsman. Cigarettes: pack 1.9 s (_1); one given 0.7 s (_2); lit with the lighter (_6, 1.0 s);
  -- stubbed out under his foot (_19, stepOutCigarette 3.3 s). The Woodsman walks off with his axe; Bigby and the taxi.
  ["env_pawnshop_cs_bigbyexit_1"] = { { t = 0.9, text = "Outside, the Woodsman joins Bigby, axe in hand. Bigby lights a cigarette." } },
  ["env_pawnshop_cs_bigbyexit_2"] = { { t = 0.6, text = "Bigby offers the Woodsman a cigarette." } },
  ["env_pawnshop_cs_bigbyexit_7"] = { { t = 7.4, text = "The Woodsman walks away, axe in hand." } },
  ["env_pawnshop_cs_bigbyexit_32"] = { { t = 6.4, text = "The Woodsman walks away, axe in hand." } },
  ["env_pawnshop_cs_bigbyexit_19"] = { { t = 3.2, text = "Bigby stubs out his cigarette with his foot." } },
  ["env_pawnshop_cs_bigbyexit_20"] = { { t = 9.7, text = "The Woodsman walks away, axe in hand." } },
  ["env_pawnshop_cs_bigbyexit_21"] = { { t = 9.7, text = "The Woodsman walks away, axe in hand." } },
  ["env_pawnshop_cs_bigbyexit_22"] = { { t = 9.7, text = "The Woodsman walks away, axe in hand." } },
  ["env_pawnshop_cs_bigbyexit_30"] = { { t = 2.3, text = "The Woodsman walks away." }, { t = 5.1, text = "Bigby opens the door of a taxi and leans on it." } },
  ["env_pawnshop_cs_bigbyexit_31"] = { { t = 2.3, text = "The Woodsman walks away." }, { t = 5.1, text = "Bigby opens the door of a taxi and leans on it." } },
  -- Bigby sits in the back (1.5 s, door 4.6 s, pulls away 7.3 s, fade-out 9.6 s).
  ["env_pawnshop_cs_bigbyexit_23"] = { { t = 1.4, text = "Bigby gets in the back of the taxi, which pulls away." } },
  -- env_businessOffice104_recreated (episode 4, act III): the business office. Times from the Fables104 rows
  -- of choretimes.tsv only (lines 463563-476014). The enter_1 to _14 names also exist in episodes 3 and 5
  -- (keys "104:"); the work list printed the episode 3 rows for them (Crane's office, Porcœur, Gobe-Mouche at
  -- the elevator...), left out. Voice timings: the unnamed 0x... rows of the speaking agents.
  -- Arrival: fade-in 0-2.27 s, Bigby walks in 1.78 s, door 2.4 s (pushed, handUpRight 2.1 s). Snow sits
  -- (snowSitInCab, beautySitA in _2, Crane's chair), Bluebeard, MrToad and Bufkin are animated in the room.
  ["104:env_businessoffice_cs_enter_1"] = { { t = 2.2, text = "At the Business Office: Snow, seated, Bluebeard, Toad and Bufkin." } },
  -- Bluebeard: arms out 3.9 s, hands on the desk 5.6-7.5 s (knock wood sounds 6.2-6.4 s). Toad ends a walk
  -- 11.9 s (mrToadWalk_toHandInPockets), in the gap between Snow's line (ends 11.2 s) and his own (12.3 s).
  ["104:env_businessoffice_cs_enter_2"] = { { t = 6.0, text = "Bluebeard slaps his hands down on the desk." }, { t = 11.7, text = "Toad steps forward." } },
  -- Snow gets up 1.3 s, turns and walks to Bigby 2.2-5.7 s. Bigby pulls the shard out of his pocket 9.7 s
  -- (borrowed action_bigbyPullsOutCashFromPocket; obj_magicMirrorSmashable104PieceMissing_bigby,
  -- fx_glimmerMagicMirrorShard, mirror sound 10.6 s), "Regarde ce que j'ai trouvé" 10.4 s. The Fables104
  -- chore is 17.2 s long (the episode 3 one 7.0 s).
  ["104:env_businessoffice_cs_enter_3"] = { { t = 1.2, text = "Snow gets up and goes to Bigby." }, { t = 9.6, text = "Bigby takes a piece of mirror out of his pocket." } },
  -- Bufkin flies in (flyFast 0-3.6 s), takes the shard 3.6-6.4 s (obj_magicMirrorSmashable104PieceMissing_bigby
  -- and _bufkin), flies off 6.3 s; Snow had told him to put it in the Mirror.
  ["104:env_businessoffice_cs_enter_6"] = { { t = 3.4, text = "Bufkin flies up, takes the piece of mirror from Bigby's hands and carries it to the Mirror." } },
  -- Silent answer: Bigby spreads his arms 0.12 s (bigbyStandA_armsOut, not additive), Snow: Parfait.
  ["104:env_businessoffice_cs_enter_13"] = { { t = 0.1, text = "Bigby spreads his arms." } },
  -- Bufkin calls Bigby: lands 0-1.4 s (wings), takes off again 3.2 s. Bigby heads off 0.0 s (_27); Bluebeard
  -- stops him by voice. _31 is the silent answer: Bigby walks on (bigby_walk through the chore).
  ["env_businessoffice_cs_enter_26"] = { { t = 0.0, text = "Bufkin flies in and lands." }, { t = 3.1, text = "He flies off again." } },
  ["env_businessoffice_cs_enter_27"] = { { t = 0.0, text = "Bigby sets off." } },
  ["env_businessoffice_cs_enter_31"] = "Bigby walks on without answering.",
  -- Talk to Bluebeard: Bigby stops 0-2.3 s and turns 0.9 s; turns to walk away 34.3 s (_46) / 31.1 s (_45).
  ["env_businessoffice_cs_talktobluebeard_46"] = { { t = 0.0, text = "Bigby stops and turns to Bluebeard." }, { t = 34.2, text = "Bigby turns on his heel." } },
  ["env_businessoffice_cs_talktobluebeard_45"] = { { t = 0.0, text = "Bigby stops and turns to Bluebeard." }, { t = 31.0, text = "Bigby turns on his heel." } },
  -- Help the monkey: Bigby walks up to Bufkin at the Mirror (walk-to-stand 0.0 s); _17: Bigby turns to walk
  -- away 11.4 s, after his last line (ends 10.5 s).
  ["env_businessoffice_cs_helpthemonkey_10"] = { { t = 0.0, text = "Bigby joins Bufkin in front of the Mirror." } },
  ["env_businessoffice_cs_helpthemonkey_17"] = { { t = 11.3, text = "Bigby walks away from the Mirror." } },
  -- Help Snow: after "Je ne peux pas m'occuper de ces deux-là" (14.9 s), Snow turns 15.4 s and walks 16.6 s,
  -- Bigby follows 17.1 s; Toad and Bluebeard argue behind (adv_businessOffice_bluebeardArguingWithToad).
  ["env_businessoffice_cs_helpsnow_26"] = { { t = 15.3, text = "Snow leads Bigby a little further off." } },
  -- Ready to talk (no line): Bigby turns 0.4 s and goes to lean on the wall (toLeanAgainstWall 2.8 s); Snow
  -- turns 1.7 s, walks and sits 3.3 s (chair sounds 4.0 and 5.1 s).
  ["env_businessoffice_cs_readytotalk_1"] = { { t = 0.4, text = "Snow goes back to sit at the desk, and Bigby leans against the wall." } },
  -- Toad: turns 1.1 s and walks to Bigby 3.0 s (_50); points back over his shoulder with his thumb at Snow,
  -- who sits behind (luke_thumbPointBackRight, spine twist, 0.2 s; "elle ne veut rien entendre") in _56/_57.
  ["env_businessoffice_cs_talktotoad_50"] = { { t = 1.1, text = "Toad turns around and comes over." } },
  ["env_businessoffice_cs_talktotoad_56"] = { { t = 0.1, text = "Toad jerks his thumb over his shoulder at Snow." } },
  ["env_businessoffice_cs_talktotoad_57"] = { { t = 0.1, text = "Toad jerks his thumb over his shoulder at Snow." } },
  -- Bigby leaves the wall and steps toward Toad 1.2 s (coupleStepsForward), Toad steps back 3.0 s
  -- (deeStandA_coupleStepsBack, borrowed).
  ["env_businessoffice_cs_talktotoad_58"] = { { t = 1.1, text = "Bigby steps toward Toad, who backs away." } },
  -- Toad takes off his hat 3.0 s (action_mrToadTakesOffHat), after Bigby's line (ends 2.7 s).
  ["env_businessoffice_cs_talktotoad_77"] = { { t = 2.9, text = "Toad takes off his hat." } },
  -- Bigby crouches 0.7 s (bigby_toCrouch) in _86 and stands up 6.7 s (bigbyCrouch_toBigby) in _90.
  ["env_businessoffice_cs_talktotoad_86"] = { { t = 0.6, text = "Bigby crouches in front of Toad." } },
  ["env_businessoffice_cs_talktotoad_90"] = { { t = 6.7, text = "Bigby stands up." } },
  ["env_businessoffice_cs_talktotoad_97"] = { { t = 0.1, text = "Bigby shrugs." } },
  -- Crane's money: Bigby takes it from his pocket 0.5 s (lee_pocketItem, paper bills sound 3.9 s,
  -- obj_moneyRollSmall_Bigby), Toad takes it 5.0 s (bothHandsOut, obj_moneyRollSmall_mrToad).
  ["env_businessoffice_cs_talktotoad_99"] = { { t = 0.5, text = "Bigby takes a roll of bills out of his pocket." }, { t = 5.0, text = "Toad takes it." } },
  -- Toad leaves: turns to walk 0.0 s (sentToadToFarm_5); hopefulToad_5: turn 180 with a clumsy jump
  -- (oscarAction_bigJumpClumsy, borrowed, 0-4.0 s, two bare footsteps 2.0-2.1 s), walks 4.0 s.
  ["env_businessoffice_cs_senttoadtofarm_5"] = "Toad turns on his heel and leaves.",
  ["env_businessoffice_cs_hopefultoad_5"] = "Toad gives a hop, then leaves.",
  -- Decompress: Bluebeard turns to walk 4.7 s and leaves (door close 9.9 s); _24: Snow gets up 0.0 s and walks
  -- to Bigby 1.5-5.7 s; _35: Snow rubs her head 0.0 s (snowStandA_rubsHead, head scratch sound 0.5 s).
  ["env_businessoffice_cs_decompress_43"] = { { t = 4.6, text = "Bluebeard turns on his heel and leaves." } },
  ["env_businessoffice_cs_decompress_24"] = "Snow gets up and joins Bigby.",
  ["env_businessoffice_cs_decompress_35"] = "Snow rubs her head.",
  -- Bufkin: the Mirror is fixed; he takes off 2.5 s, Snow and Bigby turn to walk 3.7 s.
  ["env_businessoffice_cs_decompress_41"] = { { t = 2.5, text = "Bufkin flies off again; Bigby and Snow follow him to the Mirror." } },
  -- The Magic Mirror. _4: the face comes on 0.0 s (fx_magicmirrorheadon, Mirror speaks 0.0 s).
  ["env_businessoffice_cs_mirrormirror_4"] = { { t = 0.0, text = "The Mirror's face appears." } },
  -- Vision asked by Snow (Crane): objects obj_flatBuildingsAFabletownOpenArmsExterior (street flats) and
  -- obj_carTaxi, Crane cowering and fiddling with his ring 0.0 s (craneStandCowers_fiddlesWithRing), Mary
  -- speaks 2.0 s; Mary steps and leans forward 9.0 s (laura_stepLeanForward), Crane steps back 12.9 s.
  ["env_businessoffice_cs_mirrormirror_5"] = { { t = 0.6, text = "The mirror shows Crane, cowering, facing Mary in a street near a taxi." }, { t = 8.9, text = "Mary steps toward Crane, who backs away." } },
  -- Mary: "quelqu'un regarde" (0-3.0 s), then a forward strike 9.2 s (borrowed action_bigbyClawPunchIntoGrenBack),
  -- glass stress crack 10.8 s, portal noise; the vision ends 14.3 s (Magic_exit), the Mirror speaks 14.4 s.
  ["env_businessoffice_cs_mirrormirror_6"] = { { t = 9.1, text = "Mary suddenly thrusts her hand toward the mirror, and the glass cracks." }, { t = 14.1, text = "The vision fades." } },
  -- The door: the Mirror's face leaves 0.5 s (magicMirror_headExit), a door (obj_doorCraneAptBedroom) with the
  -- symbol on 0.45 s (fx_symbolDoorCrookedManB); the symbol lights up 6.96 s (fx_symbolDoorCrookedMan_onNormalLight).
  -- Symbol: Fables104_ar_txmesh fx_symbolDoorCrookedManA/B (spiked ring, horned shape, two crossed bars).
  -- The door moving (whoosh and sizzle 7.3 and 12.2 s) is said by Snow's line, not described.
  ["env_businessoffice_cs_bigreveal_1"] = { { t = 0.4, text = "The Mirror's face fades. The mirror shows a door, marked with a symbol." }, { t = 6.8, text = "The symbol lights up: a spoked wheel ringed with spikes, with a horned shape in the center." } },
  -- _4: the door now among trees (obj_treeFabletownWoodlandsFlat, obj_doorCraneAptBedroom01); Bigby turns to
  -- walk 5.5 s, Snow walks after him 8.9 s ("Bigby, attends" 8.05 s), he turns back 9.4 s (billy_turnLeft180).
  ["env_businessoffice_cs_bigreveal_4"] = { { t = 0.0, text = "In the mirror, the door now stands among trees." }, { t = 5.5, text = "Bigby turns on his heel." }, { t = 9.0, text = "Snow catches up with him, and he turns back." } },
  -- _18: Bigby turns to walk 0.9 s and walks 5.5 s; fade-out 6.15 s.
  ["env_businessoffice_cs_bigreveal_18"] = { { t = 0.8, text = "Bigby turns on his heel and leaves." } },
  -- env_crookedManLair: the Crooked Man's lair (episode 4, act III, Crooked Portal). Written 2026-11-14 from
  -- extracted\ad\worklists\104\env_crookedManLair.txt and the Fables104 rows of choretimes.tsv (lines 488210-
  -- 493700). Scene objects (scenes104\adv_crookedManLair.scene): obj_doorMaintenanceCentralParkBridge104 (the
  -- portal door under a Central Park bridge), obj_portalDoor, fx_symbolDoorCrookedMan (the symbol the business
  -- office lines call "le symbole du Tordu"), obj_doorCrookedManLairLeft/Right (the lair's double door), a lounge
  -- (env_loungeA, bar, sofa, leather chairs). Place script CrookedManLair.lua: DoorWalkStart loops
  -- timer_enterPortal_1, the forward key runs dialog node cs_walkUp.
  -- Central Park (episode 4 rows only, 17.50 s; the 12.01 s rows are episode 5): fade-in 0-2.02, park intro
  -- shot (obj_introShotCentralPark*, ReBase Obj_introShotCentralPark_a: dark trees, a path, a street lamp),
  -- Bigby runs 5.50, stops 9.74, turns 10.95 and walks 14.13.
  ["104:env_crookedmanlair_cs_enter_1"] = { { t = 1.0, text = "Central Park, at night." }, { t = 5.4, text = "Bigby comes running." }, { t = 9.6, text = "He stops, then heads for a door under a bridge." } },
  -- The portal door: hands on hips 0.0 (line "C'est la porte"); opened (action_bigbyOpensCrookedDoor 0.0, door
  -- sound 0.83, portal sound, lens flare and camera shake 1.8, steps back 0.45 and 3.86, punchFist 8.25) or
  -- kicked (kick 0.0, kick sound 1.08, lens flare 1.01, punchFist 5.11). Portal light: fx_portalCrookedMan*.
  ["env_crookedmanlair_use_portaldoor_1"] = "Bigby plants himself before the door, marked with the Crooked Man's symbol.",
  ["env_crookedmanlair_use_portaldoor_2"] = { { t = 0.6, text = "Bigby opens the door." }, { t = 1.7, text = "A bright light bursts out, and Bigby steps back." }, { t = 8.1, text = "He punches his fist into his palm." } },
  ["env_crookedmanlair_use_portaldoor_3"] = { { t = 0.9, text = "Bigby kicks the door open: a bright light bursts out." }, { t = 5.0, text = "He punches his fist into his palm." } },
  -- Through the portal (cs_walkUp): walk 1.0, charge run 2.22, portal_thru 3.02, stops 3.5; turns left 6.25 and
  -- right 8.79. timer_enterPortal_1 is played by the place script, not by the dialog: not written.
  ["env_crookedmanlair_closeup_portaldoor_exit_1"] = { { t = 2.1, text = "Bigby rushes into the light and through the passage." }, { t = 6.1, text = "On the other side, he looks around." } },
  -- The courtyard: Bigby presses himself against a wall 1.93 (fight idle), steps out 5.96; Tim walks 0-12 with his
  -- crutch (obj_crutchTinyTim_tim), named only by Bigby's line in _2. _2: Tim holds out his hand 4.31 (a choice
  -- follows: shake _5, slap _6, ignore _7, so short). _7: arms crossed 0.0, Tim lowers his hand 1.0.
  ["env_crookedmanlair_cs_entercourtyard_1"] = { { t = 1.8, text = "Bigby presses himself against a wall, on his guard." }, { t = 5.8, text = "Someone approaches, leaning on a crutch. Bigby steps away from the wall." } },
  ["env_crookedmanlair_cs_entercourtyard_2"] = { { t = 4.2, text = "Tim holds out his hand." } },
  ["env_crookedmanlair_cs_entercourtyard_5"] = "Bigby shakes his hand.",
  ["env_crookedmanlair_cs_entercourtyard_6"] = "Bigby slaps his hand away.",
  ["env_crookedmanlair_cs_entercourtyard_7"] = "Bigby crosses his arms; Tim finally lowers his hand.",
  -- Questions: Bigby turns and walks a few steps (2.04/1.16), Tim walks up and stops (6.40, 6.92, 6.07).
  ["env_crookedmanlair_cs_entercourtyard_15"] = { { t = 2.0, text = "Bigby takes a few steps; Tim follows him." } },
  ["env_crookedmanlair_cs_entercourtyard_16"] = { { t = 2.0, text = "Bigby takes a few steps; Tim follows him." } },
  ["env_crookedmanlair_cs_entercourtyard_17"] = { { t = 1.1, text = "Bigby takes a few steps; Tim follows him." } },
  -- Setting off: Tim turns 180 (2.84 / 3.33) and walks; in _13a Bigby walks first (1.38), Tim turns 3.33.
  ["env_crookedmanlair_cs_entercourtyard_11a"] = { { t = 2.7, text = "Tim turns around and leads the way." } },
  ["env_crookedmanlair_cs_entercourtyard_14"] = { { t = 0.3, text = "Bigby waves him ahead." }, { t = 2.7, text = "Tim turns around and leads the way." } },
  ["env_crookedmanlair_cs_entercourtyard_12a"] = { { t = 3.2, text = "Tim turns around and leads the way." } },
  ["env_crookedmanlair_cs_entercourtyard_13a"] = { { t = 1.3, text = "Bigby starts walking; Tim turns around to follow him." } },
  -- Walk and talk: Tim walks 5.52, Bigby adjusts his tie 6.34 and walks 10.92; Tim taps his leg brace 4.60
  -- (tinyTimWalk_tapsLegBrace, metal_tinker 5.61); Tim stops while Bigby walks on (_15 4.36, _18 4.82);
  -- Bigby stops and turns 0.0, arms crossed 2.08 (_16); Tim raises a hand to halt him 0.0, Bigby walks on (_21);
  -- Bigby walks off rubbing his arm (soreArmB 0.36).
  ["env_crookedmanlair_cs_walkandtalk_3a"] = { { t = 5.4, text = "Tim starts walking; Bigby adjusts his tie and follows him." } },
  ["env_crookedmanlair_cs_walkandtalk_3b"] = { { t = 5.4, text = "Tim starts walking; Bigby adjusts his tie and follows him." } },
  ["env_crookedmanlair_cs_walkandtalk_8"] = { { t = 4.5, text = "Tim taps the metal brace on his leg." } },
  ["env_crookedmanlair_cs_walkandtalk_15"] = { { t = 4.2, text = "Tim stops; Bigby goes on without him." } },
  ["env_crookedmanlair_cs_walkandtalk_18"] = { { t = 4.7, text = "Tim stops; Bigby goes on without him." } },
  ["env_crookedmanlair_cs_walkandtalk_16"] = "Bigby stops, turns around and crosses his arms.",
  ["env_crookedmanlair_cs_walkandtalk_21"] = "Tim raises his hand to stop him; Bigby keeps going.",
  ["env_crookedmanlair_cs_bigbyleavestim_1"] = { { t = 0.3, text = "Bigby walks off alone, rubbing his arm." } },
  -- The lair's double door: arrival and stop (Tim stops 1.04 in _3, not in _8); Tim walks to the door (_4/_7
  -- 0.61, _6 7.62 with Bigby's dismissive wave 9.08); Tim opens it (_24, action_tinyTimOpensDoor 0.0); Bigby
  -- waits arms crossed (_2 1.25); Tim catches up (_13/_14 stop 0.67) or hurries (_11 walkFast 0.0); Bigby
  -- knocks (_17/_18, knocks 0.7-1.5 s).
  ["env_crookedmanlair_cs_intothefire_3"] = { { t = 1.0, text = "Bigby and Tim stop in front of a double door." } },
  ["env_crookedmanlair_cs_intothefire_8"] = { { t = 1.0, text = "Bigby stops in front of a double door." } },
  ["env_crookedmanlair_cs_intothefire_4"] = { { t = 0.6, text = "Tim walks up to the door." } },
  ["env_crookedmanlair_cs_intothefire_7"] = { { t = 0.6, text = "Tim walks up to the door." } },
  ["env_crookedmanlair_cs_intothefire_6"] = { { t = 7.5, text = "Tim takes a few steps; Bigby waves him off." } },
  ["env_crookedmanlair_use_frontdoor_24"] = "Tim opens the door.",
  ["env_crookedmanlair_cs_intothefire_2"] = { { t = 1.2, text = "Bigby crosses his arms and waits." } },
  ["env_crookedmanlair_cs_intothefire_13"] = "Tim joins him at the door.",
  ["env_crookedmanlair_cs_intothefire_14"] = "Tim joins him at the door.",
  ["env_crookedmanlair_cs_intothefire_11"] = "Tim hurries.",
  ["env_crookedmanlair_use_frontdoor_17"] = { { t = 0.7, text = "Bigby knocks on the door; Tim comes closer." } },
  ["env_crookedmanlair_use_frontdoor_18"] = { { t = 0.5, text = "Bigby knocks on the door, then crosses his arms." } },
  ["env_crookedmanlair_use_frontdoor_19"] = "Voices rise behind the door.",
  ["env_crookedmanlair_use_frontdoor_20"] = "Voices rise behind the door.",
  -- Into the lounge. _7/_3: Bigby pushes through the double door (shelPushesThroughDoubleDoors 0.45, door_office_open
  -- 0.79, no kick sound); _15/_11a: kicked open (imp_door_final_kick 0.62). Dee rises 0.61/1.0, Georgie 0.0-2.34,
  -- Jersey turns 1.72, Tim startled 0.76; the Crooked Man stays seated leaning back (idle_crookedManSitBack 0.0-
  -- 16.75): his look (brief) in the calm gap after Jersey's line (ends 4.16 / 3.67), unnamed until his own line
  -- (18.49 / 20.82). Jersey's evil stance 7.59 and advance 9.01-13.69, stopped by the Crooked Man's gesture
  -- (crookedManSitBack_stopsJerseyDevilGlamour_add 11.51); in _15/_11a Jersey steps back 13.47 and turns away 14.34.
  -- Viviane (sitting) and Dum (idle_deeSitChairTiedUp, both endings of episode 3) are left out here.
  ["env_crookedmanlair_use_frontdoor_7"] = { { t = 0.3, text = "Bigby pushes through the double door and walks in." }, { t = 0.7, text = "In the lounge, Dee and Georgie leap to their feet, Jersey turns around." }, { t = 4.3, text = "A man with a pale, puffy face, in a dark pinstripe suit and red tie, stays seated, leaning back." }, { t = 8.9, text = "Jersey steps forward, menacing." }, { t = 11.4, text = "The seated man stops him with a gesture." } },
  ["env_crookedmanlair_use_frontdoor_3"] = { { t = 0.3, text = "Bigby pushes through the double door and walks in." }, { t = 0.7, text = "In the lounge, Tim starts, Dee and Georgie leap to their feet, Jersey turns around." }, { t = 4.3, text = "A man with a pale, puffy face, in a dark pinstripe suit and red tie, stays seated, leaning back." }, { t = 8.9, text = "Jersey steps forward, menacing." }, { t = 11.4, text = "The seated man stops him with a gesture." } },
  ["env_crookedmanlair_use_frontdoor_15"] = { { t = 0.5, text = "Bigby kicks the door wide open and walks in." }, { t = 0.9, text = "In the lounge, Dee and Georgie leap to their feet, Jersey turns around." }, { t = 4.3, text = "A man with a pale, puffy face, in a dark pinstripe suit and red tie, stays seated, leaning back." }, { t = 8.9, text = "Jersey steps forward, menacing." }, { t = 11.4, text = "The seated man stops him with a gesture; Jersey steps back." } },
  ["env_crookedmanlair_use_frontdoor_11a"] = { { t = 0.5, text = "Bigby kicks the door wide open and walks in." }, { t = 0.9, text = "In the lounge, Tim starts, Dee and Georgie leap to their feet, Jersey turns around." }, { t = 4.3, text = "A man with a pale, puffy face, in a dark pinstripe suit and red tie, stays seated, leaning back." }, { t = 8.9, text = "Jersey steps forward, menacing." }, { t = 11.4, text = "The seated man stops him with a gesture; Jersey steps back." } },
  -- Announced by Tim (_22): Tim opens 0.0 (door sounds 0.0), Bigby walks in 0.48-2.96, Georgie stands 2.80, Jersey
  -- off the wall and turns 2.96; the Crooked Man seated leaning back until 16.81, first line 14.08: his look at
  -- 5.0. Jersey walks 10.56, stopped by the gesture 11.57. Tim turns and walks away 29.38.
  ["env_crookedmanlair_use_frontdoor_22"] = { { t = 0.3, text = "Tim holds the door open, and Bigby walks in." }, { t = 2.7, text = "In the lounge, Georgie stands up, Jersey turns around." }, { t = 5.0, text = "A man with a pale, puffy face, in a dark pinstripe suit and red tie, is seated, leaning back." }, { t = 10.4, text = "Jersey steps forward; the man stops him with a gesture." }, { t = 29.3, text = "Tim leaves." } },
  -- Tim's apology (after a barge-in): Georgie sits 1.03, Dee walks 1.46 and sits 5.84 (chair 6.77), Jersey leans
  -- on the wall 6.03; Tim walks back 11.31 and leaves (door 11.86 in _23a, creak 13.2/14.5, close 15.1/16.4).
  ["env_crookedmanlair_use_frontdoor_23a"] = { { t = 1.0, text = "Georgie and Dee sit back down; Jersey leans against the wall." }, { t = 11.2, text = "Tim backs up to the door and goes out." } },
  ["env_crookedmanlair_use_frontdoor_4"] = { { t = 1.0, text = "Georgie and Dee sit back down; Jersey leans against the wall." }, { t = 11.2, text = "Tim backs up to the door and goes out." } },
  ["env_crookedmanlair_use_frontdoor_12"] = { { t = 1.0, text = "Georgie and Dee sit back down; Jersey leans against the wall." }, { t = 11.2, text = "Tim backs up to the door and goes out." } },
  -- Parting shot. _1: Vivian stands 1.25 and walks 1.55-3.69, the Crooked Man stomps his cane 2.26 and 5.07
  -- (crookedManSitA_stompCane, knock 5.97). _3/_6/_2: Bigby steps forward 0.81, cigarette pack 2.71, lighter
  -- opened 7.72, fade-out 8.53 (flame 10.89 is after it). _4: neck and shoulder stretch 0.0-0.57, knuckle cracks
  -- 1.18 and 1.90, walk 0.93, punchFist 6.85 with the fade-out 6.59-7.59 (impact sound 7.55).
  -- Left out: use_frontdoor_19/_20 (voices only, no camera or animation: the talk heard through the door),
  -- partingShot_7 (pointsToChair under his line), Li's seated gestures in _1.
  ["env_crookedmanlair_cs_partingshot_1"] = { { t = 1.2, text = "Vivian stands and takes a few steps. The Crooked Man strikes the floor with his cane." } },
  ["env_crookedmanlair_cs_partingshot_3"] = { { t = 0.7, text = "Bigby steps forward and takes out his pack of cigarettes." }, { t = 7.6, text = "He opens his lighter." } },
  ["env_crookedmanlair_cs_partingshot_6"] = { { t = 0.7, text = "Bigby steps forward and takes out his pack of cigarettes." }, { t = 7.6, text = "He opens his lighter." } },
  ["env_crookedmanlair_cs_partingshot_2"] = { { t = 0.7, text = "Bigby steps forward and takes out his pack of cigarettes." }, { t = 7.6, text = "He opens his lighter." } },
  ["env_crookedmanlair_cs_partingshot_4"] = { { t = 0.5, text = "Bigby stretches his neck, cracks his knuckles and steps forward." }, { t = 6.7, text = "He punches his fist into his palm." } },
  -- nexttimeon_episode5 (trailer of episode 5, after the end of episode 4; rows choretimes.tsv 516086-516578).
  -- _1 Mary walks 0.01-2.66; _2 BigbyWere runs 1.62, on all fours 2.66, car start 1.59, wheel spin and pounce
  -- 4.66; _3 BigbyWere threaten idle and growl; _4 Crooked Man sits forward 0.0; _5/_6 Jersey looks around and
  -- backs up 0.0; _7 Porgie (Georgie) sits exhausted holding his arm, Vivian walks up; _8 Nerissa
  -- faithStandSmoke_showsOffRibbon 0.25; _9 Bigby steps forward 0.0, the Crooked Man pinned against a wall
  -- (woodsman_idle_bigbyHoldWoodsmanAgainstWall); _10 Snow, BigbyWolfOut stops 3.05; _11 Mary charges 3.03 and
  -- plays Bigby's pin (action_bigbyPinsJackAgainstWall), Bigby plays Jack's side, hit 3.76. _18: nothing.
  ["nexttimeon_episode5_cs_enter_1"] = "Mary walks toward Bigby.",
  ["nexttimeon_episode5_cs_enter_2"] = { { t = 1.5, text = "Bigby, transformed into a werewolf, rushes at a car that is pulling away and jumps on it." } },
  ["nexttimeon_episode5_cs_enter_3"] = "The werewolf growls, menacing.",
  ["nexttimeon_episode5_cs_enter_4"] = "The Crooked Man, seated, leans forward.",
  ["nexttimeon_episode5_cs_enter_5"] = "Jersey backs away, looking around.",
  ["nexttimeon_episode5_cs_enter_6"] = "Jersey backs away, looking around.",
  ["nexttimeon_episode5_cs_enter_7"] = "Georgie, slumped, holds his arm. Vivian steps forward.",
  ["nexttimeon_episode5_cs_enter_8"] = "Nerissa shows the ribbon tied around her neck.",
  ["nexttimeon_episode5_cs_enter_9"] = "Bigby steps toward the Crooked Man, backed against a wall.",
  ["nexttimeon_episode5_cs_enter_10"] = "Snow is there, with Bigby, half transformed into a wolf.",
  ["nexttimeon_episode5_cs_enter_11"] = { { t = 2.9, text = "Mary charges at Bigby and pins him against a wall." } },
  --
  -- ==================== EPISODE 5 (Fables105, "Cry Wolf"). Written 2026-11-16 by seven helper agents (effort
  -- xhigh) from extracted\ad\drafts\105\BRIEF.md, each draft reread by Claude; drafts and reports in
  -- extracted\ad\drafts\105. Story order: lair, street chase, Sacré Bandit, foundry and its office, trial at the
  -- Puits Enchanté, business office, the street in front of Foresterre. Looks: Mary creature form and Bigby full wolf
  -- form only (foundry).
  -- env_crookedManLair105_recreated: the Crooked Man's lair at the start of episode 5 (act I, chapters "Crooked Man
  -- Lair" and "Crooked Man Lair - Started Fight"). Written 2026-11-16 from extracted\ad\worklists\105, the Fables105
  -- rows of choretimes.tsv (no chore of this dialog has rows in another archive), the dialog graph
  -- (drafts\105\scratch_lair\graph.txt, order.txt) and the voice lines mapped by CRC64 of "<id>.lang"
  -- (scratch_lair\voices.txt: the chores of the remastered opening say other lines than the dialog texts, and
  -- tools\linetimes missed the voices of ids 357855233-238 and a few others). No look (brief). No use_ chore is a
  -- camera shot on a thing, and no document is shown: no object shot. The exchanges played while choices are on
  -- screen (the Choices node's "next": cs_enter_9, _8, enter2_1, _3, _9, _15, talkcrooked2_3, _11, _12,
  -- truthcomesout_17, cmanoffersgeorgie_18, _2, _8) get nothing.
  -- Opening. cs_enter_17 (24.30 s): episode title card ui_titles_show 0-7 s (opaque background until 5.06 s,
  -- faded out at 7.0 s; left out as in episodes 3 and 4), scene fade-in 2.0-4.2 s under it. Jersey loads a
  -- revolver (sk55_action_maryLoadsGun, borrowed, 5.00-10.30; obj_gunRevolverBloodyMary_Jersey 5.00-9.92): said
  -- at 6.7 s so it is queued after "Tu en as fait du chemin." (6.59-7.84) and heard once the card is gone. The
  -- Crooked Man seated (crookedManSitA/SitB), Bigby standing (bigbyStandA). Bigby's cigarette: pack pulled out
  -- 11.38 s, taps 13.21 / 14.00 s, lighter opened 15.34 s, lit 16.00 s, closed 17.48 s, puff 20.71 s; "Tu dois
  -- être épuisé." 11.18-12.55 s, then no line to the end. cs_enter_4 and _5 repeat lighter close-ups and the
  -- credits (ui_titles_execCredits, _willinghamCredits; their ui_overlay_fadeOut blocks keep Time 0 until the
  -- block's last instant, so they never darken the picture): nothing new, left out.
  ["env_crookedmanlair_cs_enter_17"] = { { t = 6.7, text = "In the Crooked Man's living room, Jersey loads a revolver." }, { t = 11.3, text = "Bigby, standing before the Crooked Man, takes out a cigarette." }, { t = 15.2, text = "He lights it with his lighter." } },
  -- Second talk (cs_enter2_21, 25.21 s): Jersey stands 1.91 s (beastSitA_toStandA) and aims 4.03 s
  -- (kenny_toAimPistol, idle aim 4.66-16.31 s; his revolver obj_gunRevolverBloodyMary_Jersey in the chore); first
  -- line 5.13 s ("Qu'est-ce que tu fais ?"). He lowers it 14.04 s, gun handling 16.12 s, sits 16.91 s, holster
  -- sound 17.18 s, in the gap 16.05-19.29 s. Left out: Bigby drops and grinds his cigarette (stepOutCigarette,
  -- grit 4.19 s, under Jersey's move), Georgie lighting a cigarette 17.21 s (under the lines).
  ["env_crookedmanlair_cs_enter2_21"] = { { t = 1.8, text = "Jersey stands and aims his revolver at Bigby." }, { t = 16.1, text = "Jersey puts his revolver away and sits back down." } },
  -- The truth comes out. truthcomesout_1: Li's line ends 14.65 s; Bigby turns left (turnLeft135 / turn90LeftToWalk
  -- 14.97 s) and walks a few steps (walk_toStandA 16.29-17.88 s); the choice that follows is put to Li, and _14 /
  -- _16 open on Bigby's punch with no walk, so he stands by Li.
  ["env_crookedmanlair_cs_truthcomesout_1"] = { { t = 14.8, text = "Bigby turns to Dee and walks up to him." } },
  -- "[Le frapper]": action_bigbyPunchesDeeFace 0.0 s, hit 0.47 s (both Dum cases); Bigby's line 1.90 s.
  ["env_crookedmanlair_cs_truthcomesout_14"] = { { t = 0.2, text = "Bigby punches Dee in the face." } },
  ["env_crookedmanlair_cs_truthcomesout_16"] = { { t = 0.2, text = "Bigby punches Dee in the face." } },
  -- Silent answer (Dum killed case): bigbyStandA_toArmsCrossed 0.0-1.90 s; Jersey speaks 3.78 s. _6 (other case)
  -- has no such motion. The cane stamps under "Ça suffit !" (_18, _3, _5, _15, _14, _16, sound with the line) are
  -- left out: no gap, the line and the knock tell it.
  ["env_crookedmanlair_cs_truthcomesout_19"] = { { t = 0.1, text = "Bigby crosses his arms." } },
  -- truthcomesout_7: "c'était Georgie" ends 9.00 s; Bigby turns right 9.40 s, walks and steps forward 16-18 s,
  -- says "Georgie." 18.22 s; Georgie's confession follows (cmanoffersgeorgie_1). Next line 13.80 s.
  ["env_crookedmanlair_cs_truthcomesout_7"] = { { t = 9.2, text = "Bigby turns to Georgie." } },
  -- Georgie's confession. "[Le frapper]" (choice label, landb 357536153): Bigby's punch (action_bigbyPunchesDeeFace,
  -- borrowed) 0.01 s, punch sound 0.35 s, Georgie's hands to his face 1.02 s, "Me touche pas !" 1.21 s.
  ["env_crookedmanlair_cs_cmanoffersgeorgie_16"] = { { t = 0.1, text = "Bigby punches Georgie in the face." } },
  -- "[Attraper Georgie]" (_9) and "[Attraper le Tordu]" (_10): action_bigbyKicksTable 0.0 s, kick 0.36 / 0.46 s,
  -- wood crash 0.79 / 0.74 s, obj_tableCoffeeCrookedManLair in both chores. _9: Georgie gets up 0.0-2.60 s and turns
  -- 1.03 s, Viviane startled; his line 1.31 s. _10: Bigby's line 0.60 s, he crouches 1.24 s (left out).
  ["env_crookedmanlair_cs_cmanoffersgeorgie_9"] = { { t = 0.1, text = "Bigby kicks the coffee table flying." } },
  ["env_crookedmanlair_cs_cmanoffersgeorgie_10"] = { { t = 0.2, text = "Bigby kicks the coffee table flying." } },
  -- Mary through the mirror (_12 and _13: the Crooked Man's last lines end 13.18 / 11.32 s). The mirror's reflection
  -- (obj_mirrorReflectionCrookedManLair, set by the dialog's Logic node): CrookedManMirror 12.84 / 10.97 s, MaryMirror
  -- turns and walks 14.29 / 12.42 s; mirror_thru 19.98 / 17.84 s, Mary and MaryMirror
  -- action_bloodyMaryWalksThroughMirror 20.22 / 18.35 s, she stops 21.53 / 19.66 s. Riser sound from 10.22 / 7.95 s.
  ["env_crookedmanlair_cs_cmanoffersgeorgie_12"] = { { t = 14.1, text = "In a mirror, Mary appears and steps forward." }, { t = 19.8, text = "She steps through the mirror and into the room." } },
  ["env_crookedmanlair_cs_cmanoffersgeorgie_13"] = { { t = 12.3, text = "In a mirror, Mary appears and steps forward." }, { t = 17.7, text = "She steps through the mirror and into the room." } },
  -- The fight. cs_fight_1 is also the first exchange of the "Started Fight" version (the dialog's first Jump goes
  -- to its Start node): Mary steps forward 0.0-4.06 s (nima_coupleStepsForward), laugh 0.0 s, Bigby turns to her 2.10 s.
  ["env_crookedmanlair_cs_fight_1"] = { { t = 0.0, text = "Mary walks toward Bigby." } },
  -- cs_setItOff_1 (11.5 s, no subtitle): Georgie's chair (obj_chairBBreakableCrookedManLair_porgie,
  -- action_porgieHitsBigbyWithChair 0.97 s, impact 1.83 s), Mary's kick (action_maryKicksBigbyInHead 0.97 / 1.86 s,
  -- kick 2.33 s, Bigby down 2.80 s, up 4.43-7.98 s). Jersey's transformation: sound 2.52-10.38 s, agent JerseyDevil
  -- rises 5.40 s, glamour dust 5.50 s, light flash 6.43 s. Left out: the Crooked Man standing 0.79 s, Mary walking
  -- off 3.32 s, Viviane backing away, Li and Georgie coming up 6.7-7.3 s (next chore).
  ["env_crookedmanlair_cs_setitoff_1"] = { { t = 1.6, text = "Georgie smashes a chair on Bigby; Mary kicks him in the head." }, { t = 5.3, text = "Jersey turns into the Jersey Devil." } },
  -- First target (Dee and JerseyDevil made selectable): the Devil creeps forward, Li steps forward. Lère (Dum) walks
  -- too but may be hidden (Fables103 - Killed Dum): never named in chores shared by both cases.
  ["env_crookedmanlair_timer_choosegoon_1"] = { { t = 0.0, text = "Dee and the Jersey Devil close in!" } },
  -- Li: punch 0.50 s, hit 0.58 s; the Devil grabs Bigby 1.36 s (grab 1.57 s).
  ["env_crookedmanlair_use_dee_1"] = { { t = 0.4, text = "Bigby punches Dee in the face!" }, { t = 1.2, text = "The Jersey Devil grabs him!" } },
  -- The Devil: punch 0.0 s, hit 0.43 s; grab 1.05 s (sound 1.66 s).
  ["env_crookedmanlair_use_jersey_1"] = { { t = 0.2, text = "Bigby punches the Jersey Devil!" }, { t = 1.0, text = "The Devil grabs him!" } },
  ["env_crookedmanlair_fail_choosegoon_1"] = { { t = 0.0, text = "The Jersey Devil grabs Bigby!" } },
  -- Struggle (Struggle - Enabled): the Devil holds Bigby 0-5 s. Outcome by condition 0xf42842cc: _1 Bigby shoves the
  -- Devil off (throw 1.0 s, fall 1.49 s); _2 the Devil throws Bigby (woodsmanThrowsBigbyIntoWall borrowed, 0.83 s,
  -- thud 0.94 s), Bigby gets up 2.03 s. Both go on to the gun.
  ["env_crookedmanlair_timer_jerseystruggle_1"] = { { t = 0.0, text = "Bigby struggles!" } },
  ["env_crookedmanlair_bg_jerseystruggle_1"] = { { t = 0.8, text = "Bigby shoves the Devil off!" } },
  ["env_crookedmanlair_bg_jerseystruggle_2"] = { { t = 0.6, text = "The Devil throws Bigby down!" } },
  -- The gun (checkpoint timer_dodgeGun). _1, Lère alive (his line "Prends ça !" 0.04 s): action_dumTossesDeeGun 0.0 s,
  -- Li catches 0.95 s and aims 1.58 s, Bigby turns 1.43 s. _2, Georgie ("Ici !" 0.12 s): porgieTossesDeeGun 0.0 s,
  -- _1 replayed as a sub-chore from 0.81 s (Bigby turns 2.24 s, Li aims about 2.4 s).
  ["env_crookedmanlair_timer_dodgegun_1"] = { { t = 0.0, text = "Dum tosses Dee a revolver!" }, { t = 1.4, text = "Dee aims at Bigby!" } },
  ["env_crookedmanlair_timer_dodgegun_2"] = { { t = 0.0, text = "Georgie tosses Dee a revolver!" }, { t = 2.2, text = "Dee aims at Bigby!" } },
  -- Success: Bigby charges 0.0 s and disarms Li 0.45 s; shot 0.71 s, the window breaks 0.71 s
  -- (obj_windowBreakableCrookedManLair_breaks, glass 0.65 s), portal light fx_portalCrookedMan105_on 0.92 s and lens
  -- flare 0.89 s; Viviane ducks 0.71 s. Fail (Death): Li fires 0.0 s, shot 0.22 s, Bigby falls 0.54 s.
  ["env_crookedmanlair_success_dodgegun_1"] = { { t = 0.2, text = "Bigby disarms Dee; the shot breaks the window, and a bright light bursts through it!" } },
  ["env_crookedmanlair_fail_dodgegun_1"] = { { t = 0.0, text = "Dee shoots Bigby in the head!" } },
  -- timer_chooseGoonAgain_1 (checkpoint): Bigby's punch (borrowed action_bigbyPunchesPorgie, sound 0.11 s), Li falls
  -- back (stumbleBackToFellOnButt, body 0.57 s, then lies), Georgie grabs a butcher knife from 0.0 s (knife scrape
  -- 0.80 s); "T'es fini, Wolf !" 1.17 s. Mary breaks the window's glass 2.41 s (glass 2.49 / 3.05 s), "Viens." 2.57 s,
  -- "Je pense qu'on en a fini, ici." 3.27-4.67 s, the Crooked Man walking from -1.27 s, mirror_thru 5.78 s; the
  -- dialog's Logic node 0x87bc5a40 then hides CrookedMan, Mary and the cane.
  ["env_crookedmanlair_timer_choosegoonagain_1"] = { { t = 0.0, text = "Dee falls; Georgie grabs a knife!" }, { t = 5.5, text = "Mary and the Crooked Man flee through the window!" } },
  -- Break free (button mash): Li's half nelson 0.47 s (held 1.73 s), Georgie's knife 1.81 s (held to the end), his
  -- lines 2.84 / 4.80 s. Success: Bigby breaks away 0.0 s, the knife's slice 0.30 s with Li's pain cry 0.24 s
  -- (DeePain), a body falls 1.61 s, Viviane's hand to her mouth 1.45 s. Fail (Death): the same thrust, Bigby's cry
  -- 0.52 s.
  ["env_crookedmanlair_timer_breakfree_1"] = { { t = 0.4, text = "Dee pins Bigby from behind!" }, { t = 1.7, text = "Georgie threatens him with his knife!" } },
  ["env_crookedmanlair_success_breakfree_1"] = { { t = 0.1, text = "Bigby breaks free; Georgie's knife hits Dee!" } },
  ["env_crookedmanlair_bg_breakfree_1"] = { { t = 0.1, text = "Georgie stabs Bigby in the belly!" } },
  -- Knife struggle (checkpoint success_breakFree): action_bigbyStopsPorgieKnife 0.24 s, grab 0.80 s. Success
  -- (bg_knifeStruggle_1): action_bigbyGutsPorgieWithKnife, slices 1.21 / 1.62 s, blood 3.10 s, knife pulled 3.38 s and
  -- dropped 4.13 s, Georgie holds his belly 4.74 s, "Oh mon Dieu !" 5.64 s. Fail (Death): porgieStabsBigbyInNeck 0.47 s.
  ["env_crookedmanlair_timer_knifestruggle_1"] = { { t = 0.2, text = "Bigby stops Georgie's knife!" } },
  ["env_crookedmanlair_bg_knifestruggle_1"] = { { t = 1.0, text = "Bigby drives the knife into Georgie's belly!" }, { t = 3.3, text = "He pulls the blade out; Georgie clutches his belly." } },
  ["env_crookedmanlair_bg_knifestruggle_2"] = { { t = 0.4, text = "Georgie stabs Bigby in the neck!" } },
  -- The candlestick (obj_candlestickCrookedManLair, "lamp post" motions borrowed): the Devil's swing 1.66 s, metal grab
  -- 2.33 s, attack 2.86 s. The catch at 3.62 s is left out (the fail chore may cut in). Fail: hit -0.29 s (metal and
  -- crunch 0.0 s), second swing 1.37 s, Bigby grabs it 2.16 s.
  ["env_crookedmanlair_timer_jerseyattacks_1"] = { { t = 1.6, text = "The Devil swings a candlestick!" } },
  ["env_crookedmanlair_fail_jerseyattacks_1"] = { { t = 0.0, text = "The candlestick hits Bigby!" }, { t = 1.9, text = "Bigby catches the candlestick!" } },
  -- Wall or couch (place script CrookedManLair_StartActionChoice("action_throwWall", "action_throwCouch"): left =
  -- Start node 0x579f98be = CRC64 "action_throwWall" -> use_crookedWall_1, right = 0x0f294b6f "action_throwCouch" ->
  -- use_crookedCouch_1; with no input the chore's own Jump goes to action_throwWall). Bigby and the Devil
  -- struggle over the candlestick 0.0 s; Georgie through the window with Viviane's help 1.26 s
  -- (action_vivianHelpsPorgieThroughWindow, mirror_thru 2.86 s), "Allez !" 1.57 s, "Par ici !" 2.84 s.
  ["env_crookedmanlair_timer_throwjersey_1"] = { { t = 0.0, text = "A fight over the candlestick!" }, { t = 1.2, text = "Georgie flees through the window!" } },
  -- Wall: swing 0.0 s, impact 0.92 s. Couch: swing 0.0 s, bigbySwingsJerseyDevilIntoCouchWithLampPost 0.85 s.
  ["env_crookedmanlair_use_crookedwall_1"] = { { t = 0.3, text = "Bigby throws the Devil into the wall!" } },
  ["env_crookedmanlair_use_crookedcouch_1"] = { { t = 0.2, text = "Bigby throws the Devil onto the couch!" } },
  -- Punish or not (_1 after the wall, _2 after the couch): the Devil gets up slowly 0.0 s, Bigby walks up 0.73 s and
  -- picks up the candlestick 2.65 s (grab 3.23 s), holds it 4.27 s; with no action he drops it 7.50 s (metal 8.21 s)
  -- and turns away 9.08 / 8.8 s. use_jerseyPunish: smash 0.0 s, impact and bones 1.0 s, dropped 2.67 s, turns 4.25 s.
  ["env_crookedmanlair_timer_punishjersey_1"] = { { t = 0.0, text = "The Devil struggles to his feet." }, { t = 2.5, text = "Bigby picks up the candlestick." }, { t = 7.3, text = "He drops it and walks away." } },
  ["env_crookedmanlair_timer_punishjersey_2"] = { { t = 0.0, text = "The Devil struggles to his feet." }, { t = 2.5, text = "Bigby picks up the candlestick." }, { t = 7.3, text = "He drops it and walks away." } },
  ["env_crookedmanlair_use_jerseypunish_1"] = { { t = 0.6, text = "Bigby smashes the candlestick down on the Devil!" }, { t = 2.6, text = "He drops it and walks away." } },
  ["env_crookedmanlair_use_jerseypunish_2"] = { { t = 0.6, text = "Bigby smashes the candlestick down on the Devil!" }, { t = 2.6, text = "He drops it and walks away." } },
  -- Exit (then Game_EndScene("StreetChase")): Bigby's jump (leeJumpCounter, borrowed) 3.33 s, mirror_thru 4.28 s,
  -- charge run 5.07 s, steps on glass 5.15 s, magic whoosh 5.28 s.
  ["env_crookedmanlair_cs_exit_1"] = { { t = 3.2, text = "Bigby jumps through the broken window and starts running." } },
  -- ===== Episode 5 (Fables105), group chase_office. Written 2026-11-16 from extracted\ad\worklists\105\, linetimes\105\,
  -- lines\, choretimes.tsv (Fables105 rows only: lines 525213-646982 of choretimes.tsv), the dialog graphs
  -- (scratch_chase_office\graph6_chase.txt and graph6_office.txt, built with a copy of tools\dlggraph that also prints the
  -- conditions of conditional cases and the text nodes) and StreetChase.lua / BusinessOffice.lua.
  --
  -- env_streetChase: the street chase after the lair. Sub-dialogs named by CRC64 of candidate names (namecrc.ps1).
  -- Play order: cs_enter, timer_chaseGeorgie (or use_georgieCar), cs_chaseGeorgie, timer_transformWerewolf,
  -- timer_passBetweenBuses (fail_passBetweenBuses), timer_dodgeTaxi (fail_dodgeTaxi), timer_oneWayDecision (ActionChoice of
  -- StreetChase.lua: left = action_oneWayStreet, up = action_jumpOnTruck -> timer_hopAcrossTrucks; fails: fail_*Dodge,
  -- fail_dodgeTruck, fail_*Hop -> timer_failOneWayStreet), cs_rooftop, timer_leapAcrossRoof (fail_*Leap), timer_jumpFreeway
  -- (fail_jumpFreeway), timer_targetVillainCar, then logic_checkCarSelection: key "georgie" -> use_villainCar_4 (missed jump)
  -- or _3, timer_carSmash (use_roof / use_windshield / use_driversWindow), timer_carSmashSecond, timer_clingToCar,
  -- cs_villainStandOff, timer_dodgeAlley (ActionChoice left/right: action_dodgeLeft/Right -> cs_tF1Finale, "2 - Time
  -- Frame" = 1) or fail_dodgeAlley -> timer_abandonShip (success_abandonShip -> cs_tF1Finale, else cs_tF2Finale, Time
  -- Frame 2); key "crooked" -> use_crookedCar_1, logic_checkCarSelection_1 (Time Frame 2). All paths end in
  -- cs_arrivePuddingNPie (cs_tF2Finale_3), then the walk: Sang (use_bloodPool), Voiture de Georgie (use_georgieCarFinal:
  -- use_georgieCar_1..4), Porte d'entrée (use_puddingDoor) -- the game's own French labels (text nodes of the dialog).
  -- Quick-time parts (timer_, action_, fail_) are kept to 2-6 words. Bigby is a werewolf (agent BigbyWere) from
  -- timer_transformWerewolf_2 to cs_tF1Finale_2; human again (BigbyShirtless, then Bigby) in the Time Frame 2 chores.
  --
  -- cs_enter_1: fade-in 0-1.0 s; Georgie hurt (porgie pain sounds, porgieRevealsGutWound 4.55 s), Vivian helping him
  -- (vivianHelpsPorgieThroughWindow 0.0 s, walk_vivianHelpsPorgie); lines 1.05-5.86 s. The Crooked Man's door/portal
  -- (fx_symbolDoorCrookedMan on, portal sounds 5.67-6.75 s, lens flare 7.16 s), Bigby runs out 7.44 s and stops 7.97 s,
  -- Vivian backs up 7.97 s, turns to run 11.07 s, jumps into the car 12.11 s (door 11.9 s).
  ["env_streetchase_cs_enter_1"] = { { t = 0.3, text = "In the street, Vivian holds up Georgie, who is wounded in the belly." }, { t = 7.2, text = "In a flash of light, Bigby bursts out running. Vivian backs away." }, { t = 10.9, text = "Vivian turns around and jumps into a car." } },
  -- timer_chaseGeorgie_1 (3 s): Bigby in fight stance (idle_bigbyFightB), growl.
  ["env_streetchase_timer_chasegeorgie_1"] = "Bigby takes a fighting stance.",
  -- cs_chaseGeorgie_1: charge run 0.0 s, the car peels out 1.44 s, Bigby leaps 1.48 s and grabs the rear bumper 2.04 s
  -- (obj_carMary_sk54_action_bigbyGrabsRearBumper).
  ["env_streetchase_cs_chasegeorgie_1"] = { { t = 1.4, text = "The car takes off. Bigby leaps and grabs its rear bumper." } },
  -- timer_transformWerewolf_2 (button mash): Vivian "Merde." 1.71 s; human Bigby lifts 3.98 s, transform sound 4.18 s,
  -- BigbyWere lifts the car 4.5 s (roar 6.45 s), the bumper breaks off 9.5 s (obj_carMary ...BumperBreaksOff), peel out 9.36 s.
  ["env_streetchase_timer_transformwerewolf_2"] = { { t = 3.9, text = "Bigby turns into a werewolf!" }, { t = 6.3, text = "He lifts the car!" }, { t = 9.3, text = "The bumper gives way!" } },
  -- timer_passBetweenBuses_1: BigbyWere runs 0.35 s, cars swerve and brake; the two buses close in 9.75 s
  -- (obj_busCity01/02 ...bigbyWereCrushedByBuses), Bigby on all fours 9.89 s. Fail: crushed, recovers 0.0 s.
  ["env_streetchase_timer_passbetweenbuses_1"] = { { t = 0.3, text = "Bigby charges through traffic!" }, { t = 9.5, text = "Two buses close in!" } },
  ["env_streetchase_fail_passbetweenbuses_1"] = "The buses pin Bigby!",
  -- timer_dodgeTaxi_1: an oncoming car swerves 0.91 s (obj_carGenericAGrey), Bigby dodges 3.01 s. Fail: hit 0.2 s.
  ["env_streetchase_timer_dodgetaxi_1"] = { { t = 0.8, text = "A car speeds at Bigby!" } },
  ["env_streetchase_fail_dodgetaxi_1"] = "Bigby is hit!",
  -- timer_oneWayDecision_1: running in traffic; dodges of the oncoming cars 4.12, 6.41, 8.38, 10.39 s (the fails of this
  -- part are bigbyWereGetsHitByOnComingTraffic). Fail chores: obj_carGenericA / obj_carTaxi / obj_carGenericB hit him 0.0 s.
  ["env_streetchase_timer_onewaydecision_1"] = { { t = 0.1, text = "Bigby runs between the cars." }, { t = 5.1, text = "Cars come at him head-on!" } },
  ["env_streetchase_fail_firstdodge_1"] = "A car hits Bigby!",
  ["env_streetchase_fail_seconddodge_1"] = "A taxi hits Bigby!",
  ["env_streetchase_fail_thirddodge_1"] = "A car hits Bigby!",
  -- fail_dodgeTruck_1 (fail of the one-way decision): hit by oncoming traffic, bone crunch 0.43 s, then
  -- timer_failOneWayStreet_1 (running and dodging against the traffic 1.08, 3.05, 5.06 s).
  ["env_streetchase_fail_dodgetruck_1"] = "Bigby is hit head-on!",
  ["env_streetchase_timer_failonewaystreet_1"] = "Bigby runs against the traffic!",
  -- timer_hopAcrossTrucks_1: jumps on a delivery truck 0.0 s (obj_carDeliveryTruck01 0.23 s), across the truck roofs from
  -- 1.1 s (obj_carDeliveryTruck02 2.46 s). Fails: bigbyWereFailsJumpOnTruck 0.0 s, crash 0.09 s.
  ["env_streetchase_timer_hopacrosstrucks_1"] = { { t = 0.0, text = "Bigby jumps onto a truck!" }, { t = 2.0, text = "He leaps from truck to truck!" } },
  ["env_streetchase_fail_firsthop_1"] = "Bigby misses the jump!",
  ["env_streetchase_fail_secondhop_1"] = "Bigby misses the jump!",
  ["env_streetchase_fail_thirdhop_1"] = "Bigby misses the jump!",
  -- cs_rooftop_1: a car brakes in front of Bigby (obj_carGenericBGrey stop 0.0 s, skid 1.38 s); he breaks through a door
  -- 7.8 s (wood crash 9.9 s); on all fours 11.12 s, stops at the edge 11.64 s (hands on a ledge, borrowed
  -- beastHandsOnBigbyDesk 13.57 s) while the car swerves in the traffic (obj_carMary 11.25-17.91 s); turns to run 17.68 s.
  ["env_streetchase_cs_rooftop_1"] = { { t = 1.2, text = "A car brakes hard in front of Bigby." }, { t = 9.6, text = "Bigby smashes through a door." }, { t = 11.4, text = "Now he is on a rooftop, at the edge. Below, the car weaves through traffic." }, { t = 17.6, text = "He runs off again." } },
  -- timer_leapAcrossRoof_1: jumps from 1.17 s; fails: JumpsOntoRoofFail / JumpsAcrossBuildingsFail 0.0 s.
  ["env_streetchase_timer_leapacrossroof_1"] = { { t = 0.0, text = "Bigby leaps from roof to roof!" } },
  ["env_streetchase_fail_firstleap_1"] = "Bigby misses the jump!",
  ["env_streetchase_fail_secondleap_1"] = "Bigby misses the jump!",
  ["env_streetchase_fail_thirdleap_1"] = "Bigby misses the jump!",
  -- timer_jumpFreeway_1: on all fours 2.58 s, the leap 4.82 s (wind 4.95 s). Fail: JumpsAcrossBuildingsFail, crunch 1.33 s.
  ["env_streetchase_timer_jumpfreeway_1"] = { { t = 2.5, text = "Bigby charges on all fours!" }, { t = 4.7, text = "He leaps into thin air!" } },
  ["env_streetchase_fail_jumpfreeway_1"] = "Bigby misses the jump!",
  -- timer_targetVillainCar_1: Bigby stops 1.77 s, steps back 3.0 s, takes off 5.58 s, jumps onto the car 6.59 s
  -- (action_bigbyWereJumpsOntoMarysCar; obj_carMary is the car labelled "Voiture de Georgie" in the dialog).
  ["env_streetchase_timer_targetvillaincar_1"] = { { t = 1.7, text = "Bigby stops and backs up." }, { t = 6.5, text = "He jumps onto the car!" } },
  -- use_villainCar_3: Bigby on the roof 0.0 s with a crash 0.02 s, lines 0.40-2.57 s (subtitled). use_villainCar_4 (after
  -- "1StreetChase - Fail Level"): action_bigbyWereScramblesUpMarysCar 0.0-5.75 s, same voices without subtitles.
  ["env_streetchase_use_villaincar_3"] = { { t = 0.0, text = "Bigby lands on the car's roof!" } },
  ["env_streetchase_use_villaincar_4"] = { { t = 0.0, text = "Bigby clings to the car and pulls himself onto the roof." } },
  -- The smashes (reticle targets obj_chaseRoofLogical / WindshieldLogical / DriversWindowLogical during timer_carSmash):
  -- smashRoof (crash 0.72 s), smashWindshield (glass 0.48 s), smashWindow (glass 0.55 s); the _2 chores reach in
  -- (reachesIntoWindshield / reachesIntoWindow) while Vivian struggles (NV_vivian_fight_reacts 0.6-2.1 s).
  ["env_streetchase_use_roof_1"] = { { t = 0.5, text = "Bigby smashes in the roof!" } },
  ["env_streetchase_use_roof_2"] = { { t = 0.5, text = "Bigby smashes in the roof!" } },
  ["env_streetchase_use_windshield_1"] = { { t = 0.3, text = "Bigby breaks the windshield!" } },
  ["env_streetchase_use_windshield_2"] = "He tries to grab Vivian!",
  ["env_streetchase_use_driverswindow_1"] = { { t = 0.3, text = "Bigby breaks the driver's window!" } },
  ["env_streetchase_use_driverswindow_2"] = "He tries to grab Vivian!",
  -- timer_clingToCar_3 (mash): lines 0.15-3.96 s; Bigby grips the roof (toGripCarRoof 0.0 s, idle 4.23 s); Vivian's pedal
  -- (borrowed nimaDrivesJeep_slamsGas 9.65 s), the car brakes and Bigby flies off 10.0 s (brake screech 10.36 s).
  ["env_streetchase_timer_clingtocar_3"] = { { t = 4.1, text = "Bigby holds on to the roof!" }, { t = 9.8, text = "Vivian slams the brakes: Bigby is thrown off!" } },
  -- cs_villainStandOff_3: Bigby gets up 0.0 s (bigbyWereOnGroundShotFaceUp_toStandA); the car stops 7.0 s; Bigby walks
  -- to it 9.0 s and stops 13.33 s; lines 9.99-12.41 and 15.0-16.43 s.
  ["env_streetchase_cs_villainstandoff_3"] = { { t = 0.2, text = "Bigby gets up." }, { t = 6.9, text = "Farther on, the car stops. Bigby walks toward it." }, { t = 12.6, text = "Bigby stops in front of the car." } },
  -- timer_dodgeAlley_1: the car peels out 0.0 s toward Bigby. action_dodgeLeft_1: up a pole 0.0 s, then the fire escape
  -- 2.28 s; action_dodgeRight_1: up the fire escape 0.0 s. fail_dodgeAlley_1: hit by the car (crash 0.55 s).
  ["env_streetchase_timer_dodgealley_1"] = "The car speeds at Bigby!",
  ["env_streetchase_action_dodgeleft_1"] = { { t = 0.0, text = "Bigby climbs a pole!" }, { t = 2.2, text = "Then the fire escape." } },
  ["env_streetchase_action_dodgeright_1"] = "Bigby climbs the fire escape!",
  ["env_streetchase_fail_dodgealley_1"] = "The car hits Bigby!",
  -- timer_abandonShip_1: Bigby clings to the hood (idle_bigbyWereClingsToHoodOfVillianCar 0.0 s); without input the car
  -- crashes 5.5 s under the fade-out (left out). success_abandonShip_1: jumps to a fire escape 0.0 s.
  ["env_streetchase_timer_abandonship_1"] = "Bigby clings to the hood!",
  ["env_streetchase_success_abandonship_1"] = "He jumps onto a fire escape!",
  -- cs_tF1Finale_2 (Time Frame 1; the chore ends 18.63 s, the tie and fade-out rows after it never play): runs on all
  -- fours 2.42 s, leaps between buildings 3.61 s, lands 6.66 s; Georgie holds his side (6.66 s) and Vivian helps him walk
  -- (walk_vivianHelpsPorgie 7.26-14.52 s); grunts 6.94 s, "Viens." 11.81 s.
  ["env_streetchase_cs_tf1finale_2"] = { { t = 2.4, text = "Bigby races over the rooftops on all fours and leaps from building to building." }, { t = 6.6, text = "He stops. Below, Vivian helps the wounded Georgie walk." } },
  -- cs_tF2Finale_1 (Time Frame 2, after a title card): fade-in 0.64-3.09 s; BigbyShirtless (human, no shirt) on his back
  -- rubbing his head 1.33 s, gets up 8.16 s, rubs his shoulder 22.37 s (bone cracks 21.14 and 22.60 s), walks 23.72 s and
  -- runs 24.67 s. logic_checkCarSelection_1 (the Crooked Man's car path) is the same shot (fade-in 0-2.55 s).
  ["env_streetchase_cs_tf2finale_1"] = { { t = 1.5, text = "Bigby, human again and shirtless, lies on his back. He rubs his head." }, { t = 8.1, text = "He gets up." }, { t = 22.2, text = "He rubs his shoulder, which cracks, then runs off." } },
  -- use_crookedCar_1 (key "crooked"): BigbyWere clings to the hood of obj_carCrookedMan 0.0 s (crash 0.48 s), Mary drives,
  -- the Crooked Man in the car; the car brakes and Bigby flies off 7.0 s (falls 8.31-8.95 s); the car starts 11.45 s.
  ["env_streetchase_use_crookedcar_1"] = { { t = 0.4, text = "Bigby clings to the hood of the Crooked Man's car. Mary is at the wheel." }, { t = 6.9, text = "Mary slams the brakes: Bigby is thrown onto the road." }, { t = 11.3, text = "The car drives off again." } },
  ["env_streetchase_logic_checkcarselection_1"] = { { t = 1.5, text = "Bigby, human again and shirtless, lies on his back. He rubs his head." }, { t = 8.1, text = "He gets up." }, { t = 22.2, text = "He rubs his shoulder, which cracks, then runs off." } },
  -- cs_tF2Finale_3 (checkpoint "cs_arrivePuddingNPie", played by every path): fade-in 2.0-3.0 s, Bigby runs to a walk
  -- 2.0 s, adjusts his tie 4.57 s, stops 6.91 s.
  ["env_streetchase_cs_tf2finale_3"] = { { t = 2.1, text = "Bigby, human again, runs up to Pudding 'n' Pie." }, { t = 4.5, text = "He straightens his tie." } },
  -- The walk outside. Blood (label "Sang", obj_bloodStainCouchPuddingNPie): Bigby leans forward 0.0 s, line 1.43 s.
  ["env_streetchase_use_bloodpool_1"] = { { t = 0.0, text = "Bigby leans over a pool of blood." } },
  -- "Voiture de Georgie" (use_georgieCarFinal): object shot, Bigby leans forward (billy_stepLeanForwardShort), cutscene
  -- camera, no line. The variant is chosen by what Bigby smashed: _1 if the driver's window key (set by use_driversWindow),
  -- _2 if "1StreetChase - Smashed Windshield", _3 if the roof key (set by use_roof), else _4 (graph6_chase.txt node 6efbed).
  -- Broken glass on this car: texture obj_glassBrokenCarMary (ReFables105).
  ["env_streetchase_use_georgiecar_1"] = "Bigby looks over Georgie's car. The driver's window is broken.",
  ["env_streetchase_use_georgiecar_2"] = "Bigby looks over Georgie's car. The windshield is broken.",
  ["env_streetchase_use_georgiecar_3"] = "Bigby looks over Georgie's car. The roof is caved in.",
  ["env_streetchase_use_georgiecar_4"] = "Bigby looks over Georgie's car.",
  -- "Porte d'entrée": Bigby opens the door (borrowed bigbyOpensWoodsmanDoor 0.0 s, door 0.68 s, closes 3.70 s, fade 3.78 s).
  ["env_streetchase_use_puddingdoor_1"] = { { t = 0.0, text = "Bigby opens the door of Pudding 'n' Pie and goes in." } },
  --
  -- env_businessOffice105_recreated: the business office after the trial. Order (graph6_office.txt): if "3WitchingWell -
  -- Imprisoned Crooked Man": bigbyEnter_1 (Greenleaf and the caged crow), then enter_8 / _9 / _10 (keys of
  -- env_woodlandStreet), enter_18 (if Bigby has not met Gobe-Mouche), enter_24; else bigbyEnter_2 or _3, then enter_13.
  -- Then enter_15 (the queue), the choice (enter_20 plays while it is on screen: keys and ringing phone only, left out),
  -- talkToSnow_4..8, enter_22, enter_14 (Colin's farm key "nofarm"/"changemind") or enter_19, enter_23, end.
  -- Names enter_8, _9, _10, _13, _14, _15 also exist in episodes 3 and 4: keys "105:" and Fables105 rows only.
  -- bigbyEnter_1/2/3: the elevator (amb_elevator_decend 0-20.38 s), Bigby leans on the wall 3.0 s and rubs his eyes
  -- 5.07 s, doors open 10.66 s, cigarette pack 12-12.8 s, walks out 14.4-15.15 s, lighter 16.6-16.9 s.
  -- _1: Greenleaf holds the crow cage 17.95 s and walks 19.85 s, Gobe-Mouche walks 19.04 s, crow 21.91 s, Bigby crouches
  -- 23.68 s; lines 25.36-36.51 s.
  ["env_businessoffice_cs_bigbyenter_1"] = { { t = 3.0, text = "In the elevator, Bigby leans against the wall and rubs his eyes." }, { t = 10.6, text = "The doors open. Bigby steps out of the elevator and lights a cigarette." }, { t = 19.7, text = "Greenleaf and Flycatcher arrive. Greenleaf carries a crow in a cage." }, { t = 23.6, text = "Bigby crouches in front of the cage." } },
  -- _2 and _3: Gobe-Mouche walks by holding a broom 18.77 s (flyCatcher_walkHoldBroom); his line 20.13 / 20.34 s.
  ["env_businessoffice_cs_bigbyenter_2"] = { { t = 3.0, text = "In the elevator, Bigby leans against the wall and rubs his eyes." }, { t = 10.6, text = "The doors open. Bigby steps out of the elevator and lights a cigarette." }, { t = 18.6, text = "Flycatcher walks by, a broom in hand." } },
  ["env_businessoffice_cs_bigbyenter_3"] = { { t = 3.0, text = "In the elevator, Bigby leans against the wall and rubs his eyes." }, { t = 10.6, text = "The doors open. Bigby steps out of the elevator and lights a cigarette." }, { t = 18.6, text = "Flycatcher walks by, a broom in hand." } },
  -- enter_9 / _10 (Fables105, 5.2 / 5.16 s): Greenleaf's line ends 1.74 / 1.55 s, she stops and turns 2.5 / 2.46 s and
  -- presses the elevator button 2.88 / 2.84 s (sound 4.07 s); Gobe-Mouche's voice 3.87 / 3.83 s. In enter_8 the same
  -- action (6.08 s) falls inside her 8-second line: left out.
  ["105:env_businessoffice_cs_enter_9"] = { { t = 2.3, text = "Greenleaf calls the elevator." } },
  ["105:env_businessoffice_cs_enter_10"] = { { t = 2.3, text = "Greenleaf calls the elevator." } },
  -- enter_24 / enter_13 (Fables105, 10 s): Gobe-Mouche holds the elevator door (larry_toHoldDoorOpen -0.31 s), his line
  -- from 0.0 s; in _24 Greenleaf walks in with the cage 0.47 s.
  ["env_businessoffice_cs_enter_24"] = { { t = 0.0, text = "Flycatcher holds the elevator door. Greenleaf steps in with the cage." } },
  ["105:env_businessoffice_cs_enter_13"] = { { t = 0.0, text = "Flycatcher holds the elevator door." } },
  -- enter_15 (Fables105, 19.25 s): Bigby walks around a corner 0.0 s; the queue (Gren, Hans, Tim with a crutch, Jack,
  -- Gwen, Cryer, the Butcher); Gren 3.15-4.62 s; Jack sits on the floor 5.56 s. Snow runs to Bigby 13.26-14.81 s
  -- (door 13.85 s), lines 14.36-17.88 s, hands him the keys (snowGivesBigbyKeys 13.51 / 14.81 s, Bigby's part 17.51 s).
  ["105:env_businessoffice_cs_enter_15"] = { { t = 0.2, text = "In a hallway, a line of people waits." }, { t = 4.7, text = "Among them are Gren, the Butcher, and Jack sitting on the floor." }, { t = 13.3, text = "Snow hurries over to Bigby." }, { t = 17.9, text = "She hands him a set of keys." } },
  -- enter_22: Snow holds the door -0.38 s, her line 1.54-2.70 s, turns 2.97 s and walks back in 3.87 s; Bigby looks at the
  -- keys (borrowed bigbyHoldBibleTract_examine + jinglesKeys 3.98 s); Bluebeard walks in 5.65 s, opens the door 9.62 s
  -- (his line 9.59 s), door closes 11.0 s. Bigby's "Pas de problème." has no timed row.
  ["env_businessoffice_cs_enter_22"] = { { t = 4.2, text = "Snow goes back into the office. Bigby looks at the keys." }, { t = 7.3, text = "Bluebeard arrives and goes in too." } },
  -- enter_14 (Fables105, 21 s): Bigby presses the elevator button 2.68 s (sound 3.71 s), bell 4.98 s; Colin with a pack of
  -- beer (obj_beerPackColin) walks up 5.44 s; Bigby's line 6.96-11.09 s; Bigby side-steps 11.41 s as Colin walks on 10.49 s.
  ["105:env_businessoffice_cs_enter_14"] = { { t = 2.6, text = "Bigby calls the elevator." }, { t = 5.0, text = "Colin arrives with a six-pack of beer." }, { t = 11.3, text = "Bigby steps aside to let him by." } },
  ["env_businessoffice_cs_enter_19"] = { { t = 2.6, text = "Bigby calls the elevator." } },
  -- enter_23: steps forward 0.0 s, presses a button 2.30 s, fade-out 4.67 s; then Game_EndScene("FabletownWoodlands").
  ["env_businessoffice_cs_enter_23"] = { { t = 0.0, text = "Bigby steps into the elevator and presses a button." } },
  -- env_puddingNPie (episode 5, act II): le Sacré Bandit (versions I and II), then the street of the old forge.
  -- Written 2026-11-16 from extracted\ad\worklists\105\env_puddingNPie.txt, linetimes\105\env_puddingNPie.txt,
  -- choretimes.tsv and the dialog graph (scratch_pudding\graph.txt and order.txt, tools\dlggraph).
  -- Versions: the start node sets a checkpoint, then a conditional with two cases. Case 1 starts the background talk
  -- bg_georgieVivian and jumps to helloTF1 (version I: Viviane alive), case 2 starts bg_georgieAlone and jumps to helloTF2
  -- (version II: Viviane already dead). Shared by both: cs_enter_7, use_entryWay_1/2, georgieChoice, timer_killGeorgie,
  -- use_georgie, the exits and the foundry street. Version I only: use_entryWay_3/5, helloTF1, accusations, vivianReveal,
  -- vivianBlame, vivianDeath, vivianDeath2. Version II only: use_entryWay_4/6, helloTF2, aboutVivian, accusationsTF2.
  -- Order I: cs_enter_7, helloTF1_3, choice (helloTF1_1 on screen) 4/5/6/7, choice (2 on screen) 9..17, accusations_4,
  -- choice (1 on screen) 3/5/6/7, accusations_8, choice (2) 9..12, vivianReveal_15, 3 or 4, 5, choice (1) 6..9, 10,
  -- choice (2) 11..14, vivianBlame_7, choice (1) 8..11, vivianDeath_14, choice (1) 15..18, 19, choice (2) 20..24,
  -- vivianDeath2_9, choice (1) 10..14, vivianDeath2_15, then georgieChoice.
  -- Order II: cs_enter_7, helloTF2_13, choice (1) 14/15/21/17, 23, choice (28) 24..27, 18, choice (2) 19/20/29/22,
  -- aboutVivian_3, choice (1) 4..7, 8, choice (2) 9..12, accusationsTF2_3, choice (1) 4..7, 8, choice (2) 9/10/13/12,
  -- then georgieChoice.
  -- Shared end: georgieChoice_5, 6, choice (3) 7..10, 11, 18, choice (1) 19..23, 24, choice (2): kill (25, timer_killGeorgie_1,
  -- use_georgie_2, use_georgie_1, cs_exit_4) or leave (26, choice (33) 27..31, 32, cs_exit_5); a timer run out also leads
  -- to 26. Then cs_exit_1, cs_exit_2 (taxi, checkpoint cs_arriveFoundry), the car, the sign, the door, Game_EndScene Foundry.
  -- Arrival (shared): Bigby walk_toStandA 0-2.33 while the background talk begins (its first line at 1.35).
  ["env_puddingnpie_cs_enter_7"] = "At Pudding 'n' Pie, Bigby steps forward and stops.",
  -- The entryway "Look" choice (use_entryWay_2, Bigby leans forward), then a camera-only shot of what he sees.
  -- I: _5 Porgie idle_porgieSitHurt with cough add, Vivian idle_snowCrouch, camera drift (3.33 s; the chair: helloTF1_1
  -- action_porgieHurtGetsUpFromChair and fol_move_in_chair). II: _6 Porgie idle_porgieSitAgainstWall only (4.02 s).
  ["env_puddingnpie_use_entryway_5"] = "Bigby takes a look: Georgie, wounded, sits on a chair; Vivian crouches beside him.",
  ["env_puddingnpie_use_entryway_6"] = "Bigby takes a look: Georgie sits on the floor, his back against the wall.",
  -- Version I. helloTF1_3: Bigby walks slowly 0-2.98, stops and turns left 2.72; Vivian crouched (idle 3.76); Georgie
  -- seated (idle_porgieSitHurt 11.66); first line 10.15.
  ["env_puddingnpie_cs_hellotf1_3"] = { { t = 2.6, text = "Bigby stops before Georgie, wounded and sitting on a chair, and Vivian, crouching beside him." } },
  -- helloTF1_1 plays while the first choice is on screen: action_porgieHurtGetsUpFromChair 0.0 (chair sound 0.49), Vivian
  -- snowCrouch_toStandA 2.16, Porgie walk_vivianHelpsPorgie 2.73-17.4.
  ["env_puddingnpie_cs_hellotf1_1"] = { { t = 0.0, text = "Georgie struggles up from his chair and starts walking." } },
  -- Answers 4 (arrest), 5 (kill), 7 (no answer): Vivian nima_handsUpStop 5.73 and beautyWalk_toStandA 6.91, her line 6.91
  -- ("Pitié, Shérif"; next choice: "Barre-toi de mon chemin"). 6 (grab): action_bigbyGrabsPorgieByThroat 0.0 (sub-chore
  -- drives Bigby and Porgie; grab sounds 0.05 and 1.75), Vivian hands up 3.28, steps 3.57, line 3.81.
  ["env_puddingnpie_cs_hellotf1_4"] = { { t = 5.6, text = "Vivian steps in between, hands raised." } },
  ["env_puddingnpie_cs_hellotf1_5"] = { { t = 5.6, text = "Vivian steps in between, hands raised." } },
  ["env_puddingnpie_cs_hellotf1_6"] = { { t = 0.0, text = "Bigby grabs Georgie by the throat!" }, { t = 3.2, text = "Vivian steps in between, hands raised." } },
  ["env_puddingnpie_cs_hellotf1_7"] = { { t = 5.6, text = "Vivian steps in between, hands raised." } },
  -- accusations_4: action_porgieHurtPushesVivianAway 23.22 (sub-chore drives both, body hit 23.94; her line 23.74).
  -- accusations_11 (silent answer): action_bigbyPunchesPorgieFaceHurt 0.0 (punch 0.03; a second block at 4.48 has no
  -- punch sound: one punch), Vivian shel_handOverMouthSurprise 0.45; next line 3.43.
  ["env_puddingnpie_cs_accusations_4"] = { { t = 23.1, text = "Georgie pushes Vivian away." } },
  ["env_puddingnpie_cs_accusations_11"] = { { t = 0.0, text = "Bigby punches Georgie in the face. Vivian puts her hand to her mouth." } },
  -- vivianReveal_8 (silent answer): action_bigbyPunchesPorgieStomachHurt 0.06 (punch 0.34, Georgie's cry 0.55), then
  -- action_bigbyGrabsPorgieByThroat 2.17 (pat 2.62); Georgie held 6.62-11.82; Bigby's line 2.17.
  ["env_puddingnpie_cs_vivianreveal_8"] = { { t = 0.0, text = "Bigby punches Georgie in the stomach, then grabs him by the throat." } },
  -- vivianBlame_7: action_porgieGrabsVivianShowsRibbon 0.0 (drives both; pat 0.57), held until 31.63; the ribbon is at her
  -- neck (lines: "Toi aussi tu en as un", "rubans autour de leur cou"); action_vivianPushesPorgieAway 30.37, her line 30.50.
  ["env_puddingnpie_cs_vivianblame_7"] = { { t = 0.0, text = "Georgie grabs Vivian and shows the ribbon tied around her neck." }, { t = 30.2, text = "Vivian pushes Georgie away." } },
  -- vivianDeath_1 (on screen with the choice): Vivian coupleStepsBack 3.02, 5.36, 7.47 with laura_handsUpStop_add 3.49.
  ["env_puddingnpie_cs_viviandeath_1"] = { { t = 2.9, text = "Vivian backs away, hands raised." } },
  -- vivianDeath_17 (logic "pullribbon"): Bigby walk_toStandA 0.0, action_bigbyTriesToRemoveVivianRibbon 0.98-3.64 (drives
  -- both); her line 2.35. She keeps it (later lines, vivianDeath2_9).
  ["env_puddingnpie_cs_viviandeath_17"] = { { t = 0.8, text = "Bigby tries to remove Vivian's ribbon." } },
  -- Answers 20..24: action_vivianGrabsHerRibbon at 1.34 / 0.29 / 0.40 / 1.34 / 2.32.
  ["env_puddingnpie_cs_viviandeath_20"] = { { t = 1.2, text = "Vivian grabs the ribbon at her neck." } },
  ["env_puddingnpie_cs_viviandeath_21"] = { { t = 0.2, text = "Vivian grabs the ribbon at her neck." } },
  ["env_puddingnpie_cs_viviandeath_22"] = { { t = 0.3, text = "Vivian grabs the ribbon at her neck." } },
  ["env_puddingnpie_cs_viviandeath_23"] = { { t = 1.2, text = "Vivian grabs the ribbon at her neck." } },
  ["env_puddingnpie_cs_viviandeath_24"] = { { t = 2.2, text = "Vivian grabs the ribbon at her neck." } },
  -- vivianDeath2_9: action_vivianGrabsHerRibbon 33.46 ("Je ne peux plus mentir" 34.19), Porgie reaches out 36.28,
  -- fx_bloodTrickleVivianNeck 38.26, action_vivianPullsOffRibbon 39.08 (drives Vivian, VivianDecapitated, obj_headVivian,
  -- obj_ribbonVivianAlt; "Adieu, Georgie" 39.90), flesh ripping 40.64, head falls off 40.89, body fall 41.73, blood pool
  -- 41.74, Porgie yellsInShock 42.87. Her pacing and gestures before 33 s are left out.
  ["env_puddingnpie_cs_viviandeath2_9"] = { { t = 33.3, text = "Vivian grips her ribbon." }, { t = 38.9, text = "She pulls it off." }, { t = 40.6, text = "Her head comes off and falls; her body collapses." } },
  -- vivianDeath2_1 (on screen with the choice): porgieStandHoldsGutNotLeaning_toHurtOnKnees 1.05, body fall 2.98.
  ["env_puddingnpie_cs_viviandeath2_1"] = { { t = 1.0, text = "Georgie falls to his knees." } },
  -- vivianDeath2_15: porgieHurtOnKnees_toSitAgainstWall 3.13 (body fall 5.38); action_porgieLaysVivianToRest 9.46-18.56
  -- (drives Porgie, the headless body and obj_ribbonBlack); Bigby beastRubsFace 15.73 (borrowed motion). No line after 6.57.
  ["env_puddingnpie_cs_viviandeath2_15"] = { { t = 3.1, text = "Georgie sits on the floor, his back against the wall." }, { t = 9.4, text = "He lays Vivian's body down beside him." }, { t = 15.6, text = "Bigby rubs his face." } },
  -- Version II. helloTF2_13: Bigby walks slowly 0-2.98, stops and turns 2.98; Georgie seated against the wall; Vivian's
  -- body (vivianDecapitated_..._porgieLaysVivianToRest, 6.79; obj_headVivian made visible just before) ; first line 17.34.
  ["env_puddingnpie_cs_hellotf2_13"] = { { t = 2.9, text = "Bigby stops: Georgie sits on the floor, his back against the wall." }, { t = 6.7, text = "Beside him lies Vivian's headless body." } },
  -- helloTF2_21 (silent answer): action_bigbyKicksPorgieOnFloor 0.61 (hits 1.67).
  ["env_puddingnpie_cs_hellotf2_21"] = { { t = 0.5, text = "Bigby kicks Georgie." } },
  -- helloTF2_23: action_bigbyLiftsPorgieFromFloor 4.26 (drives Bigby, Porgie and obj_dispenserSmokesPuddingNPie; pats 5.45),
  -- whoosh and body hit 7.56, Porgie sitAgainstWall_toStandAgainstWall 8.46. Lines end 5.40, then 5.75-7.68 and 10.02.
  ["env_puddingnpie_cs_hellotf2_23"] = { { t = 4.2, text = "Bigby hauls Georgie to his feet." }, { t = 7.5, text = "He slams him against the cigarette machine." } },
  -- Answers 24, 25, 27: porgieStandAgainstWall_toSitAgainstWall 7.86 (metal 8.0, body fall 8.45). 26 (silent answer):
  -- action_bigbyPunchesPorgieFromStandAgainstWall 0.0 (crunch 0.09, metal 0.18, body fall 1.01), Porgie seated after.
  ["env_puddingnpie_cs_hellotf2_24"] = { { t = 7.8, text = "Georgie slides down to the floor, his back to the wall." } },
  ["env_puddingnpie_cs_hellotf2_25"] = { { t = 7.8, text = "Georgie slides down to the floor, his back to the wall." } },
  ["env_puddingnpie_cs_hellotf2_26"] = { { t = 0.0, text = "Bigby punches Georgie, who collapses at the foot of the wall." } },
  ["env_puddingnpie_cs_hellotf2_27"] = { { t = 7.8, text = "Georgie slides down to the floor, his back to the wall." } },
  -- Shared end. georgieChoice_5: action_porgieRevealsGutWound 6.64 (his line 6.76, next 14.29). The same reveal in _6, _18
  -- and _1 is not said again.
  ["env_puddingnpie_cs_georgiechoice_5"] = { { t = 6.5, text = "Georgie shows the wound in his belly." } },
  -- georgieChoice_22 (silent answer): action_bigbyPushesOnPorgiesGutWound 0.0 (grab 1.09, gore 1.12-3.03; his cry 1.05).
  ["env_puddingnpie_cs_georgiechoice_22"] = { { t = 0.9, text = "Bigby presses on Georgie's wound." } },
  -- Kill: _25 Bigby walk_toStandA 0.01-2.34, line 2.33. use_georgie_2: toReadyToRipOutPorgieGuts (drives both), squelch 0.49,
  -- hit and slice 1.24-1.29, gore 1.73 (stage direction of his cry: "bigby puts hand into wound"). use_georgie_1:
  -- action_bigbyRipsPorgieGutsOut 0.0 (with obj_goreIntestineFables), ripping 0.40, splat 1.67, idle_porgieDead 2.23.
  ["env_puddingnpie_cs_georgiechoice_25"] = { { t = 0.0, text = "Bigby steps toward Georgie." } },
  ["env_puddingnpie_use_georgie_2"] = { { t = 1.0, text = "Bigby plunges his hand into the wound." } },
  ["env_puddingnpie_use_georgie_1"] = { { t = 0.3, text = "Bigby tears out Georgie's guts; Georgie slumps, dead." } },
  -- Leave: _26 bigbyStandA_turn180RightToWalk 6.28, walkSlow 8.63; Georgie's line 8.90.
  ["env_puddingnpie_cs_georgiechoice_26"] = { { t = 6.2, text = "Bigby turns on his heel." } },
  -- Exits (conditional: case 1 cs_exit_4 after the kill, no voice; case 2 cs_exit_5, Georgie's faint cough 8.80).
  -- _4: turn180 1.38, walkSlow 10.51, stop 15.91, "PressesElevatorButton" (borrowed name) 18.19 with obj_lightKnob /
  -- obj_lightKnobB in the chore and fol_dial_turn 19.34. _5: walkSlow 0.0, stop 5.40, the same knob 6.97 (dial 7.94).
  ["env_puddingnpie_cs_exit_4"] = { { t = 1.3, text = "Bigby turns away." }, { t = 10.4, text = "He slowly walks away." }, { t = 18.1, text = "He turns the light knob." } },
  ["env_puddingnpie_cs_exit_5"] = { { t = 0.0, text = "Bigby slowly walks away." }, { t = 6.9, text = "He turns the light knob." } },
  -- cs_exit_1 (street, obj_skydomeNight, obj_doorPuddingNPiefabletownOpenArmsExterior): door opens 2.67, Bigby
  -- openDoorPullLeft 4.0, door closes 7.36, turn90 to walk 9.71, fade-out 13.41 (blocks from 27.88 never play).
  ["env_puddingnpie_cs_exit_1"] = { { t = 2.6, text = "Bigby steps out of Pudding 'n' Pie into the street and closes the door behind him." }, { t = 9.6, text = "He walks away." } },
  -- cs_exit_2 (group_foundry, night): fade-in 0-1.0, taxi idling, action_bigbyStepsOutOfTaxi 3.0 (door 5.15, 8.21),
  -- obj_carTaxi_start 8.63. Georgie's line calls the place "la vieille forge" ("Métallurgie Sheppard").
  ["env_puddingnpie_cs_exit_2"] = { { t = 1.0, text = "At night, a taxi drops Bigby off at the old foundry." }, { t = 8.5, text = "The taxi drives off." } },
  -- The foundry street. use_crookedCar_1: obj_carCrookedMan, Bigby toHandsOnDeliCounter 0.0 (borrowed), line 1.22.
  ["env_puddingnpie_use_crookedcar_1"] = { { t = 0.0, text = "Bigby puts his hands on the Crooked Man's limousine." } },
  -- The sign (camera only, Bigby's short line): picture ReFables105 obj_signSheppardMetalworksFoundry ("SHEPPARD
  -- METALWORKS"; loaded by Project 5_06/5_07 pudding_n_pie layouts); lines "Métallurgie Sheppard", "le grand panneau
  -- jaune". _3 (0.72 s, "Hmm...") is under 1 s: left out.
  ["env_puddingnpie_use_foundrysign_1"] = "Bigby looks at the foundry's sign: Sheppard Metalworks.",
  ["env_puddingnpie_use_foundrysign_2"] = "Bigby looks at the Sheppard Metalworks sign again.",
  -- The door: toBreakOpenFoundryDoorAttempt 0.0, dor_locked 0.92, line 2.0, button-mash pose 2.54; the struggle chore
  -- (door rattles, button mash: short words); struggle complete: door breaks 0.07-0.22, creaks open 1.24, Bigby walks
  -- 3.45, fade-out 4.95, then Game_EndScene Foundry.
  ["env_puddingnpie_use_foundrydoor_1"] = { { t = 0.8, text = "The door is locked." } },
  ["env_puddingnpie_logic_enablefoundrydoorstruggle_1"] = "Bigby forces the door!",
  ["env_puddingnpie_logic_foundrydoorstrugglecomplete_1"] = { { t = 0.0, text = "The door gives way!" } },
  -- env_foundry: the foundry (episode 5, act II: Foundry, Foundry - Fight). Written 2026-11-16 from
  -- extracted\ad\worklists\105\env_foundry.txt, linetimes\105\env_foundry.txt, choretimes.tsv and the dialog graph
  -- (scratch_foundry\graph_foundry.txt, order_foundry.txt). The place is "la vieille forge... Métallurgie Sheppard"
  -- in Georgie's lines (env_puddingNPie_cs_georgieChoice_11). Play order from the graph: cs_enter_1, then the
  -- exploration (Porte: use_foundryDoor_1 + bark1_2; Roue, Planche, Paquets; Établi starts cs_maryAmbush_1), the
  -- human Mary fight, cs_maryVanishes_1, the hunt (labyrinth OR generator path), cs_bloodyMaryVanishesAgain_1,
  -- the many Marys, the full wolf, the end (jump to env_foundryOffice cs_confrontCrookedMan).
  --
  -- ===== Arrival and exploration. cs_enter_1: fade-in 0.0-2.04, Bigby standing 1.41, walks in 4.65.
  ["env_foundry_cs_enter_1"] = { { t = 1.9, text = "Bigby walks into Sheppard Metalworks." } },
  -- The fire door (action_bigbyOpensFoundryFireDoor 0.0-3.67, metal slide 0.9).
  ["env_foundry_use_foundrydoor_1"] = { { t = 0.7, text = "Bigby slides open a heavy metal door and goes in." } },
  -- The door slams (fire door anim + big_vault_metal_door_close 1.93); grabs the rails and looks over them 5.12;
  -- Mary's voice 8.74 ("Bigby Wolf !", she is not on screen).
  ["env_foundry_bark1_2"] = { { t = 1.8, text = "Behind him, the door slams shut." }, { t = 5.0, text = "Bigby leans over the railing." } },
  -- Triggers while walking: trigger_dialog_lightsOn (obj_lampCeilingFoundry, fluorescent bulb 0.18) and
  -- trigger_dialog_bucketMoves (obj_overheadCraneFoundry anim, large metal move and hydraulic motor 0.0).
  ["bg_foundry_tablelightturnon"] = { { t = 0.1, text = "A ceiling light comes on." } },
  ["env_foundry_event2_1"] = { { t = 0.0, text = "Overhead, a traveling crane creaks into motion." } },
  -- Object shots (rule 6 exception). Planche: Bigby walks up, eyes wide 0.69, then CloseUp_Enter("cam_closeUp_photoBoard").
  -- Photos obj_photoFoundryA-G = Fables105 obj_photosFoundryA (Bigby with Snow; three women; two women at windows;
  -- Bigby with a dark-haired woman wearing a ribbon at the neck) and obj_photosFoundryB (Bigby smoking, shirt spattered
  -- with blood, in front of a "WE BUY GOLD & DIAMONDS" sign; Bigby close to a dark-haired person; two women).
  ["env_foundry_use_photoboard_1"] = { { t = 0.3, text = "Bigby walks up to a board covered in photos: him with Snow, some women, and him covered in blood, a cigarette in hand." } },
  -- Roue: obj_catherineWheelFoundry (ReFables105 obj_catherineWheelFoundryA-C, Fables105 _Blood_alp, _Chains_alp:
  -- a wheel stained with blood, with chains); wood creaks 0.0-3.72; Bigby only looks (face gestures).
  ["env_foundry_use_catherinewheel_2"] = { { t = 0.2, text = "Bigby studies a creaking, bloodstained wheel fitted with chains." } },
  -- Paquets (use_packages_1): left out, Bigby's line says it and the boxes show no readable label.
  --
  -- ===== Mary's ambush (Établi). Bigby punched in the face (action_maryPunchesBigbyInFace 10.96, Mary sidestep 9.89,
  -- impact 11.9, "Ah !" 11.87), stumbles 12.26; the Crooked Man walks in (crookedManWalk_toStandA 25.08, line 24.39).
  ["env_foundry_cs_maryambush_1"] = { { t = 9.6, text = "Mary walks up and punches Bigby in the face." }, { t = 12.3, text = "Bigby staggers." }, { t = 23.4, text = "The Crooked Man arrives." } },
  -- Choices (theyNoticeYou_15 on screen: the Crooked Man walks away 0.0-2.63; his line 0.05-1.92).
  ["env_foundry_cs_theynoticeyou_15"] = { { t = 1.9, text = "The Crooked Man leaves." } },
  -- Answers. _11 / _12: Mary wags her finger 1.3 (Bigby's line ends 1.64 / 2.25, hers starts 2.67).
  ["env_foundry_cs_theynoticeyou_11"] = { { t = 1.7, text = "Mary wags her finger." } },
  ["env_foundry_cs_theynoticeyou_12"] = { { t = 2.2, text = "Mary wags her finger." } },
  -- _13 "[La frapper]": Bigby punches 0.0, she dodges 0.36 (whoosh 0.4); her one line runs 0.75-9.06; pounce 6.66,
  -- he blocks her punch 8.61 (punch 9.5).
  ["env_foundry_cs_theynoticeyou_13"] = { { t = 0.0, text = "Bigby swings, Mary dodges!" }, { t = 9.1, text = "On the ground, Bigby blocks her fist!" } },
  -- _17 "[silence]": Bigby steps toward her 0.02, her line 2.41.
  ["env_foundry_cs_theynoticeyou_17"] = { { t = 0.0, text = "Bigby steps toward her without a word." } },
  -- yourMomma_1: Bigby clenches his fist 5.37 (her line ends 4.86).
  ["env_foundry_cs_yourmomma_1"] = { { t = 5.2, text = "Bigby clenches his fist." } },
  --
  -- ===== The fight with Mary (agent Mary, her usual look). timer_attackMary_1: she walks up 0.0, pounces 1.14.
  ["env_foundry_timer_attackmary_1"] = { { t = 0.0, text = "Mary comes at him!" } },
  -- use_mary_1 (Bigby punched): she dodges 0.36, strikes back (kick motion 1.46, Bigby hit 1.52), pounces 2.85
  -- (impact 3.6, body fall 4.0), he blocks her punch 4.79 (5.7). Lines 0.89-1.78 and 4.18-5.57.
  ["env_foundry_use_mary_1"] = { { t = 0.2, text = "Mary dodges!" }, { t = 1.8, text = "She strikes back!" }, { t = 2.8, text = "She pins him down!" }, { t = 5.6, text = "Bigby blocks her fist." } },
  -- Timeout: pounce 0.0 (impact 0.7), line 1.40-2.67, block 1.94 (punch 2.9); fail: her punch 0.0 (crunch 0.3).
  ["env_foundry_timer_maryattacks_1"] = { { t = 0.0, text = "Mary pounces on Bigby!" }, { t = 2.8, text = "Bigby blocks her fist!" } },
  ["env_foundry_fail_maryattacks_1"] = { { t = 0.0, text = "She hits him!" } },
  -- maryAttacksAgain: she punches 0.0-0.53, he grabs her fist (blocksPunchGrabsHand 0.69, grab 1.9); fail: punch in the face.
  ["env_foundry_timer_maryattacksagain_1"] = { { t = 0.0, text = "She strikes again!" }, { t = 1.8, text = "Bigby grabs her fist!" } },
  ["env_foundry_fail_maryattacksagain_1"] = { { t = 0.0, text = "She punches him in the face!" } },
  -- groundStruggle: Bigby holds her fist 0.0; on timeout she headbutts him (1.71, crunch 2.4). use_maryHeadGround_1:
  -- Bigby punches her (punchesBloodyMary 0.0, crunch 0.6).
  ["env_foundry_timer_groundstruggle_1"] = { { t = 0.0, text = "On the ground, Bigby holds her fist." }, { t = 2.2, text = "Mary headbutts him!" } },
  ["env_foundry_use_maryheadground_1"] = { { t = 0.4, text = "Bigby hits her!" } },
  -- cs_maryVanishes_1: Bigby gets up growling 0.0-2.67 (Mary agent idle, no move), looks around; walks 11.3;
  -- BloodyMary runFastCreepy 23.45 (swipe 23.16), looks behind 21.37; grabs a rail 25.27.
  ["env_foundry_cs_maryvanishes_1"] = { { t = 0.1, text = "Bigby gets up, growling: Mary is gone." }, { t = 23.3, text = "A figure runs past behind him." }, { t = 25.2, text = "Bigby leans on a railing." } },
  -- monster_mary_glimpse_1 (0.7 s, BloodyMary molly_run 0.0): a glimpse.
  ["env_foundry_monster_mary_glimpse_1"] = "A figure runs past.",
  --
  -- ===== The hunt, labyrinth path (use_labyrinthStation_2 then _1). Fight stance 0.49, adjusts tie 6.68, squeezes
  -- between the concrete casts 14.87. choredMove_ chores (Bigby moving with the stick) left out.
  ["env_foundry_use_labyrinthstation_1"] = { { t = 0.3, text = "Bigby moves, on guard, toward a maze of concrete blocks." }, { t = 6.6, text = "He straightens his tie." }, { t = 14.8, text = "He squeezes between the blocks." } },
  -- Steam (fx_steamFoundrySmallEmitter, steam blast 0.0, Bigby reactsToSteamAbove 0.15).
  ["env_foundry_trigger_dialog_castssteam_1"] = { { t = 0.0, text = "A jet of steam bursts above Bigby, who flinches." } },
  -- Stealth attacks (before the creature is seen): claws 0.93-1.02, slice 2.1, leaps onto a beam 1.92; thrice: three
  -- slashes from 1.32 (slice 2.6).
  ["env_foundry_timer_labyrinthsurpriseattackonce_1"] = { { t = 1.0, text = "A creature claws him!" }, { t = 2.0, text = "It darts onto a beam." } },
  ["env_foundry_timer_labyrinthsurpriseattackthrice_1"] = { { t = 1.2, text = "Three claw slashes!" } },
  -- LOOK (brief): Mary's creature form, first calm shot of agent BloodyMary in this path: Bigby startled 6.6,
  -- BloodyMary walks 7.7, head shake 8.2; Bigby's lines end 5.71, Mary's "Salut Bigby." 17.93.
  ["env_foundry_timer_discoverbloodymarylabyrinth_1"] = { { t = 7.5, text = "Mary steps forward: pallid skin, blood running from her eyes, glass shards stuck in her body, red clawed hands." } },
  -- defend: she attacks 0.0; use_ (Bigby punch effort 0.3, swing 0.7, Bigby: action_bloodyMaryMonsterClawsBigby 0.42, slice 1.4); fail: claws his head.
  ["env_foundry_timer_defendbloodymarylabyrinth_1"] = { { t = 0.0, text = "She attacks!" } },
  ["env_foundry_use_bloodymarylabyrinth2_1"] = { { t = 0.3, text = "He strikes, she claws him!" } },
  ["env_foundry_fail_defendbloodymarylabyrinth_1"] = { { t = 0.0, text = "She claws his head!" } },
  -- attack: they circle 0.97; on timeout she kicks his head 7.41 (impact 8.1). use_: Bigby lunges at nothing 0.0, she
  -- jumps up 0.0 and kicks from above 0.81 (impact 1.5); her line 0.56-1.75.
  ["env_foundry_timer_attackbloodymarylabyrinth_1"] = { { t = 0.9, text = "They circle each other!" }, { t = 7.3, text = "A kick to the head!" } },
  ["env_foundry_use_bloodymarylabyrinth2_2"] = { { t = 0.0, text = "Bigby lunges, she leaps!" }, { t = 1.8, text = "A kick from above!" } },
  -- dodge: she tears off a pipe (metal bend 0.0, smash 0.3, steam 1.1) and swings it (2.0); fail: the pipe hits him.
  ["env_foundry_timer_dodgebloodymarylabyrinth_1"] = { { t = 0.0, text = "She tears off a pipe!" }, { t = 1.8, text = "She swings it at Bigby!" } },
  ["env_foundry_fail_dodgebloodymarylabyrinth_1"] = { { t = 0.0, text = "The pipe hits him!" } },
  -- choke: she leaps on his back 0.0; he slams her against a generator 7.31 (grate 7.9), they fall off the edge 8.25.
  ["env_foundry_timer_bloodymarychokelabyrinth_1"] = { { t = 0.0, text = "She jumps on his back!" }, { t = 7.2, text = "Bigby slams her into a generator; they tumble over the edge!" } },
  --
  -- ===== The hunt, generator path (use_labyrinthStation_2 then use_generatorStation_1). Ladder 0.62, BloodyMary
  -- molly_run 5.94-6.68, narrow pipes 16.05.
  ["env_foundry_use_generatorstation_1"] = { { t = 0.5, text = "Bigby climbs a ladder." }, { t = 5.8, text = "A figure runs past." }, { t = 15.9, text = "He enters a narrow passage along some pipes." } },
  -- Steam below (reactsToSteamBelow 0.0 / 0.15, steam blast 0.0).
  ["env_foundry_trigger_dialog_pipessteam_1"] = { { t = 0.0, text = "A jet of steam bursts under his feet; Bigby flinches." } },
  ["env_foundry_trigger_dialog_pipessteam2_1"] = { { t = 0.0, text = "A jet of steam bursts under his feet; Bigby flinches." } },
  -- Stealth attacks: claws head 2.32 (slice 3.3), onto a beam 3.25; thrice: slashes from 0.27, claws 1.12 (slice 2.3).
  ["env_foundry_timer_generatorsurpriseattackonce_1"] = { { t = 2.2, text = "A creature claws him!" }, { t = 3.3, text = "It darts onto a beam." } },
  ["env_foundry_timer_generatorsurpriseattackthrice_1"] = { { t = 1.0, text = "Three claw slashes!" } },
  -- LOOK (brief), this path: BloodyMary stands up and walks 3.4-5.6 (head shake 4.47); Bigby's lines end 4.95.
  ["env_foundry_timer_discoverbloodymarygenerator_1"] = { { t = 5.0, text = "Mary steps forward: pallid skin, blood running from her eyes, glass shards stuck in her body, red clawed hands." } },
  -- defend (Mary shrieks 0.0); use_ (Bigby punch effort 0.0, swing 0.3, claws Bigby 0.0, slice 1.0); fail (claws his head).
  ["env_foundry_timer_defendbloodymarygenerator_1"] = { { t = 0.0, text = "She attacks, shrieking!" } },
  ["env_foundry_use_bloodymarygenerator1_1"] = { { t = 0.0, text = "He strikes, she claws him!" } },
  ["env_foundry_fail_defendbloodymarygenerator_1"] = { { t = 0.0, text = "She claws his head!" } },
  -- attack: circling 0.01; timeout kick 6.82 (impact 7.4). use_: lunge 0.18, she jumps up 0.25, kicks from above 1.2.
  ["env_foundry_timer_attackbloodymarygenerator_1"] = { { t = 0.1, text = "They circle each other!" }, { t = 6.7, text = "A kick to the head!" } },
  ["env_foundry_use_bloodymarygenerator2_1"] = { { t = 0.1, text = "Bigby lunges, she leaps!" }, { t = 1.1, text = "A kick from above!" } },
  ["env_foundry_timer_dodgebloodymarygenerator_1"] = { { t = 0.0, text = "She tears off a pipe!" }, { t = 1.8, text = "She swings it at Bigby!" } },
  ["env_foundry_fail_dodgebloodymaryswinggenerator_1"] = { { t = 0.0, text = "The pipe hits him!" } },
  -- choke: leap on his back 0.0; slam against the generator 11.10 (11.7), fall off the edge 12.67; laugh 8.87-11.10.
  ["env_foundry_timer_bloodymarychokegenerator_1"] = { { t = 0.0, text = "She jumps on his back!" }, { t = 11.0, text = "Bigby slams her into a generator; they tumble over the edge!" } },
  --
  -- ===== Bigby as a werewolf (agent BigbyWere), many Marys (BloodyMary2-7 walk and climb over the rails from 23.3).
  -- Gets up 3.74 (growl 3.8), touches his chest 10.48, roars 10.86; BloodyMary walks behind him 14.9, he turns 17.16.
  ["env_foundry_cs_bloodymaryvanishesagain_1"] = { { t = 3.6, text = "Bigby gets up, now a werewolf." }, { t = 10.4, text = "He puts a hand to his chest and roars." }, { t = 14.8, text = "Mary moves up behind him." }, { t = 25.9, text = "Other identical Marys appear on all sides and climb over the railings." } },
  -- Choose a target (several BloodyMary agents close in); hit one (bigbyWereHitsBloodyMaryMonster 0.51, punch 1.2) or
  -- be clawed (claws head 0.0, slice 0.2).
  ["env_foundry_timer_choosemultiplebloodymarys_1"] = { { t = 0.0, text = "They close in from all sides!" } },
  ["env_foundry_use_bloodymarypitfirst_1"] = { { t = 0.4, text = "He hits one!" } },
  ["env_foundry_fail_choosemultiplbloodymarys_1"] = { { t = 0.0, text = "A Mary claws his head!" } },
  -- Montage (sub-chore env_foundry_timer_fightMultipleBloodyMarysMontage_1_2, paused and moved by
  -- GameDialog_TransitionToTime on each successful attack): only one part at the start.
  ["fightmultiplebloodymarysmontage"] = { { t = 0.0, text = "The Marys attack him from all sides!" } },
  -- Struggle: Marys pin him down and slash (idle pinning / mauling, slashes 0.0-7.45; the mauling motion is borrowed
  -- idle_jerseyDevilMaulsWoodsmanOnGround). Fail = Death().
  ["env_foundry_timer_transformationdirewolf_1"] = { { t = 0.0, text = "They slash him on the ground!" }, { t = 4.9, text = "An eye opens, a paw slams down!" } },
  ["env_foundry_fail_transformationdirewolf_1"] = { { t = 0.0, text = "They keep tearing at him." } },
  -- LOOK (brief): Bigby's full wolf form (agent WolfBigby), after the struggle: sk35_action_wolfBigbyReveal -0.80-2.20,
  -- a Mary knocked back 0.0, the others look up; roars 0.0 and 1.41.
  ["env_foundry_timer_transformationdirewolf_2"] = { { t = 0.0, text = "Bigby becomes a wolf with shaggy black fur and glowing orange eyes!" } },
  --
  -- ===== The wolf fight. Marys clinging to his arm and neck (pick one); torn off and shattered like glass
  -- (WallShatter 3.09, glass 3.3 / bite 0.5, BiteShatter 2.84, glass 3.2).
  ["env_foundry_timer_pickoffclingingbloodymarys_1"] = { { t = 0.0, text = "Marys cling to him!" } },
  ["env_foundry_use_clingingbloodymaryarm_1"] = { { t = 0.0, text = "He tears the one off his arm!" }, { t = 3.0, text = "Thrown against a wall, she shatters!" } },
  ["env_foundry_use_clingingbloodymaryneck_1"] = { { t = 0.0, text = "He tears the one off his neck!" }, { t = 2.7, text = "One bite, and she shatters like glass!" } },
  -- Rodeo: a Mary jumps on him 0.0; he falls back on her 0.0 (crash 0.7).
  ["env_foundry_timer_rollbackrodeobloodymary_1"] = { { t = 0.0, text = "A Mary jumps on him!" } },
  ["env_foundry_use_rodeobloodymary_1"] = { { t = 0.0, text = "He rolls onto his back and crushes her!" } },
  -- Rebar: stabsWolfBigbyWithRebar 0.0 (crunch 2.7), he pins her 2.78; bites her 0.0, she shatters 1.04 (glass 1.1).
  ["env_foundry_timer_trapbloodymaryspears_1"] = { { t = 0.0, text = "A Mary strikes him with an iron bar!" }, { t = 2.7, text = "He pins her down!" } },
  ["env_foundry_use_ripheadofftrappedbloodymary_1"] = { { t = 0.0, text = "He bites her!" }, { t = 1.0, text = "She breaks into pieces!" } },
  -- The one on the generator: slash and jump 0.0; chase and bite attempts (0.95 / 0.0 / 0.0 and 1.14); the pipe
  -- jammed in his jaws 2.32, struggle 4.77, breaks it and bites 7.55, glass smash 10.9.
  ["env_foundry_timer_cornerhidingbloodymary_2"] = { { t = 0.0, text = "A Mary claws him and jumps onto a generator!" } },
  ["env_foundry_timer_cornerhidingbloodymary_1"] = { { t = 0.8, text = "He tries to bite her!" } },
  ["env_foundry_timer_bitehidingbloodymaryfirst_1"] = { { t = 0.0, text = "He misses her!" } },
  ["env_foundry_timer_bitehidingbloodymaryfirst_2"] = { { t = 0.0, text = "She dodges again!" } },
  ["env_foundry_timer_bitehidingbloodymarysecond_1"] = { { t = 2.2, text = "She jams a pipe into his jaws!" }, { t = 7.4, text = "He breaks the pipe and bites her!" }, { t = 10.7, text = "She shatters!" } },
  -- Paw swipes: he roars, more Marys run in (use_pawSwipe1_1 0.0); swats (right 0.0, crunch 0.4 / left 0.0); fail:
  -- a Mary claws him and jumps away (slash 0.2).
  ["env_foundry_use_pawswipebloodymary1_1"] = { { t = 0.0, text = "Marys rush in from all sides!" } },
  ["env_foundry_timer_pawswipebloodymaryfirst_1"] = { { t = 0.0, text = "A paw swipe!" } },
  ["env_foundry_timer_pawswipebloodymary2_1"] = { { t = 0.0, text = "Another Mary attacks!" } },
  ["env_foundry_timer_pawswipebloodymarysecond_1"] = { { t = 0.0, text = "Another paw swipe!" } },
  ["env_foundry_fail_pawswipebloodymary_1"] = { { t = 0.0, text = "A Mary claws him!" } },
  -- Huff and puff: Marys climb over the rails toward him; the scrubbed struggle (readyToBlowDown 0.0, breath 0.0);
  -- the blow (blowsDown 0.0, wind 0.4, Marys and barrels blown away from 0.55 / 3.19, wall shatters 10.77-12.26).
  ["env_foundry_timer_huffandpuff_1"] = { { t = 0.0, text = "The Marys surround him!" } },
  ["env_foundry_chorescrubber_huffandpuff_1"] = { { t = 0.0, text = "Bigby takes a deep breath!" } },
  ["env_foundry_cs_huffandpuffbloodymarys_1"] = { { t = 0.3, text = "Bigby blows a gust that sweeps away the Marys and some barrels!" }, { t = 10.7, text = "Thrown against the walls, they shatter." } },
  -- The last Mary: leaps up 1.98, wolf paces 3.44, pulls a glass shard from her head 9.48 (bone sounds 9.9-10.7),
  -- wolf jumps up 18.08 / she leaps from the beam 18.73.
  ["env_foundry_timer_finalbloodymaryattacks_1"] = { { t = 1.9, text = "The last Mary leaps onto a platform. Bigby paces." }, { t = 9.4, text = "She pulls a glass shard out of her skull." }, { t = 18.0, text = "They leap at each other!" } },
  -- Grabs her 0.0, kills 1.76; she cracks 2.86 (glass 3.9), crushed 6.47 (crash and glass 7.3), roar 7.28.
  ["env_foundry_cs_finalbloodymarydestroyed_2"] = { { t = 0.0, text = "Bigby catches her!" } },
  ["env_foundry_cs_finalbloodymarydestroyed_3"] = { { t = 2.8, text = "Mary cracks like glass." }, { t = 7.2, text = "Bigby crushes her: she shatters. He roars." } },
  -- Back to his human form: agent Bigby lying on his stomach 7.02, gets up 8.41-15.45, panting 7.47; steps 21.13.
  ["env_foundry_cs_finalbloodymarydestroyed_1"] = { { t = 7.0, text = "Bigby, human again, lies face down. He struggles to his feet, panting." }, { t = 21.0, text = "He starts walking." } },
  --
  -- env_foundryOffice: the office at the foundry with the Crooked Man (act II, "Foundry - Office"). Order from the graph
  -- (scratch_foundry\graph_office.txt): cs_confrontCrookedMan_1, timer_grabCrookedMan_1 (use_crookedMan_1 if Bigby
  -- lunges), crookedTalk_1 + choices (crookedTalkStanding_8 on screen), crookedTalk_7 + choices (_13 on screen, _15
  -- after), killThreat_1 + choices (_7 on screen, then _8 or _9), crookedChoice_3 + choices (_8 on screen),
  -- crookedChoice_15 + choices (2_2 on screen): 2_5 -> timer/use_grabGunArrest -> choices (lastWord_1 on screen)
  -- [Le menotter] / [Le frapper] (lastWord_2) -> bringToSnow_1; or 2_6 -> timer_grabGunAttack_1 (fail = death) ->
  -- use_grabGun_1 -> crookedChoice2_1 + choices (crookedChoice3_1 on screen) [Le tuer maintenant] (crookedChoice2_3 ->
  -- timer_chokeCrookedMan_1 -> _2 killed or _3 spared -> bringToSnow_1) / [Le ramener à Blanche] (crookedChoice3_2 ->
  -- bringToSnow_1).
  -- Door 0.0 (sound 1.04), the Crooked Man hands behind his back 0.12, Bigby holds his side 5.39, walks in 6.07;
  -- lines 10.27-17.11; the Crooked Man draws a revolver (obj_gunRevolverBloodyMary_CrookedMan) 16.07.
  ["env_foundryoffice_cs_confrontcrookedman_1"] = { { t = 0.0, text = "Bigby opens an office door: the Crooked Man stands inside, hands behind his back." }, { t = 5.3, text = "Bigby walks in, holding his side." }, { t = 16.0, text = "The Crooked Man draws a revolver." } },
  -- Bigby lunges (toChargeRun 0.0): warning shot (firesGunWarningShot 0.0, shot 0.4), steps back 1.4; line 1.56-3.18.
  ["env_foundryoffice_use_crookedman_1"] = { { t = 0.0, text = "The Crooked Man fires a warning shot!" }, { t = 3.2, text = "Bigby backs off." } },
  -- Silent answers: Bigby steps forward 0.0 / 0.9, the Crooked Man backs off with the gun 0.4 / 1.8.
  ["env_foundryoffice_cs_crookedtalk_5"] = { { t = 0.0, text = "Bigby steps forward without a word; the Crooked Man backs away, gun raised." } },
  ["env_foundryoffice_cs_crookedtalk_11"] = { { t = 0.8, text = "Bigby steps forward without a word; the Crooked Man backs away." } },
  -- crookedTalk_7: arms crossed 0.5 (gap 2.36-3.42). crookedTalk_15: back to the wall 7.2 (gap 6.95-7.78).
  ["env_foundryoffice_cs_crookedtalk_7"] = { { t = 2.4, text = "Bigby crosses his arms." } },
  ["env_foundryoffice_cs_crookedtalk_15"] = { { t = 7.0, text = "The Crooked Man leans back against the wall." } },
  -- "Tu n'iras nulle part": he cocks the gun 3.3 (sound 3.9), between the lines (3.69-4.79).
  ["env_foundryoffice_cs_crookedchoice2_6"] = { { t = 3.7, text = "The Crooked Man cocks his revolver." } },
  -- Gun grabbed: smacks it away 0.0, the shot goes off 0.35 (ricochet, plaster), pins him to the wall 0.87 (0.93).
  ["env_foundryoffice_use_grabgun_1"] = { { t = 0.0, text = "Bigby knocks the gun aside, and it goes off!" }, { t = 0.8, text = "He pins the Crooked Man to the wall!" } },
  -- Too slow: shot 0.2 (0.4, blood 0.5), body fall 1.7, "Aah !" 0.47-3.22; Death().
  ["env_foundryoffice_fail_grabgunattack_1"] = { { t = 0.0, text = "The Crooked Man fires!" }, { t = 3.3, text = "Bigby collapses." } },
  -- [Le tuer maintenant]: lets go 0.0, slams him against the wall again 0.51 (throw 0.71, metal thud 1.07).
  ["env_foundryoffice_cs_crookedchoice2_3"] = { { t = 0.4, text = "Bigby slams him against the wall." } },
  -- [Le ramener à Blanche]: lets him go from the wall 0.0.
  ["env_foundryoffice_cs_crookedchoice3_2"] = { { t = 0.0, text = "Bigby lets him go." } },
  -- Choking (button mash): pinned 0.0, Bigby's line 1.52; the Crooked Man grabs at Bigby 4.7 (gap 3.87-5.60).
  ["env_foundryoffice_timer_chokecrookedman_1"] = { { t = 0.0, text = "Bigby chokes him against the wall!" }, { t = 4.6, text = "The Crooked Man clutches at him." } },
  -- Killed ("2Foundry - Killed Crooked Man"): crookedManDies 4.75 (crunch and squelch sounds 1.5-8.3), body falls
  -- 10.95, Bigby picks up the corpse 14.19, carries it 18.85, turns to walk 24.41.
  ["env_foundryoffice_timer_chokecrookedman_2"] = { { t = 4.6, text = "Bigby crushes his throat. The Crooked Man dies." }, { t = 10.8, text = "The body drops to the floor." }, { t = 14.1, text = "Bigby picks up the corpse." }, { t = 24.3, text = "He carries it away." } },
  -- Spared: releases him 0.0 (body 1.5).
  ["env_foundryoffice_timer_chokecrookedman_3"] = { { t = 0.0, text = "Bigby lets go; the Crooked Man collapses." } },
  -- "Ok, allons-y" path: Bigby rips the gun away 0.0 (gun handling 0.58).
  ["env_foundryoffice_use_grabgunarrest_1"] = { { t = 0.0, text = "Bigby wrenches the revolver from him!" } },
  -- [Le frapper] ("2Foundry - Punched Crooked Man"): punch 0.52 (1.75), he doubles over 4.3.
  ["env_foundryoffice_cs_crookedmanlastword_2"] = { { t = 0.5, text = "Bigby punches the Crooked Man, who doubles over." } },
  -- Arrest: cuffs 1.7 (gap 1.47-2.38, handcuff sounds 5.5-6.3); walks him out 11.1 (lines end 9.79).
  ["env_foundryoffice_cs_bringtosnow_1"] = { { t = 1.5, text = "Bigby handcuffs him." }, { t = 9.9, text = "He leads him away in handcuffs." } },
  -- env_witchingWellTrial (episode 5, act III), PART A: the trial at le Puits Enchanté, chore families
  -- cs_enterAlive, cs_enterDead, cs_snowTalk, cs_crookedCharges, cs_crookedReasons, cs_crookedWork,
  -- cs_greenleafAlive, cs_greenleafDead, cs_burdenOfProof. Written 2026-11-16 (group trial_a) from
  -- extracted\ad\worklists\105\env_witchingWellTrial_A.txt, the Fables105 rows of choretimes.tsv, the voice rows
  -- (unnamed 0x... resources on the speakers) and trial_graph.txt / trial_order.txt.
  -- Versions: WitchingWell.lua and the Cutscenes start (Conditional 944d04) play the Alive dialog (enterAlive_4,
  -- then crookedCharges, crookedReasons, crookedWork, greenleafAlive, burdenOfProof) or the Dead one (enterDead_15,
  -- then snowTalk, later greenleafDead) when "2Foundry - Killed Crooked Man" is true. Laurent (CakePrince) is hidden
  -- by WitchingWell.lua unless "Fables101 - Lawrence Alive": he is never named in a shared chore (rule 13).
  -- Choices: the exchange the graph puts as a Choices node's "next" (enterAlive_1, _2, _3, crookedCharges_1, _2,
  -- _3, ...) plays WHILE the choices are on screen (proven on episode 4: wolfaccess.log 2026-11-16 10:37:57,
  -- env_CrookedManLair_cs_enterCourtyard_8, the "next" of Choices 2395b0, began with "CHOICES shown"); none of
  -- them got a description (nothing telling, or already said just before). No looks given (brief).
  --
  -- ALIVE. Arrival (enterAlive_4): fade-in 0.73-2.38 s, crowd voices (NV_beast/gren/holly wild lines) 1.4-7.7 s,
  -- first line 8.01 s. Agents animated: Snow, Bluebeard, Greenleaf, Beast, Beauty, Gren, Holly, Butcher (faces,
  -- weight shifts); Nerissa hidden; CakePrince only when alive (left unnamed). The Crooked Man walks in cuffed
  -- (walk_bigbyWithCrookedmanCuffed, obj_handcuffsCrookedMan_crookedMan) 9.44 s, Bigby 11.19 s; Gren spits
  -- (porgieSitA_spits) 17.82 s, voice "[spits]" 17.83 s (the mod skips that subtitle), "Enfoiré" 18.46 s; Snow
  -- touches Bigby's hurt arm (action_snowTouchesBigbyHurtArm) 20.01 s, gap 19.68-23.27 s, "Tout va bien ?" 23.27 s.
  ["env_witchingwelltrial_cs_enteralive_4"] = { { t = 1.0, text = "At the Witching Well, a small crowd waits and talks, among them Snow, Bluebeard, Greenleaf, Beast and Beauty, Gren, Holly and the Butcher." }, { t = 9.3, text = "Bigby arrives with the Crooked Man, who is in handcuffs." }, { t = 17.7, text = "Gren spits." }, { t = 19.9, text = "Snow touches Bigby's hurt arm." } },
  -- Answer 2 "Quoi ? N'ai-je pas l'air en forme ?" (0.12 s): idle_bigbyStandArmsOut 0.21-2.88 s.
  ["env_witchingwelltrial_cs_enteralive_6"] = { { t = 0.1, text = "Bigby spreads his arms." } },
  -- Holly ends a walk 10.67 s (hollyWalk_toStandA, walkStopTurnRight90 12.25 s), Gren 11.59 s (kennyWalk_toStandA),
  -- in the gap between Snow (ends 10.68 s) and Gren's "Il était temps que tu te pointes" (12.60 s).
  ["env_witchingwelltrial_cs_enteralive_9"] = { { t = 10.5, text = "Holly and Gren come closer." } },
  -- Snow holds papers from 14.72 s (idle_snowHoldsPapers; obj_paperNotesSnow / obj_paperNotesSnow_snow), then reads
  -- the charge (16.47 s). Picture: Fables105 obj_paperNotesSnow_detail (white strokes on alpha, drawn on grey): lines
  -- of scribbled handwriting, no readable word, so nothing to sum up. Gap 15.10-16.47 s.
  ["env_witchingwelltrial_cs_enteralive_12"] = { { t = 14.6, text = "Snow looks over handwritten notes." } },
  -- Charges, PostChoice exchange (50 s): Snow's speech ends 37.56 s; Bigby uncuffs the Crooked Man
  -- (action_bigbyUncuffsCrookedMan on both 38.76 s, fol_handcuff_unlock 39.76, 40.04, 41.31 s, the Crooked Man
  -- action_leeRemovesCuffs_segment5 39.77 s); Holly "C'est ridicule" 41.28-42.76 s; Bigby steps back
  -- (bigby_coupleStepsBack) 43.13 and 46.78 s; Snow "Tu as la parole" (voice row 47.62 s).
  ["env_witchingwelltrial_cs_crookedcharges_19"] = { { t = 38.6, text = "Bigby unlocks the Crooked Man's handcuffs." }, { t = 43.0, text = "Bigby takes a few steps back." } },
  -- The Crooked Man, uncuffed, paces while he speaks (idle_bigbyHandsOnHipsPace 0.06-18.28 and 19.79-32.65 s);
  -- said in the first gap between his lines (6.12-7.14 s).
  ["env_witchingwelltrial_cs_crookedreasons_3"] = { { t = 6.1, text = "The Crooked Man paces." } },
  -- After the last Greenleaf choice (PostChoice): Beast starts walking 1.28 s (bigbyStandA_toWalk, bigby_walk
  -- 2.26 s), turns 180 degrees 2.89 s (gerry_turnLeft180), then "Ils ont raison." 3.51 s.
  ["env_witchingwelltrial_cs_greenleafalive_27"] = { { t = 1.2, text = "Beast takes a few steps, then turns around." } },
  -- Burden of proof: no line before 8.65 s; the Crooked Man claps (bluebeardStandA_sarcasticClap 5.90 s,
  -- hand_clapping 7.20, 8.62, 9.86 s), then "Bien, très bien...".
  ["env_witchingwelltrial_cs_burdenofproof_14"] = { { t = 7.0, text = "The Crooked Man claps slowly." } },
  -- Answer 3 "Et si tu la fermais" (0-3.17 s): action_snowPutsHandOnBigbyShoulder 2.92-6.42 s, "Ça va aller" 3.99 s.
  ["env_witchingwelltrial_cs_burdenofproof_23"] = { { t = 2.9, text = "Snow puts her hand on Bigby's shoulder." } },
  --
  -- DEAD. Arrival (enterDead_15, 49.9 s): fade-in 0-3.49 s, crowd voices 2.0-7.0 s, Snow speaks 7.28-15.83 s.
  -- Bigby carries the body in (walk_bigbyCarryCrookedManCorpse, Bigby 14.28 s, CrookedMan 17.42 s, chained to
  -- 43.36 s); no line 15.83-31.90 s; Gren turns 180 degrees 20.35 s, Holly 135 degrees 21.60 s (and CakePrince
  -- 22.27 s when alive, not named); Bluebeard, Gren, Holly and Snow step back 38.29 s (coupleStepsBack,
  -- threeStepsBack, kennyWalkBack), gap 37.80-39.82 s; Bigby puts the body down (action_bigbyPutsCrookedManCorpseDown
  -- 44.01 s, fol_bodyfall_dirt 45.49 s), gap 43.76-47.77 s. The wounds are left to the lines ("Regardez son cou !").
  ["env_witchingwelltrial_cs_enterdead_15"] = { { t = 0.5, text = "At the Witching Well, a small crowd waits and talks, among them Snow, Bluebeard, Greenleaf, Beast and Beauty, Gren, Holly and the Butcher." }, { t = 14.2, text = "Bigby arrives, carrying the Crooked Man's corpse." }, { t = 20.3, text = "Gren and Holly turn as he passes." }, { t = 38.2, text = "Snow, Bluebeard, Gren and Holly step back." }, { t = 43.9, text = "Bigby sets the corpse down." } },
  -- Snow talk: after Snow's "Ça n'a rien à voir avec la justice !" (ends 9.41 s), the dedicated
  -- env_witchingWellTrial_snowTalk_snowLooksAtBigby 9.67 s, before "Tu le sais très bien." (10.31 s).
  ["env_witchingwelltrial_cs_snowtalk_7"] = { { t = 9.5, text = "Snow looks at Bigby." } },
  -- Greenleaf: "Je préférais encore Crane." 17.47-19.41 s, Snow billy_startledTake 19.68 s, Holly 20.77 s.
  ["env_witchingwelltrial_cs_greenleafdead_14"] = { { t = 19.6, text = "Snow gives a start." } },
  -- env_witchingWellTrial (episode 5, act III), PART B: the end of the trial at le Puits Enchanté, chore families
  -- cs_bigbyViolence, cs_chaosBeat, cs_nerissaArrives, cs_lastChance, cs_bigChoice, timer_*, use_crookedManHead,
  -- cs_letsTryAgain, cs_ripHeadOff, cs_throwCrookedManInWell (Alive) and cs_snowLecturesYou, cs_cantProtectYou,
  -- cs_justification, cs_crowdArgues, cs_nerissaEnters, cs_afterApology, cs_throwBodyInWell (Dead). Written 2026-11-16
  -- (group trial_b) from extracted\ad\worklists\105\env_witchingWellTrial_B.txt, linetimes\105\env_witchingWellTrial_B.txt,
  -- the Fables105 rows of choretimes.tsv (sub-chores read for who moves), trial_graph.txt / trial_order.txt and the
  -- dialog's own node names and choice texts (scratch_trial_b\choicetext\choicetext.cs, scratch_trial_b\choices.txt).
  -- Versions: WitchingWell.lua preloads the Alive families in kPreLoadListAlive and the Dead ones in kPreLoadListDead;
  -- no chore below is shared by the two versions. No looks given (brief). No object shot or document in part B.
  -- The exchanges played WHILE choices are on screen (the Choices node's "next": bigbyViolence_1, _2, chaosBeat_1,
  -- nerissaArrives_1, _2, _4, lastChance_1, _2, bigChoice_1, letstryagain_1, snowLecturesYou_8a, cantProtectYou_11,
  -- justification_6, crowdArgues_20, afterApology_10) got no description. adv_ and bg_ chores are not dialog exchanges.
  --
  -- ALIVE. After Nerissa's testimony (cs_lastChance): Bigby walks 8.72 s and cuffs the Crooked Man again
  -- (action_bigbyCuffsCrookedMan 9.72-16.81 s on both, fol_handcuff_unlock 12.28 and 15.23 s); he had uncuffed him in
  -- crookedCharges_19 (part A). Said after Beast's "Donc c'est réglé" (8.21 s), before Butcher (9.51 s).
  ["env_witchingwelltrial_cs_lastchance_14"] = { { t = 8.6, text = "Bigby steps up and handcuffs the Crooked Man again." } },
  -- Nerissa runs in (snowRun_toStandA 0.97 s, move_nimaJog 1.68 s, breath 1.64 and 9.12 s, move_nimaWalk 3.84-10.97 s),
  -- "Bigby ! Mlle Neige !" 0.97 s; the Crooked Man: "récupérer ton souffle" (10.92 s).
  ["env_witchingwelltrial_cs_nerissaarrives_5"] = { { t = 0.8, text = "Nerissa runs in, out of breath, and comes closer." } },
  -- The Crooked Man walks to her 5.86-11.48 s ("Ma chère..." 6.03 s); "Oh, la ferme !" 7.07-7.88 s; Nerissa steps
  -- forward 7.69 s (bigby_coupleStepsForward, two more steps 11.48 s) while he steps back 7.69 s (billy_coupleStepsBack);
  -- Nerissa grabs her ribbon (action_vivianGrabsHerRibbon 16.87 s) just before "à cause de ces satanés rubans" (17.49 s).
  ["env_witchingwelltrial_cs_nerissaarrives_10"] = { { t = 5.8, text = "The Crooked Man walks up to her." }, { t = 7.6, text = "She advances on him; he backs away." }, { t = 16.8, text = "She grabs the ribbon tied around her neck." } },
  -- The Crooked Man cowers (idle_craneStandCowers from 0.0 s) and steps back 2.69 s as Nerissa steps forward 2.40 s.
  ["env_witchingwelltrial_cs_nerissaarrives_21"] = { { t = 2.4, text = "The Crooked Man cowers and backs away from Nerissa." } },
  -- Big choice (node cs_bigChoice, Choices 2d000d, timer 12 s): "[Lui arracher la tête]", "[Le jeter dans le Puits]",
  -- "[L'enfermer]" all play bigChoice_2 ("Tout le monde... je...", Bigby turns 1.47 s: left out), then the PostChoice
  -- bigChoice_5: the Crooked Man throws his cuffed hands over Bigby's head (action_crookedManPutsCuffsAroundBigbyNeck
  -- 0.0-2.0 s on him, Bigby and the handcuffs), Bigby_NV_being_choked from 1.25 s; the button-mash timer follows.
  ["env_witchingwelltrial_cs_bigchoice_5"] = "The Crooked Man chokes Bigby with his handcuffs!",
  -- timer_crookedChoke (button mash, rate 5, decay 0.4): choke idle on both, chain sounds 0.61, 1.49, 2.71 s, both
  -- "[physical exertion]".
  ["env_witchingwelltrial_timer_crookedchoke_1"] = "Bigby struggles!",
  -- timer_punishCrookedMan: action_bigbyBreaksFreeOfCuffs 0.0-2.17 s (the handcuffs swap to two broken halves,
  -- fol_handcuff_unlock3 and metal_tinker 0.48-0.62 s), the Crooked Man hits stone (Fol_bodyHitsRock 1.11 s) and is
  -- held over the well (idle_bigbyHoldsCrookedManOverWell 1.06 s, Bigby 1.92 s). His head is selectable meanwhile.
  ["env_witchingwelltrial_timer_punishcrookedman_1"] = { { t = 0.3, text = "Bigby breaks the chain!" }, { t = 1.0, text = "He holds the Crooked Man over the well." } },
  -- use_crookedManHead (obj_wellCrookedManHeadLogical): punch -0.16 s, imp_fight_heavy_hit_crunch 0.38 s, "Argh !" 0.43 s.
  ["env_witchingwelltrial_use_crookedmanhead_1"] = "Bigby hits the Crooked Man in the head.",
  -- Node cs_letsTryAgain: the Crooked Man still held over the well; Snow, Gren, Nerissa, Butcher, Beast and Beauty end
  -- short walks 0.0-2.82 s (walk_toStandA) during his line (0-5.18 s). The second choice follows (same three texts).
  ["env_witchingwelltrial_cs_letstryagain_2"] = { { t = 1.8, text = "Snow and several others come closer." } },
  -- "[L'enfermer]": Bigby grabs him by the collar (action_bigbyGrabsCraneByCollar 1.18-3.61 s, borrowed), the hold
  -- over the well ends, fol_bodyfall_dirt 3.60 s, Bigby steps back 4.15 s, then speaks to Greenleaf 7.14 s. The Crooked
  -- Man slumps again 11.99 s (action_crawfordDocFallsToGround, borrowed): left out, under three overlapping lines.
  ["env_witchingwelltrial_cs_letstryagain_7"] = { { t = 1.1, text = "Bigby pulls the Crooked Man away from the well and throws him to the ground, then steps back." } },
  -- Hidden default (no answer in 12 s): action_bigbyDropsCrookedManDownWell 1.91 s, "Ouf !" 2.62 s, falling cry 3.63 s.
  ["env_witchingwelltrial_cs_letstryagain_8"] = { { t = 1.8, text = "Bigby lets go of the Crooked Man, who falls into the well." } },
  -- "[Lui arracher la tête]" (node timer_ripHeadOff): Bigby's "Non. Aucune chance." 0-1.64 s; transition from the hold
  -- to the head-ripping grip (0.0-5.0 s), fol_bodyfall_dirt 0.76 s and the Crooked Man's impact cry 0.81 s, hands
  -- grab 2.38 and 2.83 s, rip grip 3.25 s. Short parts: the button-mash struggle follows.
  ["env_witchingwelltrial_timer_ripheadoff_1"] = { { t = 0.6, text = "Bigby pins the Crooked Man to the ground." }, { t = 2.3, text = "He grabs his head." } },
  -- Node timer_ripHeadOffChore (chore scrubber, moved by the button mash): idle_bigbyRipCrookedManHeadOff, the Crooked
  -- Man's screams, Bigby panting.
  ["env_witchingwelltrial_chorescrubber_ripheadoff_1"] = "He pulls with all his strength!",
  -- Node cs_ripHeadOff: action_bigbyRipCrookedManHeadOff 0.0 s (the three obj_headCrookedman objects), bone_crunch 0.10 s,
  -- head_falls_off 0.22 s; Beast takes Beauty in his arms (action_beastComfortsBeauty 0.70 s); "Oh mon Dieu !" 1.29 s.
  -- Left out: a falling whoosh 11.26 s and Bigby's drop motion 13.22 s (what goes into the well is not provable).
  ["env_witchingwelltrial_cs_ripheadoff_1"] = { { t = 0.0, text = "Bigby rips off the Crooked Man's head." }, { t = 0.7, text = "Beast takes Beauty in his arms." } },
  -- "[Le jeter dans le Puits]": close-up of the well (CloseUp_Enter cam_closeUp_well), then node use_witchingWell
  -- (the well hotspot): Bigby's voice 0-1.64 s, action_bigbyDropsCrookedManDownWell 1.91 s, "Ouf !" 2.64 s.
  ["env_witchingwelltrial_cs_throwcrookedmaninwell_1"] = { { t = 1.8, text = "Bigby lets go of the Crooked Man, who falls into the well." } },
  -- After every ending but "[L'enfermer]": Holly joins her hands (snowStandA_toHandsTogether 3.93 s) with
  -- "Pour Lily. Et Espoir." (3.93 s); fade-out 18.49 s.
  ["env_witchingwelltrial_cs_throwcrookedmaninwell_2"] = { { t = 3.8, text = "Holly clasps her hands." } },
  --
  -- DEAD. Answer "Je ne suis pas un meurtrier." then Greenleaf's question: Bigby "Ce n'est pas..." 5.58 s,
  -- sk55_action_snowStopsBigby 5.58-6.98 s (Snow and Bigby), "Bigby, non." 6.13 s.
  ["env_witchingwelltrial_cs_justification_4"] = { { t = 5.4, text = "Snow holds Bigby back." } },
  -- "[Grogne]": big_creature_growl and Wolf_out_lion 0.0 s, camera shake 0.33 s, Bigby's fight-stance blends and
  -- enraged gesture 0.0 s; everyone recoils 0.24-1.6 s (Gren, Beast, Butcher step back, Snow and Beast startled,
  -- Beauty's hands to her mouth, Greenleaf hands to face). The "[wolfy growl]" subtitle is skipped by the mod.
  ["env_witchingwelltrial_cs_crowdargues_15"] = { { t = 0.0, text = "Bigby growls; most of them step back." } },
  -- "Taisez-vous tous !": "Sinon quoi ?" 1.83 s; Bigby turns 1.95 s and leans in (gerry_stepLeanForwardShort 2.22 s),
  -- "[low growl]" 2.46 s; Beauty, Beast, Butcher and Gren recoil 2.35-3.8 s.
  ["env_witchingwelltrial_cs_crowdargues_16"] = { { t = 2.1, text = "Bigby steps forward, growling; several step back." } },
  -- "Fait chier, je me casse." (the trial ends here: jump to the end node): Bigby walks 0.92 s, picks up the body
  -- (action_bigbyPicksUpCrookedManCorpse 2.44-9.11 s), carries it 8.31 s, drops it down the well
  -- (bigbyDropsCrookedManCorpseDownWell 10.69 s, whoosh 13.69 s), walks away 15.97 s; Snow follows 17.32-21.89 s
  -- ("Où vas-tu ?" 20.18 s); fade-out 24.48 s.
  ["env_witchingwelltrial_cs_crowdargues_17"] = { { t = 0.9, text = "Bigby goes to the Crooked Man's corpse and lifts it." }, { t = 12.7, text = "He drops it into the well." }, { t = 15.9, text = "He turns on his heel and leaves; Snow follows him." } },
  -- Node cs_nerissaEnters: Nerissa (made visible by the dialog) walks in 0.0-14.16 s (cindy_walk, vivianWalk_toStandA);
  -- Bluebeard's speech 1.32 s; her first line 11.74 s.
  ["env_witchingwelltrial_cs_nerissaenters_1"] = { { t = 0.3, text = "Nerissa arrives and comes closer." } },
  -- "Laisse-la parler." / "La ferme, Barbe-bleue !" (same animations): Bigby steps forward 1.9-2.1 s, Bluebeard
  -- startled 3.7 s, steps back 7.4 s (gerry_coupleStepsBack).
  ["env_witchingwelltrial_cs_nerissaenters_2"] = { { t = 1.8, text = "Bigby steps toward Bluebeard." }, { t = 7.3, text = "Bluebeard takes a few steps back." } },
  ["env_witchingwelltrial_cs_nerissaenters_3"] = { { t = 1.8, text = "Bigby steps toward Bluebeard." }, { t = 7.3, text = "Bluebeard takes a few steps back." } },
  ["env_witchingwelltrial_cs_nerissaenters_5"] = { { t = 7.9, text = "Bluebeard takes a few steps back." } },
  -- "[Le faire taire]": Bigby charges 0.0 s, action_bigbyBlockPunchCToPressBluebeardWall 0.38 s (hit 0.38 s), held
  -- against the wall 1.04-4.73 s; Bigby lets go 4.02 s (action_bigbyDropsButcherFromAgainstDoor, borrowed),
  -- fol_bodyfall_dirt and a pain cry 4.42 s; Bigby turns away 5.67 s.
  ["env_witchingwelltrial_cs_nerissaenters_4"] = { { t = 0.0, text = "Bigby pins Bluebeard against a wall." }, { t = 3.9, text = "He lets go; Bluebeard drops, and Bigby turns his back on him." } },
  -- PostChoice of cs_afterApology: Bigby turns and walks 0.0-4.4 s, picks up the body (action_bigbyPicksUpCrookedManCorpse
  -- 5.0-11.67 s), carries it 11.0-16.18 s; the others turn and follow 8.73-17.24 s. Then the close-up of the well.
  ["env_witchingwelltrial_cs_afterapology_9"] = { { t = 0.2, text = "Bigby heads for the Crooked Man's corpse." }, { t = 4.9, text = "He lifts it." }, { t = 10.8, text = "He carries it to the well, and most of them follow." } },
  -- Node use_witchingWell, Dead case (cs_throwBodyInWell): bigbyDropsCrookedManCorpseDownWell 0.0-4.0 s, whoosh 2.85 s,
  -- fade-out 2.24 s.
  ["env_witchingwelltrial_cs_throwbodyinwell_1"] = "Bigby drops the Crooked Man's corpse into the well.",
  -- ===================================================================================
  -- env_woodlandStreet (episode 5, Woodlands Ext): the street in front of Foresterre, the last scene of
  -- the episode and of the season. Order read from the dialog graph (scratch_woodland\graph.txt,
  -- order.txt): cs_enter -> toadComplains -> tjGift -> tjTalk -> (Colin present: colinBeat, colinTalk,
  -- colinTalk2 | Colin absent: toadComplains_16, colinBeat_8 to _13) -> flyBye_9 -> ribbons -> leverage ->
  -- trouble -> (lies) -> endOfStory -> why -> lastWords. The exchange that follows a Choices node plays
  -- while the choices are on screen (rule 14): enter_7, tjGift_11, tjGift_9, tjGift_17, tjTalk_9,
  -- colinBeat_13, colinBeat_6, colinTalk_12, colinTalk2_10, ribbons_8, leverage_14, trouble_6, trouble_15,
  -- trouble_14, lies_7, endOfStory_8, why_6, why_12, lastWords_7, lastWords_18.
  -- Colin's presence: conditional 0xb04b24a40248e750 (case 0x6cee70d1cb8edacd sets Colin visible in
  -- cs_enter, plays tjTalk_1 and toadComplains_15, jumps to colinBeat; the other case plays tjTalk_2 and
  -- toadComplains_16). Colin is described only in chores of the Colin branch.
  -- No look given (brief: Nerissa and Espoir already have theirs). The ending is described as seen.
  -- The deleted-scene dialog env_woodlandStreet_delScene reuses 142 of these chores (not written here).
  --
  -- Arrival. enter_1: fade-in 0.45-5.94, traffic (bus 4.0); Toad and TJ on screen from 6.2 (their idles and
  -- faces); TJ action_mrToadGetsIntoTruck 8.98; Toad walks 9.48 and puts a suitcase in the truck 13.99
  -- (grab 14.48, metal impact 15.44, box slide 16.32); Bigby walks holding a cigarette 15.19, flicks it
  -- 19.99 (obj_cigaretteBigby_Dropped); jingles keys 24.15 (jingle 26.27), tosses them to Gobe-Mouche
  -- 27.24 (obj_keysBigby_flycatcher 27.0, keys land 28.41). Lines 15.24-17.09, 20.02, 22.00-25.14,
  -- 26.19-27.11 ("Tu as oublié celles-là."), 28.34-31.62, 32.79, 34.88.
  ["env_woodlandstreet_cs_enter_1"] = { { t = 6.0, text = "In the street outside the Woodlands, a truck is parked. Toad and TJ are there." }, { t = 8.9, text = "TJ climbs into the truck." }, { t = 13.9, text = "Toad loads a suitcase into the truck." }, { t = 17.1, text = "Bigby walks up smoking and flicks his cigarette away." }, { t = 24.1, text = "Bigby takes out a set of keys." }, { t = 27.2, text = "He tosses them to Flycatcher, who catches them." } },
  -- enter_7 (during the first choice): Toad action_mrToadGetsIntoTruck 0.0, suspension hits 0.70 and 1.38.
  ["env_woodlandstreet_cs_enter_7"] = { { t = 0.0, text = "Toad climbs into the truck too." } },
  -- tjGift (TJ's present for Snow). toadComplains_15 (Colin branch only): Colin walks 2.80-9.07 after
  -- "Allez, Colin." (1.76-2.80); his first appearance in the scene.
  ["env_woodlandstreet_cs_toadcomplains_15"] = { { t = 2.7, text = "Colin, the pig, walks toward the truck." } },
  -- tjGift_1: TJ waveAtBigby 1.73 (line 1.69); TJ takes a box out of his backpack 11.02 (rummage 11.99,
  -- 12.61), holds it out from 14.58. Gap 10.25-12.87. Picture of the box: Fables105_ar_txmesh
  -- obj_beetleBox (wooden box, label "To: Miss White / From: TJ", a big blue beetle inside).
  ["env_woodlandstreet_cs_tjgift_1"] = { { t = 0.5, text = "TJ waves at Bigby." }, { t = 10.9, text = "TJ takes a small wooden box out of his backpack." } },
  -- tjGift_11 (during the choice "Pas de problème / Qu'est-ce que c'est ? / Je suis occupé"): TJ walks 0-4.14
  -- holding out the box (idle_mrToadKidHoldsOutBox 0.5).
  ["env_woodlandstreet_cs_tjgift_11"] = { { t = 0.0, text = "TJ comes over, holding out the box." } },
  -- tjGift_12: action_bigbyTakesBoxFromMrToadKid 0-3.67; opensBox_add 3.67, wooden box sound 4.88; TJ's lines
  -- 0-4.94 and 6.61 ("C'est une phyllodecte."). Beetle from obj_beetleBox (blue, black edges). The label
  -- is left out: it says what TJ's line already says (rule 8).
  ["env_woodlandstreet_cs_tjgift_12"] = { { t = 0.0, text = "Bigby takes the box." }, { t = 4.8, text = "He opens it: inside is a big blue beetle." } },
  -- tjTalk. tjTalk_1 (Colin branch): action_colinHopsIntoTruck 0-3.0, suspension hits 0.10, 0.86, 1.52.
  ["env_woodlandstreet_cs_tjtalk_1"] = { { t = 0.0, text = "Colin climbs into the truck." } },
  -- tjTalk_10 (only when the box was not taken: conditional 0x8d2506739c18b4e0, false case): TJ holds the
  -- box out until 1.68, then the backpack animation moves the box (obj_boxBeetle_mrToadKid 1.68), rummage
  -- 1.68 and 2.22; he no longer holds it in tjTalk_3. Said as putting it back.
  ["env_woodlandstreet_cs_tjtalk_10"] = { { t = 1.5, text = "TJ puts the box back in his backpack." } },
  -- Colin branch. colinBeat_1 (no line, 10.4 s): Bigby walks 0-8.68 to Colin (idle_colinSitsInTruck),
  -- cigarette pack 0.90, taps 2.18 and 2.98, lighter open 6.22, flame 7.27, close 8.97.
  ["env_woodlandstreet_cs_colinbeat_1"] = { { t = 0.0, text = "Bigby walks up to Colin, who sits in the truck, and takes out a cigarette." }, { t = 6.1, text = "He lights it with his lighter." } },
  -- colinTalk_8 ([Lui donner le paquet]): pack pulled out 1.69, action_bigbyGivesCigarettePackToColin 2.97
  -- (pack objects from Bigby to Colin), "Merci, Bigby." 8.96.
  ["env_woodlandstreet_cs_colintalk_8"] = { { t = 1.6, text = "Bigby takes out his pack of cigarettes and gives it to Colin." } },
  -- colinTalk_9 ([Lui donner votre cigarette]): givesWoodsmanCigarette (borrowed name) 0.05, Colin takes
  -- obj_cigaretteBigby_Colin 0.87, inhale 1.43, "Merci, Bigby." 2.98.
  ["env_woodlandstreet_cs_colintalk_9"] = { { t = 0.0, text = "Bigby hands his cigarette to Colin, who takes a puff." } },
  -- Branch without Colin. toadComplains_16: Bigby lightCigarette 0.0, lighter 0.22-2.18; Toad 1.14.
  ["env_woodlandstreet_cs_toadcomplains_16"] = { { t = 0.0, text = "Bigby lights a cigarette." } },
  -- colinBeat_8/9/10/11 (Bigby's answers about Colin): Toad turn90LeftToWalk at 3.75 / 1.36 / 4.95 / 2.71.
  ["env_woodlandstreet_cs_colinbeat_8"] = { { t = 3.6, text = "Toad turns on his heel." } },
  ["env_woodlandstreet_cs_colinbeat_9"] = { { t = 1.3, text = "Toad turns on his heel." } },
  ["env_woodlandstreet_cs_colinbeat_10"] = { { t = 4.9, text = "Toad turns on his heel." } },
  ["env_woodlandstreet_cs_colinbeat_11"] = { { t = 2.6, text = "Toad turns on his heel." } },
  -- flyBye_9 (both branches): Gobe-Mouche toSitInCar 0.52, door close 2.54, car_pull_away_slow 3.09;
  -- Nerissa's line 6.23-7.20, idle_nerissaStandHoldUmbrella from 7.14 (umbrella open, rain emitter). Not
  -- said: the crow cage (obj_cageCrookedCrow keyed here, hidden after this exchange), shown only when
  -- "3WitchingWell - Imprisoned Crooked Man" is true (FabletownWoodlands.lua).
  ["env_woodlandstreet_cs_flybye_9"] = { { t = 0.4, text = "Flycatcher gets into the truck, which starts and drives away." }, { t = 7.1, text = "Nerissa is there, under an umbrella." } },
  -- Nerissa. ribbons_1: Bigby walks 0-4.78 (walkDownStairs 1.74-3.06), stops 4.78; "Bonjour." 8.39.
  ["env_woodlandstreet_cs_ribbons_1"] = { { t = 0.0, text = "Bigby walks down the steps and joins Nerissa." } },
  -- ribbons_3: "Tu portes toujours ce truc ?" 0.61; the ribbon is the subject of the choice ([Retirer le ruban]).
  ["env_woodlandstreet_cs_ribbons_3"] = { { t = 0.0, text = "Nerissa has a ribbon tied around her neck." } },
  -- ribbons_8 (during the ribbon choice): Nerissa nerissaStandHoldUmbrella_toStandA 0.58-5.08 with
  -- obj_bagJackMesh_drop (and obj_umbrellaClosedNerissa_drop keyed), rummage 0.76, impact 1.47; she stands
  -- hands free afterwards (snowStandA idles) until lastWords_7 picks them up again.
  ["env_woodlandstreet_cs_ribbons_8"] = { { t = 0.0, text = "Nerissa sets her things down on the ground." } },
  -- ribbons_12 ([Retirer le ruban]): action_bigbyTriesToRemoveVivianRibbon and reachMedium 0.0.
  ["env_woodlandstreet_cs_ribbons_12"] = { { t = 0.0, text = "Bigby reaches for Nerissa's ribbon." } },
  -- trouble. trouble_6 plays while the first choice is on screen: its crying (nerissaStandA_toStandCrying
  -- 2.76, the first of the scene) would be said after the choice list, so it is said in the four answers,
  -- which open on idle_nerissaStandCrying (0.0; in trouble_4 from 1.48).
  ["env_woodlandstreet_cs_trouble_2"] = { { t = 0.0, text = "Nerissa is crying." } },
  ["env_woodlandstreet_cs_trouble_3"] = { { t = 0.0, text = "Nerissa is crying." } },
  ["env_woodlandstreet_cs_trouble_4"] = { { t = 1.4, text = "Nerissa is crying." } },
  ["env_woodlandstreet_cs_trouble_5"] = { { t = 0.0, text = "Nerissa is crying." } },
  -- trouble_15 (during the choice after trouble_7, where she had turned away): toStandCrying 0.0, weeps 2.51.
  ["env_woodlandstreet_cs_trouble_15"] = { { t = 0.0, text = "Nerissa bursts into tears." } },
  -- trouble_16 ([Toucher son bras]): Bigby reachMedium 0.0-2.87.
  ["env_woodlandstreet_cs_trouble_16"] = { { t = 0.0, text = "Bigby puts his hand on Nerissa's arm." } },
  -- trouble_18 ([Lui donner une cigarette]): pack 0.85, offer 2.45 ("Tiens." 2.30), Nerissa takes it 4.69
  -- (borrowed motion), "Merci." 5.45, action_bigbyLightsFaithCigarette (borrowed name) 6.94, lighter
  -- 7.39-9.37, Nerissa smokes from 10.64.
  ["env_woodlandstreet_cs_trouble_18"] = { { t = 0.8, text = "Bigby takes out a cigarette and offers it to Nerissa." }, { t = 6.9, text = "He lights it for her with his lighter." } },
  -- lies_1 (after trouble_8, where she stood rubbing her head): toStandCrying 0.0.
  ["env_woodlandstreet_cs_lies_1"] = { { t = 0.0, text = "Nerissa starts crying again." } },
  -- why. endOfStory_9: Bigby turnRight135 and rubsHead 0.0-4.87; his line 0.95.
  ["env_woodlandstreet_cs_endofstory_9"] = { { t = 0.0, text = "Bigby turns away, his hand on his head." } },
  -- lastWords. lastWords_7 (during the last choice with Nerissa): nerissaStandHoldUmbrella_toStandA 0-3.96
  -- on Nerissa and on the bag and umbrella objects (drop and hand copies), clothing 0.98, leather grab
  -- 2.20, rummage 2.38; idle_nerissaStandHoldUmbrella from 2.92.
  ["env_woodlandstreet_cs_lastwords_7"] = { { t = 0.0, text = "Nerissa picks up her bag and her umbrella." } },
  -- lastWords_6: line 0.23-6.92; Nerissa turn90LeftToWalk 7.97, walks 10.29-13.58, stops 13.57,
  -- lookBehindRight 15.48 and 17.78 (line 15.94-18.50), walks away holding the umbrella 20.81-25.0. Bigby's
  -- blocks at 45.5 and later are past the chore's end.
  ["env_woodlandstreet_cs_lastwords_6"] = { { t = 7.9, text = "Nerissa walks away under her umbrella." }, { t = 13.4, text = "She stops, then looks back at Bigby over her shoulder." }, { t = 20.7, text = "Then she goes on her way." } },
  -- lastWords_15: Bigby walks 0.84-4.95, scratchHead 8.41; twelve earlier lines overlap from 0.35 (agents
  -- Faith, Nerissa, BigbyVoice, Bufkin, Snow: voice resources only, no animation on Faith). Described as
  -- heard, nothing explained (rules 7 and 12).
  ["env_woodlandstreet_cs_lastwords_15"] = { { t = 0.0, text = "Bigby takes a few steps, then stops. Words he heard earlier come back to him, jumbled together." } },
  -- lastWords_18 (during the final choice [La laisser partir] / [La suivre]): Nerissa walkHoldUmbrella 0-8.
  ["env_woodlandstreet_cs_lastwords_18"] = { { t = 0.0, text = "Nerissa keeps walking away." } },
  -- lastWords_16 (one answer of the final choice): Bigby toWalk 0.84, walk 1.96-4.43; swoosh and reverse
  -- cymbals, Espoir's voice 3.21, fade-out 4.89. Direction of the walk unknown: not said.
  ["env_woodlandstreet_cs_lastwords_16"] = { { t = 0.8, text = "Bigby starts walking." } },
  -- lastWords_17 (the other answer): cigarette pack 3.24, lighter open 8.63, flame 9.71, close 11.31, puff
  -- 15.72, Bigby toWalk 18.63 and walks to the fade-out 29.80; Espoir's voice 27.11.
  ["env_woodlandstreet_cs_lastwords_17"] = { { t = 3.1, text = "Bigby takes out a cigarette." }, { t = 9.4, text = "He lights it with his lighter." }, { t = 18.5, text = "Then he starts walking." } },

  -- ===================================================================================
  -- DELETED SCENES (Bonus > SCÈNES SUPPRIMÉES), written 2026-11-22: five writers then five rechecks
  -- (extracted\ad\drafts\del: BRIEF.md, RECHECK.md, <group>_report.md, recheck_<group>.md). Every key
  -- carries its episode (101:, 102:, 105:) and names a chore that only the deleted scene plays.
  -- ===================================================================================
  -- env_fabletownAndersen_cleanup_delScene (Bonus > Deleted Scenes, the episode 1 street cleanup). English version
  -- of cleanup.lua: same keys, same parts, same times; the data behind each entry is in cleanup.lua's comments.
  -- English names from tools\en-glossary.md and the dialog's own English texts
  -- (env_fabletownandersen_cleanup_delscene_english.landb hotspots "Dashboard", "Parking Brake", "Bumper",
  -- "Chunk of Hair", "Puddle of Blood", "Trash Pile", "Dumpster"; fabletownandersen_cop_english.landb "In the cap.").
  -- Title card: the on-screen text is the dialog's Text node "In this alternate version of the scene that occurs
  -- after the fight Bigby and Faith must clean up the resulting wreckage including hiding the Woodsman and
  -- discreetly dealing with the rest of the evidence. It features a freewalk and many different conversation
  -- options not available in the original scene along with fending off a mundy cop who arrives near the end."
  -- Summed up, not copied.
  ["101:env_fabletownandersen_cleanup_use_axeinitial_1_delscene"] = { { t = 0.0, text = "Bigby pulls the axe out of the Woodsman's head." } },
  ["101:env_fabletownandersen_cleanup_cs_faith_tries_to_leave_7"] = { { t = 4.7, text = "Faith steps back and waves goodbye." } },
  ["101:env_fabletownandersen_cleanup_cs_cigarettelit_6_delscene"] = { { t = 0.0, text = "Toad comes up, arms spread wide." }, { t = 6.4, text = "He stops in front of his smashed car." }, { t = 15.5, text = "He puts his head in his hands." } },
  -- Toad's car.
  ["101:env_fabletownandersen_cleanup_cs_cardoorstruggle_1"] = "Bigby tries to open the door of Toad's car.",
  ["101:env_fabletownandersen_cleanup_cs_entercar_1"] = { { t = 0.0, text = "Bigby strains at the door and rips it off." }, { t = 8.7, text = "He sits down in the car." } },
  ["101:env_fabletownandersen_cleanup_cs_entercar_2"] = "Bigby sits down in the car.",
  ["101:env_fabletownandersen_cleanup_backout_1"] = "Bigby gets out of the car.",
  ["101:env_fabletownandersen_cleanup_use_parkingbrake_1"] = "Bigby releases the parking brake.",
  ["101:env_fabletownandersen_cleanup_use_parkingbrake_2"] = "Bigby puts the parking brake back on.",
  ["101:env_fabletownandersen_cleanup_use_bottlerye_1"] = "A close view of a small bottle of gin.",
  ["101:env_fabletownandersen_cleanup_use_bottlerye_2"] = { { t = 0.0, text = "Bigby takes a swig from the bottle." } },
  ["101:env_fabletownandersen_cleanup_use_dashboard_4"] = "Bigby tugs at the dashboard.",
  ["101:env_fabletownandersen_cleanup_use_dashboard_5"] = "Bigby punches the dashboard.",
  ["101:env_fabletownandersen_cleanup_use_dashboard_6"] = "Bigby punches the dashboard.",
  ["101:env_fabletownandersen_cleanup_use_dashboard_7"] = "Bigby punches the dashboard.",
  -- Bumper.
  ["101:env_fabletownandersen_cleanup_cs_pullcar_1"] = { { t = 0.0, text = "Bigby goes to the back of the car and grabs the bumper." } },
  ["101:env_fabletownandersen_cleanup_cs_pullcarresults_1"] = { { t = 3.1, text = "The car doesn't budge. Bigby lets go." } },
  ["101:env_fabletownandersen_cleanup_cs_pullcarresults_4"] = { { t = 0.0, text = "Bigby pulls again: the rear bumper comes off the car." } },
  ["101:env_fabletownandersen_cleanup_cs_pullcarresults_7"] = { { t = 3.0, text = "This time the car moves: Bigby pulls it until it covers the pool of blood." } },
  -- The Woodsman.
  ["101:env_fabletownandersen_cleanup_use_woodsman_2"] = { { t = 0.0, text = "The Woodsman stirs and reaches out." } },
  ["101:env_fabletownandersen_cleanup_use_woodsman_3"] = { { t = 0.0, text = "Bigby crouches beside the Woodsman." } },
  ["101:env_fabletownandersen_cleanup_cs_stashwoodsman_1"] = { { t = 5.4, text = "Bigby rolls the Woodsman off the street and onto the sidewalk." } },
  ["101:env_fabletownandersen_cleanup_choredmovement_dragwoodsman_1"] = "Bigby drags the Woodsman along the ground.",
  ["101:env_fabletownandersen_cleanup_cs_finisheddraggingwoodsman_2"] = { { t = 0.0, text = "Bigby puts the Woodsman in the dumpster." }, { t = 13.9, text = "He grabs the dumpster lid." } },
  ["101:env_fabletownandersen_cleanup_cs_finisheddraggingwoodsman_3"] = { { t = 0.0, text = "Bigby shuts the lid on him." } },
  ["101:env_fabletownandersen_cleanup_cs_finisheddraggingwoodsman_4"] = { { t = 0.0, text = "Bigby lets go of the lid and leaves the dumpster open." } },
  -- The cop arrives.
  ["101:env_fabletownandersen_cleanup_cs_coparrives_1"] = "A police car pulls up and stops.",
  ["101:env_fabletownandersen_cleanup_cs_coparrives_2"] = { { t = 0.0, text = "Bigby shoves Toad into his car, where he hides." }, { t = 2.5, text = "A police officer gets out of the police car." } },
  ["101:env_fabletownandersen_cleanup_cs_coparrives_3"] = { { t = 0.0, text = "Bigby shoves Toad into his car, where he hides." }, { t = 2.5, text = "A police officer gets out of the police car." } },
  -- Evidence.
  ["101:env_fabletownandersen_cleanup_use_tv_1"] = { { t = 0.0, text = "Bigby lifts the TV and throws it into a stairwell." } },
  ["101:env_fabletownandersen_cleanup_use_hairchunk_2"] = { { t = 0.0, text = "Bigby picks up the chunk of hair and throws it in the garbage." } },
  ["101:env_fabletownandersen_cleanup_use_axe_1"] = { { t = 0.0, text = "Bigby picks up the axe." }, { t = 8.0, text = "He hides it in a trash pile." } },
  ["101:env_fabletownandersen_cleanup_use_bloodpuddle_3"] = { { t = 0.0, text = "Bigby crouches and studies the pool of blood." } },
  ["101:env_fabletownandersen_cleanup_use_bloodpuddle_4"] = { { t = 0.0, text = "Bigby crouches and prods at the pool of blood." } },
  ["101:env_fabletownandersen_cleanup_use_toad_9"] = { { t = 2.8, text = "Toad turns on his heel, climbs the steps and goes into the building." } },
  ["101:env_fabletownandersen_cleanup_use_toad_10"] = { { t = 14.9, text = "Toad turns around and leaves." } },
  ["101:env_fabletownandersen_cleanup_use_trashpile_4"] = "A close view of the trash pile where the axe is hidden.",
  -- The cop.
  ["101:fabletownandersen_cop_cs_copnoticesevidence_9"] = "The officer has spotted the chunk of hair.",
  ["101:fabletownandersen_cop_cs_copnoticesevidence_10"] = "The officer has spotted the pool of blood.",
  ["101:fabletownandersen_cop_cs_copnoticesevidence_11"] = { { t = 0.0, text = "Hiding in the car, Toad peeks out." } },
  ["101:fabletownandersen_cop_cs_enter_7"] = { { t = 0.0, text = "Bigby grabs the officer." } },
  ["101:fabletownandersen_cop_bigbybribesthecop_3"] = { { t = 8.4, text = "Bigby drops crumpled bills into the cap the officer holds out." } },
  ["101:fabletownandersen_cop_bigbybribesthecop_4"] = { { t = 8.4, text = "Bigby drops crumpled bills into the cap the officer holds out." } },
  ["101:fabletownandersen_cop_bigbybribesthecop_6"] = { { t = 17.9, text = "Faith adds some bills to the cap." } },
  ["101:fabletownandersen_cop_faithbribesthecop_1"] = { { t = 4.5, text = "Faith drops bills into the cap the officer holds out." } },
  ["101:fabletownandersen_cop_thecopleaves_9"] = "The officer drives off in his car.",
  ["101:fabletownandersen_cop_cs_wrapupwithfaith_3_2"] = { { t = 10.3, text = "Bigby lifts the dumpster lid: the Woodsman is gone." } },
  ["101:fabletownandersen_cop_cs_wrapupwithfaith_2_2"] = { { t = 10.0, text = "At the dumpster, Bigby finds the Woodsman gone." } },
  ["101:fabletownandersen_cop_cs_wrapupwithfaith_4"] = { { t = 10.0, text = "Bigby finds that the Woodsman has disappeared." } },
  ["101:fabletownandersen_cop_cs_wrapup4_1"] = { { t = 11.8, text = "Faith steps up very close to Bigby and speaks in his ear." }, { t = 46.0, text = "Bigby takes out a cigarette and lights it." } },
  -- ===================================================================================
  -- env_fabletownWoodlandBuilding_delScene (episode 1, Bonus > DELETED SCENES > (EP 1) Interroger Belle).
  -- Same keys, parts and times as belle.lua (the data behind each entry is in its comments). Title cards:
  -- English texts of the Text nodes ui_context1/2/3 (env_fabletownwoodlandbuilding_delscene_english.landb),
  -- quoted as shown in the English game.
  ["101:env_fabletownwoodlandbuilding_cs_enter_1"] = { { t = 0.5, text = "Night, in front of the Woodlands. Snow waits by the gate." }, { t = 15.4, text = "In the courtyard, someone is sitting on the building's steps." }, { t = 21.5, text = "Bigby joins Snow." } },
  ["101:adv_idle_fabletownwoodlands_snowtrieslock"] = "Snow tries to unlock the gate.",
  ["101:env_fabletownwoodlandbuilding_cs_opengate_1"] = { { t = 0.0, text = "Bigby pulls on the gate, and the lock gives way." } },
  ["101:env_fabletownwoodlandbuilding_cs_opengate_2"] = { { t = 0.0, text = "Snow works at the lock again." } },
  ["101:env_fabletownwoodlandbuilding_cs_opengate_3"] = { { t = 0.0, text = "Snow pushes the gate open." }, { t = 7.1, text = "Snow walks into the courtyard, toward the steps." } },
  ["101:env_fabletownwoodlandbuilding_use_beauty_22"] = { { t = 0.0, text = "Beauty, sitting on the steps, gets up, wiping away her tears." } },
  ["101:env_fabletownwoodlandbuilding_use_beauty_1"] = { { t = 2.7, text = "Beauty puts a hand to her head." } },
  ["101:env_fabletownwoodlandbuilding_use_beauty_2"] = { { t = 2.0, text = "Beauty crosses her arms." } },
  ["101:env_fabletownwoodlandbuilding_use_beauty_12"] = { { t = 14.6, text = "Beauty walks away." }, { t = 21.9, text = "Snow comes up to Bigby." } },
  ["101:env_fabletownwoodlandbuilding_delscene_use_beauty_21"] = { { t = 0.0, text = "Beauty walks away." }, { t = 8.8, text = "Beauty goes on her way and leaves." } },
  ["101:env_fabletownwoodlandbuilding_delscene_cs_postbeauty_1"] = { { t = 1.1, text = "Bigby turns around." } },
  ["101:env_fabletownwoodlandbuilding_delscene_cs_beautyexit_11"] = "Bigby climbs the steps and enters the building.",
  -- ===================================================================================
  -- Deleted scene "(EP 2) Police Station": dialog env_policestationinterrogationroom_delScene (Fables102_ar_data).
  -- English version of police.lua: same keys, parts and times (data and play order: see police.lua).
  -- Names from tools\en-glossary.md and the main dialog's English entries (ad_en.lua, enter_14 to _39).
  --
  -- Opening (enter_1), then the first choices (enter_6 on screen) and the silent answers enter_5 and enter_11.
  ["102:env_policestationinterrogationroom_cs_enter_1"] = { { t = 0.5, text = "The police station's interrogation room. Bigby sits at a table, his head in his hand, facing Kelsey, the detective." }, { t = 7.3, text = "Kelsey passes him a lighter." } },
  ["102:env_policestationinterrogationroom_cs_enter_6"] = { { t = 0.0, text = "Bigby takes a cigarette out of his pack." } },
  ["102:env_policestationinterrogationroom_cs_enter_5"] = { { t = 1.4, text = "Bigby draws on his cigarette and flicks the ash, without answering." } },
  ["102:env_policestationinterrogationroom_cs_enter_11"] = { { t = 1.3, text = "Bigby smokes, without a word." } },
  -- aboutTheVictim: silent answers, the photo and the four answers to it.
  ["102:env_policestationinterrogationroom_cs_aboutthevictim_20"] = { { t = 0.6, text = "Bigby smokes, without answering." } },
  ["102:env_policestationinterrogationroom_cs_aboutthevictim_6"] = { { t = 0.0, text = "Bigby draws on his cigarette, without answering." } },
  ["102:env_policestationinterrogationroom_cs_aboutthevictim_12"] = { { t = 1.8, text = "Bigby draws on his cigarette, without answering." } },
  ["102:env_policestationinterrogationroom_cs_aboutthevictim_14"] = { { t = 2.7, text = "Kelsey shows him a police photo: a severed head with Snow's face." } },
  ["102:env_policestationinterrogationroom_cs_aboutthevictim_15"] = { { t = 1.8, text = "Kelsey puts the photo away." } },
  ["102:env_policestationinterrogationroom_cs_aboutthevictim_16"] = { { t = 2.8, text = "Kelsey puts the photo away." } },
  ["102:env_policestationinterrogationroom_cs_aboutthevictim_17"] = { { t = 2.9, text = "Kelsey puts the photo away." } },
  ["102:env_policestationinterrogationroom_cs_aboutthevictim_18"] = { { t = 0.9, text = "Kelsey puts the photo away." } },
  -- aboutYourHistory: silent answers, Kelsey's notes, the birth certificates.
  ["102:env_policestationinterrogationroom_cs_aboutyourhistory_5"] = { { t = 0.9, text = "Bigby draws on his cigarette, without answering." } },
  ["102:env_policestationinterrogationroom_cs_aboutyourhistory_6"] = { { t = 1.2, text = "Bigby draws on his cigarette, without answering." } },
  ["102:env_policestationinterrogationroom_cs_aboutyourhistory_8"] = { { t = 9.6, text = "Kelsey takes notes." } },
  ["102:env_policestationinterrogationroom_cs_aboutyourhistory_9"] = { { t = 5.1, text = "Kelsey spreads three birth certificates out on the table." } },
  ["102:env_policestationinterrogationroom_cs_aboutyourhistory_10"] = { { t = 10.2, text = "Kelsey spreads three birth certificates out on the table." } },
  ["102:env_policestationinterrogationroom_cs_aboutyourhistory_11"] = { { t = 4.2, text = "Kelsey spreads three birth certificates out on the table." } },
  ["102:env_policestationinterrogationroom_cs_aboutyourhistory_12"] = { { t = 0.7, text = "Bigby smokes, without answering." }, { t = 5.1, text = "Kelsey spreads three birth certificates out on the table." } },
  ["102:env_policestationinterrogationroom_cs_aboutyourhistory_13"] = { { t = 1.0, text = "Bigby draws on his cigarette, without answering." }, { t = 6.4, text = "Kelsey spreads three birth certificates out on the table." } },
  -- thingsGetMoreDifficult: silent answers.
  ["102:env_policestationinterrogationroom_cs_thingsgetmoredifficult_7"] = { { t = 0.1, text = "Bigby draws on his cigarette, without answering." } },
  ["102:env_policestationinterrogationroom_cs_thingsgetmoredifficult_13"] = { { t = 0.1, text = "Bigby draws on his cigarette, without answering." } },
  -- outOfControl: [Threaten her], [smoke], the countdown (_6 on screen), Kelsey at the door (_12 on screen).
  ["102:env_policestationinterrogationroom_cs_outofcontrol_4"] = { { t = 0.0, text = "Bigby bangs on the table." } },
  ["102:env_policestationinterrogationroom_cs_outofcontrol_5"] = { { t = 0.1, text = "Bigby blows out his cigarette smoke, without answering." } },
  ["102:env_policestationinterrogationroom_cs_outofcontrol_6"] = { { t = 0.0, text = "Kelsey stands up." } },
  ["102:env_policestationinterrogationroom_cs_outofcontrol_12"] = { { t = 0.1, text = "Kelsey heads for the door." } },
  -- kelseyLosesIt.
  ["102:env_policestationinterrogationroom_cs_kelseylosesit_1"] = { { t = 1.6, text = "Kelsey turns around and raises her hand to her ear." }, { t = 18.8, text = "She comes back and sits down at the table." } },
  ["102:env_policestationinterrogationroom_cs_kelseylosesit_5"] = { { t = 0.1, text = "Bigby draws on his cigarette, without answering." } },
  ["102:env_policestationinterrogationroom_cs_kelseylosesit_6"] = { { t = 0.1, text = "Kelsey winces." } },
  ["102:env_policestationinterrogationroom_cs_kelseylosesit_7"] = { { t = 2.1, text = "Kelsey slumps, her head on the table." }, { t = 6.5, text = "Bigby stands up." }, { t = 15.1, text = "He walks over to her." } },
  ["102:env_policestationinterrogationroom_cs_kelseylosesit_9"] = { { t = 0.0, text = "Bigby turns away." }, { t = 2.2, text = "He turns back to her." } },
  ["102:env_policestationinterrogationroom_cs_kelseylosesit_11"] = { { t = 0.9, text = "Bigby draws on his cigarette, without a word." } },
  -- craneArrives: the gun, the shot, [Knock her down], [Disarm her], Crane comes in.
  ["102:env_policestationinterrogationroom_cs_cranearrives_1"] = { { t = 0.1, text = "Bigby leans toward Kelsey." }, { t = 6.9, text = "Kelsey gets up and aims a revolver at Bigby." } },
  ["102:env_policestationinterrogationroom_cs_cranearrives_3"] = { { t = 3.9, text = "Kelsey raises a hand to her head." }, { t = 7.1, text = "She fires: Bigby is hit in the arm." }, { t = 9.6, text = "Kelsey drops her gun." } },
  ["102:env_policestationinterrogationroom_cs_cranearrives_7"] = { { t = 3.9, text = "Kelsey raises a hand to her head." }, { t = 7.1, text = "She fires: Bigby is hit in the arm." }, { t = 9.6, text = "Kelsey drops her gun." } },
  ["102:env_policestationinterrogationroom_cs_cranearrives_4"] = { { t = 1.4, text = "Bigby slams her hard against the wall." } },
  ["102:env_policestationinterrogationroom_cs_cranearrives_5"] = { { t = 2.5, text = "Bigby disarms her." } },
  ["102:env_policestationinterrogationroom_cs_cranearrives_9_delscene"] = { { t = 0.0, text = "Crane walks in, a box in his arms." }, { t = 4.5, text = "Kelsey collapses onto a chair, her head on the table." } },
  -- exit_6, the last chore.
  ["102:env_policestationinterrogationroom_cs_exit_6"] = { { t = 1.4, text = "Bigby looks behind him: a police officer falls to the floor." } },
  -- ===================================================================================
  -- env_businessOffice_delScene (Bonus > Deleted Scenes, the episode 5 office scene). English version of
  -- office.lua: same keys, same parts, same times; the data behind each entry is in office.lua's comments.
  -- English names from tools\en-glossary.md and the dialog's own English texts
  -- (env_businessoffice_delscene_english.landb: "Where's Tweedle Dee?", "Show me the Tweedles.").
  -- Title card: the on-screen text is the dialog's Text node "In the aftermath of the Crooked Man's demise and
  -- Crane's betrayal Snow White is promoted. Her new role brings added pressure and strains her relationship with
  -- Bigby as her responsibilities grow." Summed up, not copied.
  ["105:env_businessoffice_cs_enter_16"] = { { t = 0.0, text = "In the Business Office, Bigby steps forward." }, { t = 6.1, text = "Bufkin flies in, loaded with books." }, { t = 14.3, text = "Bufkin lands." } },
  -- Lamp.
  ["105:env_businessoffice_use_lamp_1"] = { { t = 0.0, text = "Bigby rubs the lamp." } },
  ["105:env_businessoffice_use_lamp_2"] = "A close view of the lamp, a golden oil lamp.",
  -- Phone.
  ["105:env_businessoffice_use_phone_2"] = "A close view of the phone, an old dark rotary phone.",
  ["105:env_businessoffice_use_phone_3"] = { { t = 0.0, text = "Bigby picks up the phone." } },
  -- Mirror visions.
  ["105:env_businessoffice_use_magicmirror_13"] = { { t = 1.2, text = "The mirror shows the Woodsman at home, sitting, leaning forward." } },
  ["105:env_businessoffice_use_magicmirror_19"] = { { t = 2.2, text = "The mirror shows Crane, sitting in an airplane." } },
  ["105:env_businessoffice_use_magicmirror_17"] = { { t = 1.3, text = "The mirror shows him tied to a chair, leaning forward." } },
  ["105:env_businessoffice_use_magicmirror_18"] = { { t = 1.4, text = "The mirror shows Dee and Dum on a street." }, { t = 5.8, text = "Dum punches Dee in the stomach." } },
  ["105:env_businessoffice_use_magicmirror_10"] = { { t = 1.8, text = "The mirror shows Greenleaf at home." } },
  ["105:env_businessoffice_use_magicmirror_11"] = { { t = 1.8, text = "The mirror shows Greenleaf at home." } },
  ["105:env_businessoffice_use_magicmirror_12"] = { { t = 1.8, text = "The mirror shows Greenleaf at home." } },
  ["105:env_businessoffice_use_magicmirror_7"] = { { t = 0.0, text = "The mirror shows Beauty and Beast at home." } },
  ["105:env_businessoffice_use_magicmirror_8"] = { { t = 0.0, text = "The mirror shows Beauty and Beast at home." } },
  ["105:env_businessoffice_use_magicmirror_24"] = { { t = 14.8, text = "The Mirror's face disappears." } },
  -- Tarot cards (same words as the approved episode 2 entries).
  ["105:env_businessoffice_delscene_use_tarotcards_1"] = { { t = 0.5, text = "Bigby picks up a tarot card: the Three of Swords, a red heart pierced by three swords, in the rain." } },
  ["105:env_businessoffice_delscene_use_tarotcards_2"] = { { t = 0.5, text = "Bigby picks up a tarot card: a moon with a human face; below it, a dog and a wolf howl." } },
  -- Donkey skin cloak (hotspot "Donkey Skin Cloak").
  ["105:env_businessoffice_use_donkeyskin_1"] = "A close view of the Donkey Skin cloak, folded: a patched brown hide with the donkey's head.",
  ["105:env_businessoffice_use_donkeyskin_2"] = "A close view of the Donkey Skin cloak, folded: a patched brown hide with the donkey's head.",
  -- Name plate (the texture is in English: quoted as it is).
  ["105:env_businessoffice_use_nameplate_1"] = "A close view of Snow's name plate: Snow White, Director of Operations.",
  ["105:env_businessoffice_use_nameplate_2"] = "A close view of Snow's name plate: Snow White, Director of Operations.",
  -- Bufkin.
  ["105:env_businessoffice_use_bufkin_1"] = { { t = 0.0, text = "Bufkin is reading a book. Bigby walks up and crosses his arms." } },
  ["105:env_businessoffice_use_bufkin_2"] = { { t = 0.0, text = "Bufkin is reading a book. Bigby walks up and crosses his arms." } },
  ["105:env_businessoffice_use_bufkin_4"] = { { t = 2.9, text = "Bufkin flies off." } },
  ["105:env_businessoffice_use_bufkin_5"] = { { t = 2.3, text = "Bufkin flies off." } },
  ["105:env_businessoffice_use_bufkin_7"] = { { t = 1.2, text = "Bufkin flies off." } },
  ["105:env_businessoffice_use_bufkin_8"] = { { t = 0.9, text = "Bufkin takes off, and Bigby flinches." } },
  ["105:env_businessoffice_use_bufkin_9"] = { { t = 1.0, text = "Bufkin takes off, and Bigby flinches." } },
  -- Snow comes back.
  ["105:env_businessoffice_delscene_cs_snowreturns_2"] = { { t = 0.0, text = "The door opens: Snow comes back with a pile of papers. Hans holds the door for her." } },
  ["105:env_businessoffice_cs_snowreturns_1"] = { { t = 1.9, text = "She drops the papers on the desk and hurries to answer the phone." } },
  -- Talking to Snow.
  ["105:env_businessoffice_cs_talktosnow_3"] = { { t = 0.0, text = "Bigby goes up to Snow, who is on the phone. She turns around." } },
  ["105:env_businessoffice_cs_talktosnow_9"] = { { t = 3.8, text = "Bigby turns on his heel." }, { t = 9.3, text = "Snow hands him a set of keys." } },
  ["105:env_businessoffice_cs_talktosnow_2"] = { { t = 0.0, text = "Bigby takes the keys." } },
  ["105:env_businessoffice_cs_talktosnow_11"] = { { t = 2.8, text = "Snow goes back to talking on the phone." } },
  ["105:env_businessoffice_cs_talktosnow_14"] = { { t = 0.5, text = "Bigby pockets the keys and turns on his heel." }, { t = 4.8, text = "The door opens: Bluebeard walks in and bumps into Bigby on his way." } },
  ["105:env_businessoffice_cs_talktosnow_15"] = { { t = 0.0, text = "Bigby steps out into the hallway." }, { t = 5.9, text = "He stops and glances back." }, { t = 10.1, text = "He lights a cigarette." } },
  ["105:env_businessoffice_use_magicmirror_20"] = { { t = 1.8, text = "The mirror shows Bluebeard." } },
  -- ===================================================================================
  -- env_woodlandStreet_delScene (episode 5, Bonus deleted scenes, menu "(EP 5) Extended Ending"): the
  -- extended ending in the street outside the Woodlands. Same keys, parts and times as street.lua (the
  -- data behind each entry is given there). English texts: env_woodlandstreet_delscene_english.landb.
  --
  -- Title card ui_hud_deletedScenes_finale: the Fables text panel shows the dialog's "ui_context" Text node,
  -- in English: "Bigby faces the results of his actions as he bids Mr. Toad, Colin and Toad Jr. goodbye.
  -- As Bigby is about to leave he's confronted with Nerissa who has her own story to reveal. This
  -- alternate ending features more dialogue options not explored in the original scene." Summed up.
  -- Flycatcher's goodbye: Bigby knocks on the truck (three car-body impacts at 2.71, 3.12, 3.55).
  ["105:env_woodlandstreet_cs_flybye_3"] = { { t = 2.5, text = "Bigby knocks three times on the truck." } },
  ["105:env_woodlandstreet_cs_flybye_12"] = { { t = 2.5, text = "Bigby knocks three times on the truck." } },
  ["105:env_woodlandstreet_cs_flybye_13"] = { { t = 0.0, text = "Flycatcher turns on his heel." } },
  -- ribbons_9: the same borrowed motion as in episode 4 ("Nerissa shows her ribbon.").
  ["105:env_woodlandstreet_cs_ribbons_9"] = { { t = 0.2, text = "Nerissa shows her ribbon." } },
  -- delScene_lastWords_6: approved texts and times of env_woodlandStreet_cs_lastWords_6.
  ["105:env_woodlandstreet_delscene_cs_lastwords_6"] = { { t = 7.9, text = "Nerissa walks away under her umbrella." }, { t = 13.4, text = "She stops, then looks back at Bigby over her shoulder." }, { t = 20.7, text = "Then she goes on her way." } },
}
