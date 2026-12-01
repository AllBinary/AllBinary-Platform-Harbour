// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include "hbclass.ch"

CREATE CLASS Video INHERIT JObject
   VAR f_data
   METHOD initFields_Video()
   METHOD jifaces()
   METHOD jinit_Video_1(l_data)
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS Video_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Video_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Video_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Video_jstatics
   RETURN Self

METHOD initFields_Video() CLASS Video
   Video_jcls()
   RETURN Self

METHOD jifaces() CLASS Video
   RETURN " HardwareComponentInterface VideoInterface " + ::JObject:jifaces()

    
METHOD jinit_Video_1(l_data) CLASS Video
   ::JObject:jinit_JObject_0()
   ::initFields_Video()
        Self:f_data := l_data
   RETURN Self

    
METHOD compareTo_1(l_componentInterface) CLASS Video
        RETURN .T.

    
METHOD toString_0() CLASS Video
        RETURN Self:f_data



