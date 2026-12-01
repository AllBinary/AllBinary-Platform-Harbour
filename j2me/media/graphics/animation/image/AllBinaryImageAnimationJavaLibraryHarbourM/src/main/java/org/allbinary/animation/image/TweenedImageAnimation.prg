// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS TweenedImageAnimation INHERIT IndexedAnimation
   VAR f_image
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   VAR f_totalFrames INIT 0
   VAR f_circularIndexUtil
   VAR f_anchor INIT 0
   METHOD initFields_TweenedImageAnimation()
   METHOD jinit_TweenedImageAnimation_5(l_image, l_dx, l_dy, l_totalFrames, l_animationBehavior)
   METHOD getAnimationSize_0()
   METHOD nextFrame_0()
   METHOD previousFrame_0()
   METHOD setFrame_1(l_index)
   METHOD getFrame_0()
   METHOD getSize_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD close_0()
   METHOD finalize_0()
ENDCLASS

CREATE CLASS TweenedImageAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TweenedImageAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TweenedImageAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TweenedImageAnimation_jstatics
   RETURN Self

METHOD initFields_TweenedImageAnimation() CLASS TweenedImageAnimation
   TweenedImageAnimation_jcls()
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD jinit_TweenedImageAnimation_5(l_image, l_dx, l_dy, l_totalFrames, l_animationBehavior) CLASS TweenedImageAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_TweenedImageAnimation()
        Self:f_image := l_image
        Self:f_dx := l_dx
        Self:f_dy := l_dy
        Self:f_totalFrames := l_totalFrames
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( Self:f_totalFrames )
   RETURN Self

    
METHOD getAnimationSize_0() CLASS TweenedImageAnimation
        RETURN ::getSize_0()

    
METHOD nextFrame_0() CLASS TweenedImageAnimation
        Self:f_circularIndexUtil:next_0()
    RETURN NIL

    
METHOD previousFrame_0() CLASS TweenedImageAnimation
        Self:f_circularIndexUtil:previous_0()
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS TweenedImageAnimation
        Self:f_circularIndexUtil:setIndex_1( l_index )
    RETURN NIL

    
METHOD getFrame_0() CLASS TweenedImageAnimation
        RETURN Self:f_circularIndexUtil:getIndex_0()

    
METHOD getSize_0() CLASS TweenedImageAnimation
        RETURN Self:f_totalFrames

    
METHOD setSequence_1(l_sequence) CLASS TweenedImageAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS TweenedImageAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS TweenedImageAnimation
   LOCAL l_frame, l_currentX, l_currentY
        l_frame := ::getFrame_0()
        l_currentX := JR_I32( Self:f_dx * l_frame )
        l_currentY := JR_I32( Self:f_dy * l_frame )
        l_graphics:drawImage_4( Self:f_image, JR_I32( l_x + l_currentX ), JR_I32( l_y + l_currentY ), Self:f_anchor )
    RETURN NIL

    
METHOD close_0() CLASS TweenedImageAnimation
        DisposalUtil_jcls():getInstance_0():disposeImage_1( Self:f_image )
    RETURN NIL

    
METHOD finalize_0() CLASS TweenedImageAnimation
        DisposalUtil_jcls():getInstance_0():disposeImage_1( Self:f_image )
    RETURN NIL



