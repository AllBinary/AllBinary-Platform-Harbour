// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonResource INHERIT JObject
   VAR f_RESOURCE
   VAR f_HINT
   METHOD initFields_TouchButtonResource()
   METHOD jinit_TouchButtonResource_2(l_resource, l_hint)
ENDCLASS

CREATE CLASS TouchButtonResource_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonResource_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonResource_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonResource_jstatics
   RETURN Self

METHOD initFields_TouchButtonResource() CLASS TouchButtonResource
   TouchButtonResource_jcls()
   RETURN Self

    
METHOD jinit_TouchButtonResource_2(l_resource, l_hint) CLASS TouchButtonResource
   ::JObject:jinit_JObject_0()
   ::initFields_TouchButtonResource()
        Self:f_RESOURCE := l_resource
        Self:f_HINT := l_hint
   RETURN Self



