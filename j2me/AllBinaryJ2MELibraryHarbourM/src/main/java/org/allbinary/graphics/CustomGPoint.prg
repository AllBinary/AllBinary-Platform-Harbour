// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS CustomGPoint INHERIT GPoint
   VAR f_cx INIT 0
   VAR f_cy INIT 0
   VAR f_cz INIT 0
   METHOD initFields_CustomGPoint()
   METHOD jinit_CustomGPoint_3(l_x, l_y, l_z)
   METHOD setX_1(l_x)
   METHOD getX_0()
   METHOD setY_1(l_y)
   METHOD getY_0()
   METHOD setZ_1(l_z)
   METHOD getZ_0()
ENDCLASS

CREATE CLASS CustomGPoint_jstatics
   VAR f_NULL_CUSTOM_POINT
   METHOD jclinit()
   METHOD getInstance_1(l_point)
   METHOD getInstance3_2(l_x, l_y)
ENDCLASS

FUNCTION CustomGPoint_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomGPoint_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomGPoint_jstatics
    ::f_NULL_CUSTOM_POINT := CustomGPoint():jinit_CustomGPoint_3( 0, 0, 0 )
   RETURN Self

METHOD initFields_CustomGPoint() CLASS CustomGPoint
   CustomGPoint_jcls()
   RETURN Self

    
METHOD getInstance_1(l_point) CLASS CustomGPoint_jstatics
        RETURN CustomGPoint():jinit_CustomGPoint_3( l_point:getX_0(), l_point:getY_0(), l_point:getZ_0() )

    
METHOD getInstance3_2(l_x, l_y) CLASS CustomGPoint_jstatics
        RETURN CustomGPoint():jinit_CustomGPoint_3( l_x, l_y, 3 )

    
METHOD jinit_CustomGPoint_3(l_x, l_y, l_z) CLASS CustomGPoint
        ::GPoint:jinit_GPoint_3( l_x, l_y, l_z )
        ::initFields_CustomGPoint()
   RETURN Self

    
METHOD setX_1(l_x) CLASS CustomGPoint
        Self:f_cx := l_x
    RETURN NIL

    
METHOD getX_0() CLASS CustomGPoint
        RETURN Self:f_cx

    
METHOD setY_1(l_y) CLASS CustomGPoint
        Self:f_cy := l_y
    RETURN NIL

    
METHOD getY_0() CLASS CustomGPoint
        RETURN Self:f_cy

    
METHOD setZ_1(l_z) CLASS CustomGPoint
        Self:f_cz := l_z
    RETURN NIL

    
METHOD getZ_0() CLASS CustomGPoint
        RETURN Self:f_cz



