// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.configuration
#include "hbclass.ch"

CREATE CLASS MotionGestureConfigurationFactory INHERIT JObject
   MESSAGE initFields_MotionGestureConfigurationFactory METHOD jm1()
   MESSAGE jinit_MotionGestureConfigurationFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS MotionGestureConfigurationFactory_jstatics
   VAR f_config
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MotionGestureConfigurationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionGestureConfigurationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionGestureConfigurationFactory_jstatics
    ::f_config := MotionGestureConfiguration():jinit_MotionGestureConfiguration_0()
   RETURN Self

METHOD jm1() CLASS MotionGestureConfigurationFactory
   MotionGestureConfigurationFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS MotionGestureConfigurationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_MotionGestureConfigurationFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS MotionGestureConfigurationFactory_jstatics
        RETURN MotionGestureConfigurationFactory_jcls():f_config



