// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS SensorActionFactory INHERIT JObject
   VAR f_ATTACK
   VAR f_EVADE
   METHOD initFields_SensorActionFactory()
   METHOD jinit_SensorActionFactory_0()
ENDCLASS

CREATE CLASS SensorActionFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SensorActionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SensorActionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SensorActionFactory_jstatics
    ::f_instance := SensorActionFactory():jinit_SensorActionFactory_0()
   RETURN Self

METHOD initFields_SensorActionFactory() CLASS SensorActionFactory
   SensorActionFactory_jcls()
    ::f_ATTACK := SensorAction():jinit_SensorAction_1( e"Attack" )
    ::f_EVADE := SensorAction():jinit_SensorAction_1( e"Evade" )
   RETURN Self

    
METHOD getInstance_0() CLASS SensorActionFactory_jstatics
        RETURN SensorActionFactory_jcls():f_instance

    
METHOD jinit_SensorActionFactory_0() CLASS SensorActionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SensorActionFactory()
   RETURN Self



