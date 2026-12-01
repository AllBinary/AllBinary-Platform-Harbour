// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageAnimation INHERIT IndexedAnimation
   VAR f_image
   VAR f_anchor INIT 0
   METHOD initFields_ImageAnimation()
   METHOD jinit_ImageAnimation_2(l_image, l_animationBehavior)
   METHOD getAnimationSize_0()
   METHOD nextFrame_0()
   METHOD previousFrame_0()
   METHOD setFrame_1(l_index)
   METHOD getFrame_0()
   METHOD getSize_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD getImage_0()
   METHOD close_0()
   METHOD finalize_0()
ENDCLASS

CREATE CLASS ImageAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageAnimation_jstatics
   RETURN Self

METHOD initFields_ImageAnimation() CLASS ImageAnimation
   ImageAnimation_jcls()
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD jinit_ImageAnimation_2(l_image, l_animationBehavior) CLASS ImageAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_ImageAnimation()
        Self:f_image := l_image
   RETURN Self

    
METHOD getAnimationSize_0() CLASS ImageAnimation
        RETURN ::getSize_0()

    
METHOD nextFrame_0() CLASS ImageAnimation
    RETURN NIL

    
METHOD previousFrame_0() CLASS ImageAnimation
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS ImageAnimation
    RETURN NIL

    
METHOD getFrame_0() CLASS ImageAnimation
        RETURN 0

    
METHOD getSize_0() CLASS ImageAnimation
        RETURN 1

    
METHOD setSequence_1(l_sequence) CLASS ImageAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS ImageAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS ImageAnimation
        l_graphics:drawImage_4( Self:f_image, l_x, l_y, Self:f_anchor )
    RETURN NIL

    
METHOD getImage_0() CLASS ImageAnimation
        RETURN Self:f_image

    
METHOD close_0() CLASS ImageAnimation
        DisposalUtil_jcls():getInstance_0():disposeImage_1( Self:f_image )
    RETURN NIL

    
METHOD finalize_0() CLASS ImageAnimation
        DisposalUtil_jcls():getInstance_0():disposeImage_1( Self:f_image )
    RETURN NIL



