// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS TopToBottomImageAnimation INHERIT ImageSegmentAnimation
   VAR f_currentHeight INIT 0
   VAR f_anchor INIT 0
   METHOD initFields_TopToBottomImageAnimation()
   METHOD jinit_TopToBottomImageAnimation_3(l_image, l_sequenceArray, l_animationBehavior)
   METHOD nextFrame_0()
   METHOD previousFrame_0()
   METHOD setFrame_1(l_index)
   METHOD update_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS TopToBottomImageAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TopToBottomImageAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TopToBottomImageAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TopToBottomImageAnimation_jstatics
   RETURN Self

METHOD initFields_TopToBottomImageAnimation() CLASS TopToBottomImageAnimation
   TopToBottomImageAnimation_jcls()
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD jinit_TopToBottomImageAnimation_3(l_image, l_sequenceArray, l_animationBehavior) CLASS TopToBottomImageAnimation
        ::ImageSegmentAnimation:jinit_ImageSegmentAnimation_3( l_image, l_sequenceArray, l_animationBehavior )
        ::initFields_TopToBottomImageAnimation()
        Self:f_currentHeight := 0
        IF ( JR_Eq( ::getSequence_0()[ 1 ], JR_I32( - ( 1 ) ) ) )
            ::setFrame_1( JR_I32( ::getSize_0() - 1 ) )
        ENDIF
   RETURN Self

    
METHOD nextFrame_0() CLASS TopToBottomImageAnimation
        IF ( JR_Eq( ::getSequence_0()[ 1 ], JR_I32( - ( 1 ) ) ) )
            ::ImageSegmentAnimation:previousFrame_0()
        ELSE
            ::ImageSegmentAnimation:nextFrame_0()
        ENDIF
        ::update_0()
    RETURN NIL

    
METHOD previousFrame_0() CLASS TopToBottomImageAnimation
        IF ( JR_Eq( ::getSequence_0()[ 1 ], JR_I32( - ( 1 ) ) ) )
            ::ImageSegmentAnimation:nextFrame_0()
        ELSE
            ::ImageSegmentAnimation:previousFrame_0()
        ENDIF
        ::update_0()
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS TopToBottomImageAnimation
        ::ImageSegmentAnimation:setFrame_1( l_index )
        ::update_0()
    RETURN NIL

    
METHOD update_0() CLASS TopToBottomImageAnimation
        Self:f_currentHeight := JR_IDiv( JR_I32( ::getDrawHeight_0() * ::getFrame_0() ), ::getSize_0() )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS TopToBottomImageAnimation
        l_graphics:drawRegion_9( ::getImage_0(), ::getStartX_0(), ::getStartY_0(), ::getDrawWidth_0(), Self:f_currentHeight, Sprite_jcls():f_TRANS_NONE, l_x, l_y, Self:f_anchor )
    RETURN NIL



