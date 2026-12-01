// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS GPoint INHERIT JObject
   VAR f_x INIT 0
   VAR f_y INIT 0
   VAR f_z INIT 0
   METHOD initFields_GPoint()
   METHOD jinit_GPoint_3(l_x, l_y, l_z)
   METHOD getX_0()
   METHOD getY_0()
   METHOD getZ_0()
   METHOD getRawX_0()
   METHOD getRawY_0()
   METHOD getRawZ_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS GPoint_jstatics
   VAR f_POINT_LABEL INIT e"Point: "
   METHOD jclinit()
   METHOD getInstance_1(l_point)
   METHOD toStringStatic_3(l_x, l_y, l_z)
ENDCLASS

FUNCTION GPoint_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GPoint_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GPoint_jstatics
   RETURN Self

METHOD initFields_GPoint() CLASS GPoint
   GPoint_jcls()
   RETURN Self

    
METHOD getInstance_1(l_point) CLASS GPoint_jstatics
        RETURN GPoint():jinit_GPoint_3( l_point:getX_0(), l_point:getY_0(), l_point:getZ_0() )

    
METHOD jinit_GPoint_3(l_x, l_y, l_z) CLASS GPoint
   ::JObject:jinit_JObject_0()
   ::initFields_GPoint()
        Self:f_x := l_x
        Self:f_y := l_y
        Self:f_z := l_z
   RETURN Self

    
METHOD getX_0() CLASS GPoint
        RETURN Self:f_x

    
METHOD getY_0() CLASS GPoint
        RETURN Self:f_y

    
METHOD getZ_0() CLASS GPoint
        RETURN Self:f_z

    
METHOD getRawX_0() CLASS GPoint
        RETURN Self:f_x

    
METHOD getRawY_0() CLASS GPoint
        RETURN Self:f_y

    
METHOD getRawZ_0() CLASS GPoint
        RETURN Self:f_z

    
METHOD toString_0() CLASS GPoint
        RETURN GPoint_jcls():toStringStatic_3( ::getX_0(), ::getY_0(), ::getZ_0() )

    
METHOD toStringStatic_3(l_x, l_y, l_z) CLASS GPoint_jstatics
   LOCAL l_stringBuffer, l_positionStrings
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_positionStrings := PositionStrings_jcls():getInstance_0()
        l_stringBuffer:append_1( GPoint_jcls():f_POINT_LABEL )
        l_stringBuffer:append_1( l_positionStrings:f_X_LABEL )
        l_stringBuffer:appendint_1( l_x )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_Y_LABEL )
        l_stringBuffer:appendint_1( l_y )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_Z_LABEL )
        l_stringBuffer:appendint_1( l_z )
        RETURN l_stringBuffer:toString_0()



