// Generated Code Do Not Modify
// package org.allbinary.game.terrain
#include "hbclass.ch"

CREATE CLASS BasicTerrainInfo INHERIT JObject
   VAR f_angle
   METHOD initFields_BasicTerrainInfo()
   METHOD jinit_BasicTerrainInfo_1(l_angle)
   METHOD getAngle_0()
   METHOD setAngle_1(l_angle)
ENDCLASS

CREATE CLASS BasicTerrainInfo_jstatics
   VAR f_NULL_BASIC_TERRAIN_INFO
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTerrainInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTerrainInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTerrainInfo_jstatics
    ::f_NULL_BASIC_TERRAIN_INFO := BasicTerrainInfo():jinit_BasicTerrainInfo_1( AngleFactory_jcls():getInstance_0():f_NOT_ANGLE )
   RETURN Self

METHOD initFields_BasicTerrainInfo() CLASS BasicTerrainInfo
   BasicTerrainInfo_jcls()
   RETURN Self

    
METHOD jinit_BasicTerrainInfo_1(l_angle) CLASS BasicTerrainInfo
   ::JObject:jinit_JObject_0()
   ::initFields_BasicTerrainInfo()
        Self:f_angle := l_angle
   RETURN Self

    
METHOD getAngle_0() CLASS BasicTerrainInfo
        RETURN Self:f_angle

    
METHOD setAngle_1(l_angle) CLASS BasicTerrainInfo
        Self:f_angle := l_angle
    RETURN NIL



