// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageArrayRotationAnimation INHERIT ImageArrayBaseRotationAnimation
   VAR f_expectedTotalFrames INIT 0
   MESSAGE initFields_ImageArrayRotationAnimation METHOD jm1()
   METHOD jinit_ImageArrayRotationAnimation_4(l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior)
   METHOD initImageArray_3(l_imageArray, l_angleInfo, l_totalAngle)
   METHOD setImageArray_1(l_imageArray)
ENDCLASS

CREATE CLASS ImageArrayRotationAnimation_jstatics
   METHOD jclinit()
   METHOD createAnimation_2(l_anyType, l_animationBehavior)
ENDCLASS

FUNCTION ImageArrayRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageArrayRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageArrayRotationAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS ImageArrayRotationAnimation
   ImageArrayRotationAnimation_jcls()
   RETURN Self

    
METHOD createAnimation_2(l_anyType, l_animationBehavior) CLASS ImageArrayRotationAnimation_jstatics
   LOCAL l_imageRotationAnimationInfo
        l_imageRotationAnimationInfo := l_anyType
        RETURN ImageArrayRotationAnimation():jinit_ImageArrayRotationAnimation_4( l_imageRotationAnimationInfo:getImageArray_0(), l_imageRotationAnimationInfo:getAngleInfoP_0(), l_imageRotationAnimationInfo:getTotalAngle_0(), l_animationBehavior )

    
METHOD jinit_ImageArrayRotationAnimation_4(l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior) CLASS ImageArrayRotationAnimation
        ::ImageArrayBaseRotationAnimation:jinit_ImageArrayBaseRotationAnimation_3( l_imageArray, l_angleInfo, l_animationBehavior )
        ::initFields_ImageArrayRotationAnimation()
        ::initImageArray_3( l_imageArray, l_angleInfo, l_totalAngle )
   RETURN Self

    
METHOD initImageArray_3(l_imageArray, l_angleInfo, l_totalAngle) CLASS ImageArrayRotationAnimation
        Self:f_expectedTotalFrames := JR_IDiv( l_totalAngle, Self:f_angleInfo:getAngleIncrementInfo_0():getAngleIncrement_0() )
        Self:f_angleInfo:adjustAngle_1( 0 )
        IF ( Self:f_expectedTotalFrames != ::getSize_0() )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Wrong Number of Frames" ) ) )
        ENDIF
    RETURN NIL

    
METHOD setImageArray_1(l_imageArray) CLASS ImageArrayRotationAnimation
        ::ImageArrayBaseRotationAnimation:setImageArray_1( l_imageArray )
        Self:f_angleInfo:adjustAngle_1( 0 )
    RETURN NIL



