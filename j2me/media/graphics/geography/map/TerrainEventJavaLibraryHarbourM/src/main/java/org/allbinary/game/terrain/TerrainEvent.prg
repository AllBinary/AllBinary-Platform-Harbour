// Generated Code Do Not Modify
// package org.allbinary.game.terrain
#include "hbclass.ch"

CREATE CLASS TerrainEvent INHERIT AllBinaryEventObject
   VAR f_basicTerrainInfo
   METHOD initFields_TerrainEvent()
   METHOD jinit_TerrainEvent_1(l_basicTerrainInfo)
   METHOD toString_0()
   METHOD getBasicTerrainInfo_0()
   METHOD setBasicTerrainInfo_1(l_basicTerrainInfo)
   METHOD setBasicTerrainInfoForCircularStaticPool_1(l_basicTerrainInfo)
ENDCLASS

CREATE CLASS TerrainEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TerrainEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TerrainEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TerrainEvent_jstatics
   RETURN Self

METHOD initFields_TerrainEvent() CLASS TerrainEvent
   TerrainEvent_jcls()
    ::f_basicTerrainInfo := BasicTerrainInfo_jcls():f_NULL_BASIC_TERRAIN_INFO
   RETURN Self

    
METHOD jinit_TerrainEvent_1(l_basicTerrainInfo) CLASS TerrainEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_basicTerrainInfo )
        ::initFields_TerrainEvent()
        ::setBasicTerrainInfo_1( Self:f_basicTerrainInfo )
   RETURN Self

    
METHOD toString_0() CLASS TerrainEvent
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"TerrainEvent: \n" )
        l_stringBuffer:append_1( e"LayerInterface: " )
        l_stringBuffer:append_1( Self:f_basicTerrainInfo:toString_0() )
        RETURN l_stringBuffer:toString_0()

    
METHOD getBasicTerrainInfo_0() CLASS TerrainEvent
        RETURN Self:f_basicTerrainInfo

    
METHOD setBasicTerrainInfo_1(l_basicTerrainInfo) CLASS TerrainEvent
        Self:f_basicTerrainInfo := l_basicTerrainInfo
    RETURN NIL

    
METHOD setBasicTerrainInfoForCircularStaticPool_1(l_basicTerrainInfo) CLASS TerrainEvent
        Self:f_basicTerrainInfo := l_basicTerrainInfo
    RETURN NIL



