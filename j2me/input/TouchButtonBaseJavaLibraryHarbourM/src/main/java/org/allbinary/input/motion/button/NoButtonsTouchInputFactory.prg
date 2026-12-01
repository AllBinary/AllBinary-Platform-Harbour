// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS NoButtonsTouchInputFactory INHERIT JObject
   MESSAGE initFields_NoButtonsTouchInputFactory METHOD jm1()
   METHOD jinit_NoButtonsTouchInputFactory_0()
ENDCLASS

CREATE CLASS NoButtonsTouchInputFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoButtonsTouchInputFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoButtonsTouchInputFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoButtonsTouchInputFactory_jstatics
    ::f_instance := BaseTouchInput():jinit_BaseTouchInput_0()
   RETURN Self

METHOD jm1() CLASS NoButtonsTouchInputFactory
   NoButtonsTouchInputFactory_jcls()
   RETURN Self

METHOD jinit_NoButtonsTouchInputFactory_0() CLASS NoButtonsTouchInputFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NoButtonsTouchInputFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS NoButtonsTouchInputFactory_jstatics
        RETURN NoButtonsTouchInputFactory_jcls():f_instance



