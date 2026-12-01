// Generated Code Do Not Modify
// package org.allbinary.animation.vector
#include "hbclass.ch"

CREATE CLASS CircleAnimation INHERIT Animation
   VAR f_TOTAL_ANGLE INIT 0
   VAR f_width INIT 0
   VAR f_height INIT 0
   METHOD initFields_CircleAnimation()
   METHOD jifaces()
   METHOD jinit_CircleAnimation_3(l_width, l_height, l_basicColor)
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD getBasicColorP_0()
   METHOD setBasicColorP_1(l_basicColor)
ENDCLASS

CREATE CLASS CircleAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CircleAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CircleAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CircleAnimation_jstatics
   RETURN Self

METHOD initFields_CircleAnimation() CLASS CircleAnimation
   CircleAnimation_jcls()
    ::f_TOTAL_ANGLE := JR_D2I( AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE )
   RETURN Self

METHOD jifaces() CLASS CircleAnimation
   RETURN " ColorCompositeInterface " + ::Animation:jifaces()

    
METHOD jinit_CircleAnimation_3(l_width, l_height, l_basicColor) CLASS CircleAnimation
   ::Animation:jinit_Animation_0()
   ::initFields_CircleAnimation()
        Self:f_width := l_width
        Self:f_height := l_height
        ::setBasicColorP_1( l_basicColor )
   RETURN Self

    
METHOD nextFrame_0() CLASS CircleAnimation
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS CircleAnimation
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
        l_graphics:drawArc_6( l_x, l_y, Self:f_width, Self:f_height, 0, Self:f_TOTAL_ANGLE )
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS CircleAnimation
        RETURN ::Animation:getBasicColorP_0()

    
METHOD setBasicColorP_1(l_basicColor) CLASS CircleAnimation
        ::Animation:setBasicColorP_1( l_basicColor )
    RETURN NIL



