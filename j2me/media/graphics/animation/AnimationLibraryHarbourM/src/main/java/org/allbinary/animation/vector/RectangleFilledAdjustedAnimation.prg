// Generated Code Do Not Modify
// package org.allbinary.animation.vector
#include "hbclass.ch"

CREATE CLASS RectangleFilledAdjustedAnimation INHERIT RectangleFilledAnimation
   VAR f_offsetX INIT 0
   VAR f_offsetY INIT 0
   MESSAGE initFields_RectangleFilledAdjustedAnimation METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RectangleFilledAdjustedAnimation_5 METHOD jm2(l_width, l_height, l_offsetX, l_offsetY, l_basicColor)
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD setOffsetX_1(l_offsetX)
   METHOD setOffsetY_1(l_offsetY)
   METHOD getBasicColorP_0()
   METHOD setBasicColorP_1(l_basicColor)
ENDCLASS

CREATE CLASS RectangleFilledAdjustedAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RectangleFilledAdjustedAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RectangleFilledAdjustedAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RectangleFilledAdjustedAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS RectangleFilledAdjustedAnimation
   RectangleFilledAdjustedAnimation_jcls()
   RETURN Self

METHOD jifaces() CLASS RectangleFilledAdjustedAnimation
   RETURN " ColorCompositeInterface " + ::RectangleFilledAnimation:jifaces()

    
METHOD jm2(l_width, l_height, l_offsetX, l_offsetY, l_basicColor) CLASS RectangleFilledAdjustedAnimation
        ::RectangleFilledAnimation:jinit_RectangleFilledAnimation_3( l_width, l_height, l_basicColor )
        ::initFields_RectangleFilledAdjustedAnimation()
        Self:f_offsetX := l_offsetX
        Self:f_offsetY := l_offsetY
        ::setBasicColorP_1( l_basicColor )
   RETURN Self

    
METHOD nextFrame_0() CLASS RectangleFilledAdjustedAnimation
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS RectangleFilledAdjustedAnimation
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
        ::RectangleFilledAnimation:paintXY_3( l_graphics, JR_I32( l_x + Self:f_offsetX ), JR_I32( l_y + Self:f_offsetY ) )
    RETURN NIL

    
METHOD setOffsetX_1(l_offsetX) CLASS RectangleFilledAdjustedAnimation
        Self:f_offsetX := l_offsetX
    RETURN NIL

    
METHOD setOffsetY_1(l_offsetY) CLASS RectangleFilledAdjustedAnimation
        Self:f_offsetY := l_offsetY
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS RectangleFilledAdjustedAnimation
        RETURN ::RectangleFilledAnimation:getBasicColorP_0()

    
METHOD setBasicColorP_1(l_basicColor) CLASS RectangleFilledAdjustedAnimation
        ::RectangleFilledAnimation:setBasicColorP_1( l_basicColor )
    RETURN NIL



