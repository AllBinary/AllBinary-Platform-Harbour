// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include "hbclass.ch"

CREATE CLASS Usb INHERIT JObject
   VAR f_data
   METHOD initFields_Usb()
   METHOD jifaces()
   METHOD jinit_Usb_1(l_data)
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS Usb_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Usb_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Usb_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Usb_jstatics
   RETURN Self

METHOD initFields_Usb() CLASS Usb
   Usb_jcls()
   RETURN Self

METHOD jifaces() CLASS Usb
   RETURN " HardwareComponentInterface UsbInterface " + ::JObject:jifaces()

    
METHOD jinit_Usb_1(l_data) CLASS Usb
   ::JObject:jinit_JObject_0()
   ::initFields_Usb()
        Self:f_data := l_data
   RETURN Self

    
METHOD compareTo_1(l_componentInterface) CLASS Usb
        RETURN .T.

    
METHOD toString_0() CLASS Usb
        RETURN Self:f_data



