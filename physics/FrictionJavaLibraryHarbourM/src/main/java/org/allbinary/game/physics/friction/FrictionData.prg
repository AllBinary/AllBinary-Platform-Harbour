// Generated Code Do Not Modify
// package org.allbinary.game.physics.friction
#include "hbclass.ch"

CREATE CLASS FrictionData INHERIT JObject
   METHOD initFields_FrictionData()
   METHOD jinit_FrictionData_0()
ENDCLASS

CREATE CLASS FrictionData_jstatics
   VAR f_FRICTION_DENOMINATOR INIT 100
   METHOD jclinit()
   METHOD getFrictionDenominator_0()
ENDCLASS

FUNCTION FrictionData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FrictionData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FrictionData_jstatics
   RETURN Self

METHOD initFields_FrictionData() CLASS FrictionData
   FrictionData_jcls()
   RETURN Self

    
METHOD jinit_FrictionData_0() CLASS FrictionData
   ::JObject:jinit_JObject_0()
   ::initFields_FrictionData()
   RETURN Self

    
METHOD getFrictionDenominator_0() CLASS FrictionData_jstatics
        RETURN FrictionData_jcls():f_FRICTION_DENOMINATOR



