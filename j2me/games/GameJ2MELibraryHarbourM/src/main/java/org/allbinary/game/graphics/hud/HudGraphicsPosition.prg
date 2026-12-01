// Generated Code Do Not Modify
// package org.allbinary.game.graphics.hud
#include "hbclass.ch"

CREATE CLASS HudGraphicsPosition INHERIT JObject
   VAR f_anchor INIT 0
   VAR f_point
   METHOD initFields_HudGraphicsPosition()
   METHOD jinit_HudGraphicsPosition_2(l_point, l_anchor)
   METHOD getAnchor_0()
   METHOD setAnchor_1(l_anchor)
   METHOD getPoint_0()
   METHOD setPoint_1(l_point)
ENDCLASS

CREATE CLASS HudGraphicsPosition_jstatics
   VAR f_NULL_HUD_GRAPHICS_POSITION
   METHOD jclinit()
ENDCLASS

FUNCTION HudGraphicsPosition_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HudGraphicsPosition_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HudGraphicsPosition_jstatics
    ::f_NULL_HUD_GRAPHICS_POSITION := HudGraphicsPosition():jinit_HudGraphicsPosition_2( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, 9 )
   RETURN Self

METHOD initFields_HudGraphicsPosition() CLASS HudGraphicsPosition
   HudGraphicsPosition_jcls()
    ::f_point := PointFactory_jcls():getInstance_0():f_ZERO_ZERO
   RETURN Self

    
METHOD jinit_HudGraphicsPosition_2(l_point, l_anchor) CLASS HudGraphicsPosition
   ::JObject:jinit_JObject_0()
   ::initFields_HudGraphicsPosition()
        ::setAnchor_1( l_anchor )
        ::setPoint_1( l_point )
   RETURN Self

    
METHOD getAnchor_0() CLASS HudGraphicsPosition
        RETURN Self:f_anchor

    
METHOD setAnchor_1(l_anchor) CLASS HudGraphicsPosition
        Self:f_anchor := l_anchor
    RETURN NIL

    
METHOD getPoint_0() CLASS HudGraphicsPosition
        RETURN Self:f_point

    
METHOD setPoint_1(l_point) CLASS HudGraphicsPosition
        Self:f_point := l_point
    RETURN NIL



