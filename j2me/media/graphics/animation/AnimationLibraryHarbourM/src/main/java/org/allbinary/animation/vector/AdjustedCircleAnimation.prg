// Generated Code Do Not Modify
// package org.allbinary.animation.vector
#include "hbclass.ch"

CREATE CLASS AdjustedCircleAnimation INHERIT CircleAnimation
   VAR f_xAdjustment INIT 0
   VAR f_yAdjustment INIT 0
   METHOD initFields_AdjustedCircleAnimation()
   METHOD jinit_AdjustedCircleAnimation_3(l_width, l_height, l_basicColor)
   METHOD initXY_2(l_xAdjustment, l_yAdjustment)
   METHOD init_1(l_innerWidth)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS AdjustedCircleAnimation_jstatics
   METHOD jclinit()
   METHOD createAnimation_5(l_width, l_height, l_xAdjustment, l_yAdjustment, l_basicColor)
   METHOD createW_4(l_width, l_height, l_innerWidth, l_basicColor)
ENDCLASS

FUNCTION AdjustedCircleAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdjustedCircleAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdjustedCircleAnimation_jstatics
   RETURN Self

METHOD initFields_AdjustedCircleAnimation() CLASS AdjustedCircleAnimation
   AdjustedCircleAnimation_jcls()
   RETURN Self

    
METHOD createAnimation_5(l_width, l_height, l_xAdjustment, l_yAdjustment, l_basicColor) CLASS AdjustedCircleAnimation_jstatics
   LOCAL l_adjustedCircleAnimation
        l_adjustedCircleAnimation := AdjustedCircleAnimation():jinit_AdjustedCircleAnimation_3( l_width, l_height, l_basicColor )
        l_adjustedCircleAnimation:initXY_2( l_xAdjustment, l_yAdjustment )
        RETURN l_adjustedCircleAnimation

    
METHOD createW_4(l_width, l_height, l_innerWidth, l_basicColor) CLASS AdjustedCircleAnimation_jstatics
   LOCAL l_adjustedCircleAnimation
        l_adjustedCircleAnimation := AdjustedCircleAnimation():jinit_AdjustedCircleAnimation_3( l_width, l_height, l_basicColor )
        l_adjustedCircleAnimation:init_1( l_innerWidth )
        RETURN l_adjustedCircleAnimation

    
METHOD jinit_AdjustedCircleAnimation_3(l_width, l_height, l_basicColor) CLASS AdjustedCircleAnimation
        ::CircleAnimation:jinit_CircleAnimation_3( l_width, l_height, l_basicColor )
        ::initFields_AdjustedCircleAnimation()
   RETURN Self

    
METHOD initXY_2(l_xAdjustment, l_yAdjustment) CLASS AdjustedCircleAnimation
        Self:f_xAdjustment := l_xAdjustment
        Self:f_yAdjustment := l_yAdjustment
    RETURN NIL

    
METHOD init_1(l_innerWidth) CLASS AdjustedCircleAnimation
   LOCAL l_widthPortion
        IF AndroidUtil_jcls():isAndroid_0()
            l_widthPortion := (JR_IDiv( (JR_I32( (JR_IDiv( l_innerWidth, 3 )) * 10 )), 7 ))
            Self:f_xAdjustment := ( - ( (( (hb_bitShift( Self:f_width, - hb_bitAnd( 1, 31 ) )) - l_widthPortion )) ) )
            Self:f_yAdjustment := Self:f_xAdjustment
        ELSE
            Self:f_xAdjustment := ( - ( (( (hb_bitShift( Self:f_width, - hb_bitAnd( 1, 31 ) )) - l_innerWidth )) ) )
            Self:f_yAdjustment := Self:f_xAdjustment
        ENDIF
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS AdjustedCircleAnimation
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, ::getBasicColorP_0(), ::getColor_0() )
        l_graphics:drawArc_6( JR_I32( l_x + Self:f_xAdjustment ), JR_I32( l_y + Self:f_yAdjustment ), Self:f_width, Self:f_height, 0, Self:f_TOTAL_ANGLE )
    RETURN NIL



