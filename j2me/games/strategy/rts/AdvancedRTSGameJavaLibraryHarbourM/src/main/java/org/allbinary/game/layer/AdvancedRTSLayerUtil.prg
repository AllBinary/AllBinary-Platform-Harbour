// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS AdvancedRTSLayerUtil INHERIT JObject
   METHOD initFields_AdvancedRTSLayerUtil()
   METHOD jinit_AdvancedRTSLayerUtil_0()
   METHOD createFakeRTSLayerHashtable_1(l_baseRaceTrackGeographicMap)
ENDCLASS

CREATE CLASS AdvancedRTSLayerUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AdvancedRTSLayerUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvancedRTSLayerUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvancedRTSLayerUtil_jstatics
    ::f_instance := AdvancedRTSLayerUtil():jinit_AdvancedRTSLayerUtil_0()
   RETURN Self

METHOD initFields_AdvancedRTSLayerUtil() CLASS AdvancedRTSLayerUtil
   AdvancedRTSLayerUtil_jcls()
   RETURN Self

METHOD jinit_AdvancedRTSLayerUtil_0() CLASS AdvancedRTSLayerUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AdvancedRTSLayerUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS AdvancedRTSLayerUtil_jstatics
        RETURN AdvancedRTSLayerUtil_jcls():f_instance

    
METHOD createFakeRTSLayerHashtable_1(l_baseRaceTrackGeographicMap) CLASS AdvancedRTSLayerUtil
   LOCAL l_hashtable
        l_hashtable := RTSLayerUtil_jcls():getInstance_0():createFakeRTSLayerHashtable_1( l_baseRaceTrackGeographicMap )
        l_hashtable:put_2( WorkWaypoint_jcls():f_ID, SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 50 ) )
        RETURN l_hashtable



