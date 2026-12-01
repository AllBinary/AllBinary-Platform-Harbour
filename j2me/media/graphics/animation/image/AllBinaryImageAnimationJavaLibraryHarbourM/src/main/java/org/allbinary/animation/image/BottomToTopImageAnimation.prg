// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS BottomToTopImageAnimation INHERIT ImageSegmentAnimation
   VAR f_startHeight INIT 0
   VAR f_currentHeight INIT 0
   VAR f_anchor INIT 0
   METHOD initFields_BottomToTopImageAnimation()
   METHOD jinit_BottomToTopImageAnimation_2(l_image, l_animationBehavior)
   METHOD nextFrame_0()
   METHOD previousFrame_0()
   METHOD setFrame_1(l_index)
   METHOD update_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS BottomToTopImageAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BottomToTopImageAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BottomToTopImageAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BottomToTopImageAnimation_jstatics
   RETURN Self

METHOD initFields_BottomToTopImageAnimation() CLASS BottomToTopImageAnimation
   BottomToTopImageAnimation_jcls()
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD jinit_BottomToTopImageAnimation_2(l_image, l_animationBehavior) CLASS BottomToTopImageAnimation
        ::ImageSegmentAnimation:jinit_ImageSegmentAnimation_3( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_animationBehavior )
        ::initFields_BottomToTopImageAnimation()
        ::setFrame_1( JR_I32( ::getSize_0() - 1 ) )
   RETURN Self

    
METHOD nextFrame_0() CLASS BottomToTopImageAnimation
        ::ImageSegmentAnimation:previousFrame_0()
        ::update_0()
    RETURN NIL

    
METHOD previousFrame_0() CLASS BottomToTopImageAnimation
        ::ImageSegmentAnimation:nextFrame_0()
        ::update_0()
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS BottomToTopImageAnimation
        ::ImageSegmentAnimation:setFrame_1( l_index )
        ::update_0()
    RETURN NIL

    
METHOD update_0() CLASS BottomToTopImageAnimation
        Self:f_startHeight := JR_IDiv( JR_I32( ::getDrawHeight_0() * ::getFrame_0() ), ::getSize_0() )
        Self:f_currentHeight := JR_I32( ::getDrawHeight_0() - Self:f_startHeight )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS BottomToTopImageAnimation
        l_graphics:drawRegion_9( ::getImage_0(), ::getStartX_0(), Self:f_startHeight, ::getDrawWidth_0(), Self:f_currentHeight, Sprite_jcls():f_TRANS_NONE, l_x, JR_I32( l_y + Self:f_startHeight ), Self:f_anchor )
    RETURN NIL



