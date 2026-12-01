// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS RotationAnimation INHERIT IndexedAnimation
   VAR f_frameUtil
   VAR f_directionUtil
   VAR f_angleInfo
   VAR f_circularIndexUtil
   METHOD initFields_RotationAnimation()
   METHOD jifaces()
   METHOD jinit_RotationAnimation_3(l_angleInfo, l_circularIndexUtil, l_animationBehavior)
   METHOD nextRotationX_0()
   METHOD previousRotationX_0()
   METHOD nextRotation_0()
   METHOD previousRotation_0()
   METHOD nextRotationZ_0()
   METHOD previousRotationZ_0()
   METHOD setFrame_1(l_index)
   METHOD setFrameByDirection_1(l_direction)
   METHOD setFrameToAngle_1(l_angle)
   METHOD adjustFrameToAngle_1(l_angle)
   METHOD adjustFrame_1(l_angle)
   METHOD getFrame_0()
   METHOD getSize_0()
   METHOD getAngleInfoP_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS RotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationAnimation_jstatics
   RETURN Self

METHOD initFields_RotationAnimation() CLASS RotationAnimation
   RotationAnimation_jcls()
    ::f_frameUtil := FrameUtil_jcls():getInstance_0()
    ::f_directionUtil := DirectionUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS RotationAnimation
   RETURN " RotationAnimationInterface " + ::IndexedAnimation:jifaces()

    
METHOD jinit_RotationAnimation_3(l_angleInfo, l_circularIndexUtil, l_animationBehavior) CLASS RotationAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_RotationAnimation()
        Self:f_angleInfo := l_angleInfo
        Self:f_circularIndexUtil := l_circularIndexUtil
   RETURN Self

    
METHOD nextRotationX_0() CLASS RotationAnimation
    RETURN NIL

    
METHOD previousRotationX_0() CLASS RotationAnimation
    RETURN NIL

    
METHOD nextRotation_0() CLASS RotationAnimation
        Self:f_angleInfo:adjustAngle_1( Self:f_circularIndexUtil:next_0() )
    RETURN NIL

    
METHOD previousRotation_0() CLASS RotationAnimation
        Self:f_angleInfo:adjustAngle_1( Self:f_circularIndexUtil:previous_0() )
    RETURN NIL

    
METHOD nextRotationZ_0() CLASS RotationAnimation
    RETURN NIL

    
METHOD previousRotationZ_0() CLASS RotationAnimation
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS RotationAnimation
   LOCAL l_newFrame
        Self:f_circularIndexUtil:setIndex_1( l_index )
        l_newFrame := Self:f_circularIndexUtil:getIndex_0()
        Self:f_angleInfo:adjustAngle_1( l_newFrame )
    RETURN NIL

    
METHOD setFrameByDirection_1(l_direction) CLASS RotationAnimation
   LOCAL l_angle
        l_angle := Self:f_directionUtil:getFrameAngle_1( l_direction )
        ::adjustFrameToAngle_1( l_angle )
    RETURN NIL

    
METHOD setFrameToAngle_1(l_angle) CLASS RotationAnimation
        ::adjustFrameToAngle_1( l_angle )
    RETURN NIL

    
METHOD adjustFrameToAngle_1(l_angle) CLASS RotationAnimation
        ::adjustFrame_1( l_angle:getValue_0() )
    RETURN NIL

    
METHOD adjustFrame_1(l_angle) CLASS RotationAnimation
        ::setFrame_1( Self:f_frameUtil:getFrameForAngle_2( l_angle, Self:f_angleInfo:getAngleIncrementInfo_0():getAngleIncrement_0() ) )
    RETURN NIL

    
METHOD getFrame_0() CLASS RotationAnimation
        RETURN Self:f_circularIndexUtil:getIndex_0()

    
METHOD getSize_0() CLASS RotationAnimation
        RETURN Self:f_circularIndexUtil:getSize_0()

    
METHOD getAngleInfoP_0() CLASS RotationAnimation
        RETURN Self:f_angleInfo

    
METHOD toString_0() CLASS RotationAnimation
        RETURN StringMaker():jinit_StringMaker_0():append_1( ::IndexedAnimation:toString_0() ):append_1( e"circularIndexUtil: " ):append_1( Self:f_circularIndexUtil:toString_0() ):append_1( e"angleInfo: " ):append_1( Self:f_angleInfo:toString_0() ):toString_0()



