// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageArrayRotationAnimationInfo INHERIT JObject
   VAR f_imageArray
   VAR f_angleIncrement INIT 0
   VAR f_totalAngle INIT 0
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   MESSAGE initFields_ImageArrayRotationAnimationInfo METHOD jm1()
   MESSAGE jinit_ImageArrayRotationAnimationInfo_5 METHOD jm2(l_imageArray, l_angleIncrement, l_totalAngle, l_dx, l_dy)
   METHOD setImageArray_1(l_imageArray)
   METHOD getImageArray_0()
   METHOD getAngleInfoP_0()
   METHOD setTotalAngle_1(l_totalAngle)
   METHOD getTotalAngle_0()
   METHOD setDx_1(l_dx)
   METHOD getDx_0()
   METHOD setDy_1(l_dy)
   METHOD getDy_0()
ENDCLASS

CREATE CLASS ImageArrayRotationAnimationInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageArrayRotationAnimationInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageArrayRotationAnimationInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageArrayRotationAnimationInfo_jstatics
   RETURN Self

METHOD jm1() CLASS ImageArrayRotationAnimationInfo
   ImageArrayRotationAnimationInfo_jcls()
   RETURN Self

    
METHOD jm2(l_imageArray, l_angleIncrement, l_totalAngle, l_dx, l_dy) CLASS ImageArrayRotationAnimationInfo
   ::JObject:jinit_JObject_0()
   ::initFields_ImageArrayRotationAnimationInfo()
        Self:f_imageArray := l_imageArray
        Self:f_angleIncrement := l_angleIncrement
        Self:f_totalAngle := l_totalAngle
        Self:f_dx := l_dx
        Self:f_dy := l_dy
   RETURN Self

    
METHOD setImageArray_1(l_imageArray) CLASS ImageArrayRotationAnimationInfo
        Self:f_imageArray := l_imageArray
    RETURN NIL

    
METHOD getImageArray_0() CLASS ImageArrayRotationAnimationInfo
        RETURN Self:f_imageArray

    
METHOD getAngleInfoP_0() CLASS ImageArrayRotationAnimationInfo
        RETURN AngleInfo_jcls():getInstance_1( JR_I16( Self:f_angleIncrement ) )

    
METHOD setTotalAngle_1(l_totalAngle) CLASS ImageArrayRotationAnimationInfo
        Self:f_totalAngle := l_totalAngle
    RETURN NIL

    
METHOD getTotalAngle_0() CLASS ImageArrayRotationAnimationInfo
        RETURN Self:f_totalAngle

    
METHOD setDx_1(l_dx) CLASS ImageArrayRotationAnimationInfo
        Self:f_dx := l_dx
    RETURN NIL

    
METHOD getDx_0() CLASS ImageArrayRotationAnimationInfo
        RETURN Self:f_dx

    
METHOD setDy_1(l_dy) CLASS ImageArrayRotationAnimationInfo
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD getDy_0() CLASS ImageArrayRotationAnimationInfo
        RETURN Self:f_dy



