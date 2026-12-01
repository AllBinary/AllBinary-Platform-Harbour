// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS UsbInterface INHERIT JObject
   METHOD jinit_UsbInterface_0()
ENDCLASS

CREATE CLASS UsbInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UsbInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UsbInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UsbInterface_jstatics
   RETURN Self

METHOD jinit_UsbInterface_0() CLASS UsbInterface
   RETURN Self



