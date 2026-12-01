// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include "hbclass.ch"

CREATE CLASS Media INHERIT JObject
   VAR f_data
   METHOD initFields_Media()
   METHOD jifaces()
   METHOD jinit_Media_1(l_data)
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS Media_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Media_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Media_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Media_jstatics
   RETURN Self

METHOD initFields_Media() CLASS Media
   Media_jcls()
   RETURN Self

METHOD jifaces() CLASS Media
   RETURN " HardwareComponentInterface MediaInterface " + ::JObject:jifaces()

    
METHOD jinit_Media_1(l_data) CLASS Media
   ::JObject:jinit_JObject_0()
   ::initFields_Media()
        Self:f_data := l_data
   RETURN Self

    
METHOD compareTo_1(l_componentInterface) CLASS Media
        RETURN .T.

    
METHOD toString_0() CLASS Media
        RETURN Self:f_data



