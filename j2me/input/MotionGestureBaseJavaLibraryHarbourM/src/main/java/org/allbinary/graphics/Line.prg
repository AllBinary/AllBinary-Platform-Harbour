// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS Line INHERIT JObject
   VAR f_p1
   VAR f_p2
   VAR f_deltaX INIT 0.0
   VAR f_deltaY INIT 0.0
   METHOD initFields_Line()
   METHOD jinit_Line_2(l_p1, l_p2)
   METHOD getGradient_0()
   METHOD update_0()
   METHOD getDeltaX_0()
   METHOD getDeltaY_0()
   METHOD getP1_0()
   METHOD getP2_0()
   METHOD setP1_1(l_p1)
   METHOD setP2_1(l_p2)
ENDCLASS

CREATE CLASS Line_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Line_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Line_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Line_jstatics
   RETURN Self

METHOD initFields_Line() CLASS Line
   Line_jcls()
   RETURN Self

    
METHOD jinit_Line_2(l_p1, l_p2) CLASS Line
   ::JObject:jinit_JObject_0()
   ::initFields_Line()
        Self:f_p1 := PointFactory_jcls():getInstance_0():f_ZERO_ZERO
        Self:f_p2 := Self:f_p1
        ::setP1_1( l_p1 )
        ::setP2_1( l_p2 )
   RETURN Self

    
METHOD getGradient_0() CLASS Line
        RETURN JR_FDiv( ::getDeltaY_0(), ::getDeltaX_0() )

    
METHOD update_0() CLASS Line
        Self:f_deltaX := ( JR_D( ::getP1_0():getX_0() ) - JR_D( ::getP2_0():getX_0() ) )
        Self:f_deltaY := ( JR_D( ::getP1_0():getY_0() ) - JR_D( ::getP2_0():getY_0() ) )
    RETURN NIL

    
METHOD getDeltaX_0() CLASS Line
        RETURN Self:f_deltaX

    
METHOD getDeltaY_0() CLASS Line
        RETURN Self:f_deltaY

    
METHOD getP1_0() CLASS Line
        RETURN Self:f_p1

    
METHOD getP2_0() CLASS Line
        RETURN Self:f_p2

    
METHOD setP1_1(l_p1) CLASS Line
        Self:f_p1 := l_p1
        ::update_0()
    RETURN NIL

    
METHOD setP2_1(l_p2) CLASS Line
        Self:f_p2 := l_p2
        ::update_0()
    RETURN NIL



