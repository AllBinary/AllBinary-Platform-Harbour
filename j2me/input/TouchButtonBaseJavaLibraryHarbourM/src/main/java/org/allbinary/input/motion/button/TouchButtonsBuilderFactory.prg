// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonsBuilderFactory INHERIT JObject
   MESSAGE initFields_TouchButtonsBuilderFactory METHOD jm1()
   METHOD jinit_TouchButtonsBuilderFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS TouchButtonsBuilderFactory_jstatics
   VAR f_NO_TOUCH_BUTTON_BUILDER_FACTORY
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonsBuilderFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonsBuilderFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonsBuilderFactory_jstatics
    ::f_NO_TOUCH_BUTTON_BUILDER_FACTORY := TouchButtonsBuilderFactory():jinit_TouchButtonsBuilderFactory_0()
   RETURN Self

METHOD jm1() CLASS TouchButtonsBuilderFactory
   TouchButtonsBuilderFactory_jcls()
   RETURN Self

METHOD jinit_TouchButtonsBuilderFactory_0() CLASS TouchButtonsBuilderFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TouchButtonsBuilderFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS TouchButtonsBuilderFactory
        RETURN NoButtonsTouchInputFactory_jcls():getInstance_0()



