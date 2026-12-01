// Generated Code Do Not Modify
// package org.allbinary.animation.vector
#include "hbclass.ch"

CREATE CLASS LineAnimation INHERIT Animation
   VAR f_newLine
   VAR f_tempLine
   VAR f_line
   METHOD initFields_LineAnimation()
   METHOD jifaces()
   METHOD jinit_LineAnimation_1(l_basicColor)
   METHOD init_2(l_x, l_y)
   METHOD setPosition_3(l_x, l_y, l_z)
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD nextFrame_0()
   METHOD getBasicColorP_0()
   METHOD setBasicColorP_1(l_basicColor)
ENDCLASS

CREATE CLASS LineAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LineAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LineAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LineAnimation_jstatics
   RETURN Self

METHOD initFields_LineAnimation() CLASS LineAnimation
   LineAnimation_jcls()
    ::f_newLine := JR_NewArray2( 2, 2, 0 )
    ::f_tempLine := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY_ARRAY
    ::f_line := JR_NewArray2( 2, 2, 0 )
   RETURN Self

METHOD jifaces() CLASS LineAnimation
   RETURN " ColorCompositeInterface PositionInterface " + ::Animation:jifaces()

    
METHOD jinit_LineAnimation_1(l_basicColor) CLASS LineAnimation
   ::Animation:jinit_Animation_0()
   ::initFields_LineAnimation()
        ::setBasicColorP_1( l_basicColor )
   RETURN Self

    
METHOD init_2(l_x, l_y) CLASS LineAnimation
        Self:f_newLine[ 1 ][ 1 ] := l_x
        Self:f_newLine[ 1 ][ 2 ] := l_y
        Self:f_newLine[ 2 ][ 1 ] := l_x
        Self:f_newLine[ 2 ][ 2 ] := l_y
        Self:f_tempLine := Self:f_line
        Self:f_line := Self:f_newLine
        Self:f_newLine := Self:f_tempLine
    RETURN NIL

    
METHOD setPosition_3(l_x, l_y, l_z) CLASS LineAnimation
        Self:f_newLine[ 1 ][ 1 ] := Self:f_line[ 2 ][ 1 ]
        Self:f_newLine[ 1 ][ 2 ] := Self:f_line[ 2 ][ 2 ]
        Self:f_newLine[ 2 ][ 1 ] := l_x
        Self:f_newLine[ 2 ][ 2 ] := l_y
        Self:f_tempLine := Self:f_line
        Self:f_line := Self:f_newLine
        Self:f_newLine := Self:f_tempLine
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS LineAnimation
   LOCAL l_currentLine
        l_currentLine := Self:f_line
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
        l_graphics:drawLine_4( l_currentLine[ 1 ][ 1 ], l_currentLine[ 1 ][ 2 ], l_currentLine[ 2 ][ 1 ], l_currentLine[ 2 ][ 2 ] )
    RETURN NIL

    
METHOD nextFrame_0() CLASS LineAnimation
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS LineAnimation
        RETURN ::Animation:getBasicColorP_0()

    
METHOD setBasicColorP_1(l_basicColor) CLASS LineAnimation
        ::Animation:setBasicColorP_1( l_basicColor )
    RETURN NIL



