// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include "hbclass.ch"

CREATE CLASS Unknown INHERIT JObject
   VAR f_data
   METHOD initFields_Unknown()
   METHOD jifaces()
   METHOD jinit_Unknown_1(l_data)
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS Unknown_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Unknown_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Unknown_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Unknown_jstatics
   RETURN Self

METHOD initFields_Unknown() CLASS Unknown
   Unknown_jcls()
   RETURN Self

METHOD jifaces() CLASS Unknown
   RETURN " HardwareComponentInterface " + ::JObject:jifaces()

    
METHOD jinit_Unknown_1(l_data) CLASS Unknown
   ::JObject:jinit_JObject_0()
   ::initFields_Unknown()
        Self:f_data := l_data
   RETURN Self

    
METHOD compareTo_1(l_componentInterface) CLASS Unknown
        RETURN .T.

    
METHOD toString_0() CLASS Unknown
        RETURN Self:f_data



