// Generated Code Do Not Modify
// package org.allbinary.animation.vector
#include "hbclass.ch"

CREATE CLASS RectangleAdjustedAnimation INHERIT Animation
   VAR f_width INIT 0
   VAR f_height INIT 0
   VAR f_offsetX INIT 0
   VAR f_offsetY INIT 0
   MESSAGE initFields_RectangleAdjustedAnimation METHOD jm1()
   METHOD jifaces()
   METHOD jinit_RectangleAdjustedAnimation_5(l_width, l_height, l_offsetX, l_offsetY, l_basicColor)
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD setWidth_1(l_width)
   METHOD setHeight_1(l_height)
   METHOD setOffsetX_1(l_offsetX)
   METHOD setOffsetY_1(l_offsetY)
   METHOD getBasicColorP_0()
   METHOD setBasicColorP_1(l_basicColor)
ENDCLASS

CREATE CLASS RectangleAdjustedAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RectangleAdjustedAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RectangleAdjustedAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RectangleAdjustedAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS RectangleAdjustedAnimation
   RectangleAdjustedAnimation_jcls()
   RETURN Self

METHOD jifaces() CLASS RectangleAdjustedAnimation
   RETURN " ColorCompositeInterface " + ::Animation:jifaces()

    
METHOD jinit_RectangleAdjustedAnimation_5(l_width, l_height, l_offsetX, l_offsetY, l_basicColor) CLASS RectangleAdjustedAnimation
   ::Animation:jinit_Animation_0()
   ::initFields_RectangleAdjustedAnimation()
        Self:f_width := l_width
        Self:f_height := l_height
        Self:f_offsetX := l_offsetX
        Self:f_offsetY := l_offsetY
        ::setBasicColorP_1( l_basicColor )
   RETURN Self

    
METHOD nextFrame_0() CLASS RectangleAdjustedAnimation
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS RectangleAdjustedAnimation
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
        l_graphics:drawRect_4( JR_I32( l_x + Self:f_offsetX ), JR_I32( l_y + Self:f_offsetY ), Self:f_width, Self:f_height )
    RETURN NIL

    
METHOD setWidth_1(l_width) CLASS RectangleAdjustedAnimation
        Self:f_width := l_width
    RETURN NIL

    
METHOD setHeight_1(l_height) CLASS RectangleAdjustedAnimation
        Self:f_height := l_height
    RETURN NIL

    
METHOD setOffsetX_1(l_offsetX) CLASS RectangleAdjustedAnimation
        Self:f_offsetX := l_offsetX
    RETURN NIL

    
METHOD setOffsetY_1(l_offsetY) CLASS RectangleAdjustedAnimation
        Self:f_offsetY := l_offsetY
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS RectangleAdjustedAnimation
        RETURN ::Animation:getBasicColorP_0()

    
METHOD setBasicColorP_1(l_basicColor) CLASS RectangleAdjustedAnimation
        ::Animation:setBasicColorP_1( l_basicColor )
    RETURN NIL



