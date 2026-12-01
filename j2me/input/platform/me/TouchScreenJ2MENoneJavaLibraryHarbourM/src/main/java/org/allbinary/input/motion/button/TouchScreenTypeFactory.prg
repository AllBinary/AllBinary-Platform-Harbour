// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchScreenTypeFactory INHERIT JObject
   METHOD initFields_TouchScreenTypeFactory()
   METHOD jinit_TouchScreenTypeFactory_0()
ENDCLASS

CREATE CLASS TouchScreenTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchScreenTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchScreenTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchScreenTypeFactory_jstatics
    ::f_instance := TouchScreenTypeFactory():jinit_TouchScreenTypeFactory_0()
   RETURN Self

METHOD initFields_TouchScreenTypeFactory() CLASS TouchScreenTypeFactory
   TouchScreenTypeFactory_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchScreenTypeFactory_jstatics
        RETURN TouchScreenTypeFactory_jcls():f_instance

    
METHOD jinit_TouchScreenTypeFactory_0() CLASS TouchScreenTypeFactory
   LOCAL l_touchScreenFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TouchScreenTypeFactory()
        l_touchScreenFactory := TouchScreenFactory_jcls():getInstance_0()
        l_touchScreenFactory:setTouch_1( .F. )
   RETURN Self



