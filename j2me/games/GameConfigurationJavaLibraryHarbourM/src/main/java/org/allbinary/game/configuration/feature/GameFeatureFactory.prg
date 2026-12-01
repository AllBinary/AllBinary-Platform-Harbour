// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS GameFeatureFactory INHERIT JObject
   VAR f_SOUND
   VAR f_MUSIC
   VAR f_SCREEN_SHAKE
   VAR f_POST_IMAGE_LOADING_MODIFICATION
   VAR f_HEALTH_BARS
   VAR f_DAMAGE_FLOATERS
   VAR f_GAME_INPUT_LAYER_PROCESSOR
   VAR f_ARTIFICIAL_INTELLEGENCE_PROCESSOR
   VAR f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR
   VAR f_TICKABLE_LAYER_PROCESSOR
   VAR f_CHEATING
   VAR f_DROPPED_ITEMS
   VAR f_DROPPED_ITEMS_FROM_DEATH
   VAR f_TEST_DESTROYED_LAYER_PROCESSOR
   VAR f_COLLISIONS_WITH_SOURCE
   VAR f_COLLISIONS_FORCED_TWO_DIMENSIONAL
   METHOD initFields_GameFeatureFactory()
   METHOD jinit_GameFeatureFactory_0()
ENDCLASS

CREATE CLASS GameFeatureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameFeatureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeatureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeatureFactory_jstatics
    ::f_instance := GameFeatureFactory():jinit_GameFeatureFactory_0()
   RETURN Self

METHOD initFields_GameFeatureFactory() CLASS GameFeatureFactory
   GameFeatureFactory_jcls()
    ::f_SOUND := GameFeature():jinit_GameFeature_1( e"Sound" )
    ::f_MUSIC := GameFeature():jinit_GameFeature_1( e"Music" )
    ::f_SCREEN_SHAKE := Feature():jinit_Feature_1( e"Screen Shake" )
    ::f_POST_IMAGE_LOADING_MODIFICATION := Feature():jinit_Feature_1( e"Post Image Loading Modification (Scaling, Rotation, or Other)" )
    ::f_HEALTH_BARS := GameFeature():jinit_GameFeature_1( e"Health Bars" )
    ::f_DAMAGE_FLOATERS := GameFeature():jinit_GameFeature_1( e"Damage Floaters" )
    ::f_GAME_INPUT_LAYER_PROCESSOR := GameFeature():jinit_GameFeature_1( e"Game Input Layer Processor" )
    ::f_ARTIFICIAL_INTELLEGENCE_PROCESSOR := GameFeature():jinit_GameFeature_1( e"Artificial Intelligence Layer Processor" )
    ::f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR := GameFeature():jinit_GameFeature_1( e"Collidable Interface Layer Processor" )
    ::f_TICKABLE_LAYER_PROCESSOR := GameFeature():jinit_GameFeature_1( e"Tickable Layer Processor" )
    ::f_CHEATING := GameFeature():jinit_GameFeature_1( e"Cheating" )
    ::f_DROPPED_ITEMS := GameFeature():jinit_GameFeature_1( e"Drops" )
    ::f_DROPPED_ITEMS_FROM_DEATH := GameFeature():jinit_GameFeature_1( e"Drops from Dead" )
    ::f_TEST_DESTROYED_LAYER_PROCESSOR := GameFeature():jinit_GameFeature_1( e"Destroyed Layer Processor" )
    ::f_COLLISIONS_WITH_SOURCE := GameFeature():jinit_GameFeature_1( e"Allow Collisions With Source" )
    ::f_COLLISIONS_FORCED_TWO_DIMENSIONAL := GameFeature():jinit_GameFeature_1( e"Collisions Forced Two Dimensional" )
   RETURN Self

    
METHOD getInstance_0() CLASS GameFeatureFactory_jstatics
        RETURN GameFeatureFactory_jcls():f_instance

    
METHOD jinit_GameFeatureFactory_0() CLASS GameFeatureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GameFeatureFactory()
   RETURN Self



