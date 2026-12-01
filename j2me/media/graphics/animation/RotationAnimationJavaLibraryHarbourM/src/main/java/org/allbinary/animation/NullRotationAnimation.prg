// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS NullRotationAnimation INHERIT RotationAnimation
   METHOD initFields_NullRotationAnimation()
   METHOD jinit_NullRotationAnimation_3(l_angleInfo, l_circularIndexUtil, l_animationBehavior)
   METHOD getAnimationSize_0()
ENDCLASS

CREATE CLASS NullRotationAnimation_jstatics
   METHOD jclinit()
   METHOD createTotalAngle_3(l_angleInfo, l_totalAngle, l_animationBehavior)
   METHOD createQuarter_1(l_animationBehavior)
ENDCLASS

FUNCTION NullRotationAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullRotationAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullRotationAnimation_jstatics
   RETURN Self

METHOD initFields_NullRotationAnimation() CLASS NullRotationAnimation
   NullRotationAnimation_jcls()
   RETURN Self

    
METHOD createTotalAngle_3(l_angleInfo, l_totalAngle, l_animationBehavior) CLASS NullRotationAnimation_jstatics
        RETURN NullRotationAnimation():jinit_NullRotationAnimation_3( l_angleInfo, CircularIndexUtil_jcls():createInstance_1( JR_IDiv( l_totalAngle, l_angleInfo:getAngleIncrementInfo_0():getAngleIncrement_0() ) ), l_animationBehavior )

    
METHOD createQuarter_1(l_animationBehavior) CLASS NullRotationAnimation_jstatics
        RETURN NullRotationAnimation():jinit_NullRotationAnimation_3( AngleInfo_jcls():getInstance_1( AngleFactory_jcls():getInstance_0():f_QUARTER_TOTAL_ANGLE ), CircularIndexUtil_jcls():createInstance_1( 4 ), l_animationBehavior )

    
METHOD jinit_NullRotationAnimation_3(l_angleInfo, l_circularIndexUtil, l_animationBehavior) CLASS NullRotationAnimation
        ::RotationAnimation:jinit_RotationAnimation_3( l_angleInfo, l_circularIndexUtil, l_animationBehavior )
        ::initFields_NullRotationAnimation()
   RETURN Self

    
METHOD getAnimationSize_0() CLASS NullRotationAnimation
        RETURN 0



