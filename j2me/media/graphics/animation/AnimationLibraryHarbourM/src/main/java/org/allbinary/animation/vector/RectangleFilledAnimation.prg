// Generated Code Do Not Modify
// package org.allbinary.animation.vector
#include "hbclass.ch"

CREATE CLASS RectangleFilledAnimation INHERIT Animation
   VAR f_widthP INIT 0
   VAR f_heightP INIT 0
   METHOD initFields_RectangleFilledAnimation()
   METHOD jifaces()
   METHOD jinit_RectangleFilledAnimation_3(l_width, l_height, l_basicColor)
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD setWidth_1(l_width)
   METHOD setHeight_1(l_height)
   METHOD getBasicColorP_0()
   METHOD setBasicColorP_1(l_basicColor)
ENDCLASS

CREATE CLASS RectangleFilledAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RectangleFilledAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RectangleFilledAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RectangleFilledAnimation_jstatics
   RETURN Self

METHOD initFields_RectangleFilledAnimation() CLASS RectangleFilledAnimation
   RectangleFilledAnimation_jcls()
   RETURN Self

METHOD jifaces() CLASS RectangleFilledAnimation
   RETURN " ColorCompositeInterface " + ::Animation:jifaces()

    
METHOD jinit_RectangleFilledAnimation_3(l_width, l_height, l_basicColor) CLASS RectangleFilledAnimation
   ::Animation:jinit_Animation_0()
   ::initFields_RectangleFilledAnimation()
        Self:f_widthP := l_width
        Self:f_heightP := l_height
        ::setBasicColorP_1( l_basicColor )
   RETURN Self

    
METHOD nextFrame_0() CLASS RectangleFilledAnimation
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS RectangleFilledAnimation
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
        l_graphics:fillRect_4( l_x, l_y, Self:f_widthP, Self:f_heightP )
    RETURN NIL

    
METHOD setWidth_1(l_width) CLASS RectangleFilledAnimation
        Self:f_widthP := l_width
    RETURN NIL

    
METHOD setHeight_1(l_height) CLASS RectangleFilledAnimation
        Self:f_heightP := l_height
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS RectangleFilledAnimation
        RETURN ::Animation:getBasicColorP_0()

    
METHOD setBasicColorP_1(l_basicColor) CLASS RectangleFilledAnimation
        ::Animation:setBasicColorP_1( l_basicColor )
    RETURN NIL



