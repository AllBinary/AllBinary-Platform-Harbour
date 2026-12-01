// Generated Code Do Not Modify
// package org.allbinary.animation.vector
#include "hbclass.ch"

CREATE CLASS CircleFilledAnimation INHERIT Animation
   VAR f_width INIT 0
   VAR f_height INIT 0
   METHOD initFields_CircleFilledAnimation()
   METHOD jifaces()
   METHOD jinit_CircleFilledAnimation_3(l_width, l_height, l_basicColor)
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD getBasicColorP_0()
   METHOD setBasicColorP_1(l_basicColor)
ENDCLASS

CREATE CLASS CircleFilledAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CircleFilledAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CircleFilledAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CircleFilledAnimation_jstatics
   RETURN Self

METHOD initFields_CircleFilledAnimation() CLASS CircleFilledAnimation
   CircleFilledAnimation_jcls()
   RETURN Self

METHOD jifaces() CLASS CircleFilledAnimation
   RETURN " ColorCompositeInterface " + ::Animation:jifaces()

    
METHOD jinit_CircleFilledAnimation_3(l_width, l_height, l_basicColor) CLASS CircleFilledAnimation
        ::Animation:jinit_Animation_0(  )
        ::initFields_CircleFilledAnimation()
        Self:f_width := l_width
        Self:f_height := l_height
        ::setBasicColorP_1( l_basicColor )
   RETURN Self

    
METHOD nextFrame_0() CLASS CircleFilledAnimation
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS CircleFilledAnimation
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
        l_graphics:fillRect_4( l_x, l_y, Self:f_width, Self:f_height )
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS CircleFilledAnimation
        RETURN ::Animation:getBasicColorP_0()

    
METHOD setBasicColorP_1(l_basicColor) CLASS CircleFilledAnimation
        ::Animation:setBasicColorP_1( l_basicColor )
    RETURN NIL



