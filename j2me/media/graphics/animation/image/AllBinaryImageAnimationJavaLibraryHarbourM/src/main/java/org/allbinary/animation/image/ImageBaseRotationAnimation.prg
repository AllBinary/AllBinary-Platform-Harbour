// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageBaseRotationAnimation INHERIT RotationAnimation
   VAR f_image
   VAR f_anchor INIT 0
   MESSAGE initFields_ImageBaseRotationAnimation METHOD jm1()
   METHOD jinit_ImageBaseRotationAnimation_4(l_image, l_angleInfo, l_totalAngle, l_animationBehavior)
   METHOD getAnimationSize_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD getImage_0()
   METHOD getWidth_0()
   METHOD getHeight_0()
   METHOD close_0()
   METHOD finalize_0()
ENDCLASS

CREATE CLASS ImageBaseRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageBaseRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageBaseRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageBaseRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS ImageBaseRotationAnimation
   ImageBaseRotationAnimation_jcls()
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD jinit_ImageBaseRotationAnimation_4(l_image, l_angleInfo, l_totalAngle, l_animationBehavior) CLASS ImageBaseRotationAnimation
        ::RotationAnimation:jinit_RotationAnimation_3( l_angleInfo, CircularIndexUtil_jcls():createInstance_1( JR_IDiv( l_totalAngle, l_angleInfo:getAngleIncrementInfo_0():getAngleIncrement_0() ) ), l_animationBehavior )
        ::initFields_ImageBaseRotationAnimation()
        Self:f_image := l_image
   RETURN Self

    
METHOD getAnimationSize_0() CLASS ImageBaseRotationAnimation
        RETURN ::getSize_0()

    
METHOD setSequence_1(l_sequence) CLASS ImageBaseRotationAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS ImageBaseRotationAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS ImageBaseRotationAnimation
        l_graphics:drawImage_4( Self:f_image, l_x, l_y, Self:f_anchor )
    RETURN NIL

    
METHOD getImage_0() CLASS ImageBaseRotationAnimation
        RETURN Self:f_image

    
METHOD getWidth_0() CLASS ImageBaseRotationAnimation
        RETURN Self:f_image:getWidth_0()

    
METHOD getHeight_0() CLASS ImageBaseRotationAnimation
        RETURN Self:f_image:getHeight_0()

    
METHOD close_0() CLASS ImageBaseRotationAnimation
        DisposalUtil_jcls():getInstance_0():disposeImage_1( Self:f_image )
    RETURN NIL

    
METHOD finalize_0() CLASS ImageBaseRotationAnimation
        DisposalUtil_jcls():getInstance_0():disposeImage_1( Self:f_image )
    RETURN NIL



