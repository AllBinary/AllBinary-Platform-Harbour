// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS VectorRotationAnimation INHERIT VectorBaseRotationAnimation
   METHOD initFields_VectorRotationAnimation()
   METHOD jinit_VectorRotationAnimation_3(l_currentPoints, l_basicColor, l_animationBehavior)
   METHOD setFrameByDirection_1(l_direction)
   METHOD setFrameToAngle_1(l_angle)
   METHOD setFrame_1(l_index)
   METHOD adjustFrame_1(l_newAngle)
   METHOD adjustFrameToAngle_1(l_newAngle)
ENDCLASS

CREATE CLASS VectorRotationAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VectorRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorRotationAnimation_jstatics
   RETURN Self

METHOD initFields_VectorRotationAnimation() CLASS VectorRotationAnimation
   VectorRotationAnimation_jcls()
   RETURN Self

    
METHOD jinit_VectorRotationAnimation_3(l_currentPoints, l_basicColor, l_animationBehavior) CLASS VectorRotationAnimation
        ::VectorBaseRotationAnimation:jinit_VectorBaseRotationAnimation_4( AngleInfo_jcls():getInstance_1( JR_I16( (JR_IDiv( AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Len( l_currentPoints ) )) ) ), l_currentPoints, l_basicColor, l_animationBehavior )
        ::initFields_VectorRotationAnimation()
        Self:f_angleInfo:adjustAngle_1( ::getFrame_0() )
   RETURN Self

    
METHOD setFrameByDirection_1(l_direction) CLASS VectorRotationAnimation
   LOCAL l_angle
        l_angle := Self:f_directionUtil:getFrameAngle_1( l_direction )
        ::adjustFrameToAngle_1( l_angle )
    RETURN NIL

    
METHOD setFrameToAngle_1(l_angle) CLASS VectorRotationAnimation
        ::adjustFrameToAngle_1( l_angle )
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS VectorRotationAnimation
        ::VectorBaseRotationAnimation:setFrame_1( l_index )
        Self:f_angleInfo:adjustAngle_1( ::getFrame_0() )
    RETURN NIL

    
METHOD adjustFrame_1(l_newAngle) CLASS VectorRotationAnimation
        ::setFrame_1( Self:f_frameUtil:getFrameForAngle_2( l_newAngle, Self:f_angleInfo:getAngleIncrementInfo_0():getAngleIncrement_0() ) )
    RETURN NIL

    
METHOD adjustFrameToAngle_1(l_newAngle) CLASS VectorRotationAnimation
        ::adjustFrame_1( l_newAngle:getValue_0() )
    RETURN NIL



