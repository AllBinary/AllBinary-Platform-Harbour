// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS DelayedConstantVelocityMovement INHERIT BasicConstantVelocityMovement
   VAR f_timeDelayHelper
   MESSAGE initFields_DelayedConstantVelocityMovement METHOD jm1()
   MESSAGE jinit_DelayedConstantVelocityMovement_2 METHOD jm2(l_basicDecimal, l_velocityProperties)
   METHOD init_3(l_speedBasicDecimal, l_angle, l_otherAngle)
   METHOD process_1(l_layer)
ENDCLASS

CREATE CLASS DelayedConstantVelocityMovement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DelayedConstantVelocityMovement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DelayedConstantVelocityMovement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DelayedConstantVelocityMovement_jstatics
   RETURN Self

METHOD jm1() CLASS DelayedConstantVelocityMovement
   DelayedConstantVelocityMovement_jcls()
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 60 )
   RETURN Self

    
METHOD jm2(l_basicDecimal, l_velocityProperties) CLASS DelayedConstantVelocityMovement
        ::BasicConstantVelocityMovement:jinit_BasicConstantVelocityMovement_2( l_basicDecimal, l_velocityProperties )
        ::initFields_DelayedConstantVelocityMovement()
   RETURN Self

    
METHOD init_3(l_speedBasicDecimal, l_angle, l_otherAngle) CLASS DelayedConstantVelocityMovement
    RETURN NIL

    
METHOD process_1(l_layer) CLASS DelayedConstantVelocityMovement
        IF Self:f_timeDelayHelper:isTime_1( GameTickTimeDelayHelperFactory_jcls():getInstance_0():f_startTime )
            ::BasicConstantVelocityMovement:process_1( l_layer )
        ENDIF
    RETURN NIL



