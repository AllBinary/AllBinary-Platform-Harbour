// Generated Code Do Not Modify
// package org.allbinary.game.physics.velocity
#include "hbclass.ch"

CREATE CLASS DragVelocityBehavior INHERIT VelocityBehaviorBase
   METHOD initFields_DragVelocityBehavior()
   METHOD jinit_DragVelocityBehavior_0()
   METHOD reduce_3(l_velocityProperties, l_nominator, l_denominator)
   METHOD reduceX_3(l_velocityProperties, l_nominator, l_denominator)
   METHOD reduceY_3(l_velocityProperties, l_nominator, l_denominator)
ENDCLASS

CREATE CLASS DragVelocityBehavior_jstatics
   VAR f_instance
   METHOD jclinit()
ENDCLASS

FUNCTION DragVelocityBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DragVelocityBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DragVelocityBehavior_jstatics
    ::f_instance := DragVelocityBehavior():jinit_DragVelocityBehavior_0()
   RETURN Self

METHOD initFields_DragVelocityBehavior() CLASS DragVelocityBehavior
   DragVelocityBehavior_jcls()
   RETURN Self

METHOD jinit_DragVelocityBehavior_0() CLASS DragVelocityBehavior
   ::VelocityBehaviorBase:jinit_VelocityBehaviorBase_0()
   ::initFields_DragVelocityBehavior()
   RETURN Self

    
METHOD reduce_3(l_velocityProperties, l_nominator, l_denominator) CLASS DragVelocityBehavior
   LOCAL l_basicDecimal
        IF ( l_velocityProperties:getVelocityXBasicDecimalP_0():getUnscaled_0() != 0 )
            l_basicDecimal := l_velocityProperties:getVelocityXBasicDecimalP_0()
            l_basicDecimal:multiplyint_1( l_nominator )
            l_basicDecimal:divideint_1( l_denominator )
        ENDIF
        IF ( l_velocityProperties:getVelocityYBasicDecimalP_0():getUnscaled_0() != 0 )
            l_basicDecimal := l_velocityProperties:getVelocityYBasicDecimalP_0()
            l_basicDecimal:multiplyint_1( l_nominator )
            l_basicDecimal:divideint_1( l_denominator )
        ENDIF
    RETURN NIL

    
METHOD reduceX_3(l_velocityProperties, l_nominator, l_denominator) CLASS DragVelocityBehavior
   LOCAL l_basicDecimal
        l_basicDecimal := l_velocityProperties:getVelocityXBasicDecimalP_0()
        IF ( l_basicDecimal:getUnscaled_0() != 0 )
            l_basicDecimal:multiplyint_1( l_nominator )
            l_basicDecimal:divideint_1( l_denominator )
        ENDIF
    RETURN NIL

    
METHOD reduceY_3(l_velocityProperties, l_nominator, l_denominator) CLASS DragVelocityBehavior
   LOCAL l_basicDecimal
        IF ( l_velocityProperties:getVelocityYBasicDecimalP_0():getUnscaled_0() != 0 )
            l_basicDecimal := l_velocityProperties:getVelocityYBasicDecimalP_0()
            l_basicDecimal:multiplyint_1( l_nominator )
            l_basicDecimal:divideint_1( l_denominator )
        ENDIF
    RETURN NIL



