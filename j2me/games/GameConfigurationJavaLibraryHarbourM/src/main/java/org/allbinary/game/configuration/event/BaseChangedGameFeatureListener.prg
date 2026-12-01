// Generated Code Do Not Modify
// package org.allbinary.game.configuration.event
#include "hbclass.ch"

CREATE CLASS BaseChangedGameFeatureListener INHERIT JObject
   VAR f_logUtil
   VAR f_gameFeatureUtil
   VAR f_list
   VAR f_changed INIT .F.
   MESSAGE initFields_BaseChangedGameFeatureListener METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BaseChangedGameFeatureListener_0 METHOD jm2()
   METHOD onEvent_1(l_eventObject)
   METHOD onGameFeatureChange_1(l_gameFeatureEvent)
   METHOD add_1(l_gameFeature)
   METHOD remove_1(l_gameFeature)
   METHOD setChanged_1(l_initialized)
   METHOD isChangedFeature_1(l_gameFeature)
   METHOD isChanged_0()
ENDCLASS

CREATE CLASS BaseChangedGameFeatureListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseChangedGameFeatureListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseChangedGameFeatureListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseChangedGameFeatureListener_jstatics
   RETURN Self

METHOD jm1() CLASS BaseChangedGameFeatureListener
   BaseChangedGameFeatureListener_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_gameFeatureUtil := GameFeatureUtil_jcls():getInstance_0()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_changed := .T.
   RETURN Self

METHOD jifaces() CLASS BaseChangedGameFeatureListener
   RETURN " GameFeatureListenerInterface " + ::JObject:jifaces()

METHOD jm2() CLASS BaseChangedGameFeatureListener
   ::JObject:jinit_JObject_0()
   ::initFields_BaseChangedGameFeatureListener()
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS BaseChangedGameFeatureListener
        ForcedLogUtil_jcls():log_2( CommonStrings_jcls():getInstance_0():f_NOT_IMPLEMENTED, Self )
    RETURN NIL

    
METHOD onGameFeatureChange_1(l_gameFeatureEvent) CLASS BaseChangedGameFeatureListener
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_gameFeatureUtil:f_GAME_FEATURE_CHANGED ):append_1( l_gameFeatureEvent:getWhatChanged_0() ):toString_0(), Self, Self:f_gameFeatureUtil:f_ON_GAME_FEATURE_CHANGE )
        Self:f_list:add_1( l_gameFeatureEvent:getGameOption_0() )
        ::setChanged_1( .T. )
    RETURN NIL

    
METHOD add_1(l_gameFeature) CLASS BaseChangedGameFeatureListener
        Self:f_list:add_1( l_gameFeature )
    RETURN NIL

    
METHOD remove_1(l_gameFeature) CLASS BaseChangedGameFeatureListener
        Self:f_list:remove_1( l_gameFeature )
    RETURN NIL

    
METHOD setChanged_1(l_initialized) CLASS BaseChangedGameFeatureListener
        Self:f_changed := l_initialized
        IF ( ! ::isChanged_0() )
            Self:f_list:clear_0()
        ENDIF
    RETURN NIL

    
METHOD isChangedFeature_1(l_gameFeature) CLASS BaseChangedGameFeatureListener
   LOCAL l_isChanged, l_stringBuffer
        l_isChanged := Self:f_list:contains_1( l_gameFeature )
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"GameFeature: " )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( l_gameFeature ) )
        l_stringBuffer:append_1( e" isFeature: " )
        l_stringBuffer:appendboolean_1( Features_jcls():getInstance_0():isFeature_1( l_gameFeature ) )
        l_stringBuffer:append_1( e" isChanged: " )
        l_stringBuffer:appendboolean_1( l_isChanged )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"isChanged" )
        RETURN l_isChanged

    
METHOD isChanged_0() CLASS BaseChangedGameFeatureListener
        RETURN Self:f_changed



