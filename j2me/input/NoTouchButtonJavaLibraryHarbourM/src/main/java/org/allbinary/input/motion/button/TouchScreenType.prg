// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchScreenType INHERIT JObject
   VAR f_name
   METHOD initFields_TouchScreenType()
   METHOD jinit_TouchScreenType_1(l_name)
   METHOD getName_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS TouchScreenType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchScreenType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchScreenType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchScreenType_jstatics
   RETURN Self

METHOD initFields_TouchScreenType() CLASS TouchScreenType
   TouchScreenType_jcls()
   RETURN Self

    
METHOD jinit_TouchScreenType_1(l_name) CLASS TouchScreenType
   ::JObject:jinit_JObject_0()
   ::initFields_TouchScreenType()
        Self:f_name := l_name
   RETURN Self

    
METHOD getName_0() CLASS TouchScreenType
        RETURN Self:f_name

    
METHOD toString_0() CLASS TouchScreenType
        RETURN ::getName_0()



