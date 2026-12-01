// Generated Code Do Not Modify
// package org.allbinary.animation.vector
#include "hbclass.ch"

CREATE CLASS RectangleAnimation INHERIT Animation
   VAR f_width INIT 0
   VAR f_height INIT 0
   METHOD initFields_RectangleAnimation()
   METHOD jifaces()
   METHOD jinit_RectangleAnimation_3(l_width, l_height, l_basicColor)
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD setWidth_1(l_width)
   METHOD setHeight_1(l_height)
   METHOD getBasicColorP_0()
   METHOD setBasicColorP_1(l_basicColor)
ENDCLASS

CREATE CLASS RectangleAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RectangleAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RectangleAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RectangleAnimation_jstatics
   RETURN Self

METHOD initFields_RectangleAnimation() CLASS RectangleAnimation
   RectangleAnimation_jcls()
   RETURN Self

METHOD jifaces() CLASS RectangleAnimation
   RETURN " ColorCompositeInterface " + ::Animation:jifaces()

    
METHOD jinit_RectangleAnimation_3(l_width, l_height, l_basicColor) CLASS RectangleAnimation
   ::Animation:jinit_Animation_0()
   ::initFields_RectangleAnimation()
        Self:f_width := l_width
        Self:f_height := l_height
        ::setBasicColorP_1( l_basicColor )
   RETURN Self

    
METHOD nextFrame_0() CLASS RectangleAnimation
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS RectangleAnimation
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
        l_graphics:drawRect_4( l_x, l_y, Self:f_width, Self:f_height )
    RETURN NIL

    
METHOD setWidth_1(l_width) CLASS RectangleAnimation
        Self:f_width := l_width
    RETURN NIL

    
METHOD setHeight_1(l_height) CLASS RectangleAnimation
        Self:f_height := l_height
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS RectangleAnimation
        RETURN ::Animation:getBasicColorP_0()

    
METHOD setBasicColorP_1(l_basicColor) CLASS RectangleAnimation
        ::Animation:setBasicColorP_1( l_basicColor )
    RETURN NIL



