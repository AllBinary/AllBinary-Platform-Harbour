// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components
#include "hbclass.ch"

CREATE CLASS Component INHERIT JObject
   VAR f_name
   METHOD initFields_Component()
   METHOD jinit_Component_1(l_componentName)
   METHOD toString_0()
ENDCLASS

CREATE CLASS Component_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Component_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Component_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Component_jstatics
   RETURN Self

METHOD initFields_Component() CLASS Component
   Component_jcls()
   RETURN Self

    
METHOD jinit_Component_1(l_componentName) CLASS Component
   ::JObject:jinit_JObject_0()
   ::initFields_Component()
        Self:f_name := l_componentName
   RETURN Self

    
METHOD toString_0() CLASS Component
        RETURN Self:f_name



