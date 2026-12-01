// Generated Code Do Not Modify
// package org.allbinary.game.physics
#include "hbclass.ch"

CREATE CLASS FrictionProperties INHERIT JObject
   METHOD initFields_FrictionProperties()
   METHOD jinit_FrictionProperties_0()
   METHOD friction_2(l_velocityProperties, l_nominator)
ENDCLASS

CREATE CLASS FrictionProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FrictionProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FrictionProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FrictionProperties_jstatics
   RETURN Self

METHOD initFields_FrictionProperties() CLASS FrictionProperties
   FrictionProperties_jcls()
   RETURN Self

    
METHOD jinit_FrictionProperties_0() CLASS FrictionProperties
   ::JObject:jinit_JObject_0()
   ::initFields_FrictionProperties()
   RETURN Self

    
METHOD friction_2(l_velocityProperties, l_nominator) CLASS FrictionProperties
        DragVelocityBehavior_jcls():f_instance:reduce_3( l_velocityProperties, l_nominator, FrictionData_jcls():getFrictionDenominator_0() )
    RETURN NIL



