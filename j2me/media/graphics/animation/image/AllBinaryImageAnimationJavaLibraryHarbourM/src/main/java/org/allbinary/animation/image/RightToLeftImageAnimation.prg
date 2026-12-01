// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS RightToLeftImageAnimation INHERIT ImageSegmentAnimation
   VAR f_startWidth INIT 0
   VAR f_currentWidth INIT 0
   VAR f_anchor INIT 0
   METHOD initFields_RightToLeftImageAnimation()
   METHOD jinit_RightToLeftImageAnimation_2(l_image, l_animationBehavior)
   METHOD nextFrame_0()
   METHOD previousFrame_0()
   METHOD setFrame_1(l_index)
   METHOD update_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS RightToLeftImageAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RightToLeftImageAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RightToLeftImageAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RightToLeftImageAnimation_jstatics
   RETURN Self

METHOD initFields_RightToLeftImageAnimation() CLASS RightToLeftImageAnimation
   RightToLeftImageAnimation_jcls()
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD jinit_RightToLeftImageAnimation_2(l_image, l_animationBehavior) CLASS RightToLeftImageAnimation
        ::ImageSegmentAnimation:jinit_ImageSegmentAnimation_3( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_animationBehavior )
        ::initFields_RightToLeftImageAnimation()
        ::setFrame_1( JR_I32( ::getSize_0() - 1 ) )
   RETURN Self

    
METHOD nextFrame_0() CLASS RightToLeftImageAnimation
        ::ImageSegmentAnimation:previousFrame_0()
        ::update_0()
    RETURN NIL

    
METHOD previousFrame_0() CLASS RightToLeftImageAnimation
        ::ImageSegmentAnimation:nextFrame_0()
        ::update_0()
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS RightToLeftImageAnimation
        ::ImageSegmentAnimation:setFrame_1( l_index )
        ::update_0()
    RETURN NIL

    
METHOD update_0() CLASS RightToLeftImageAnimation
        Self:f_startWidth := JR_IDiv( JR_I32( ::getDrawWidth_0() * ::getFrame_0() ), ::getSize_0() )
        Self:f_currentWidth := JR_I32( ::getDrawWidth_0() - Self:f_startWidth )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS RightToLeftImageAnimation
        l_graphics:drawRegion_9( ::getImage_0(), Self:f_startWidth, ::getStartY_0(), Self:f_currentWidth, ::getDrawHeight_0(), Sprite_jcls():f_TRANS_NONE, JR_I32( l_x + Self:f_startWidth ), l_y, Self:f_anchor )
    RETURN NIL



