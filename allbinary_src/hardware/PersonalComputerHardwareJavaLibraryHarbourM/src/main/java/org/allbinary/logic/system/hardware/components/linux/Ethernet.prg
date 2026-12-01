// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include "hbclass.ch"

CREATE CLASS Ethernet INHERIT JObject
   VAR f_data
   METHOD initFields_Ethernet()
   METHOD jifaces()
   METHOD jinit_Ethernet_1(l_data)
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS Ethernet_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Ethernet_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Ethernet_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Ethernet_jstatics
   RETURN Self

METHOD initFields_Ethernet() CLASS Ethernet
   Ethernet_jcls()
   RETURN Self

METHOD jifaces() CLASS Ethernet
   RETURN " HardwareComponentInterface EthernetInterface " + ::JObject:jifaces()

    
METHOD jinit_Ethernet_1(l_data) CLASS Ethernet
   ::JObject:jinit_JObject_0()
   ::initFields_Ethernet()
        Self:f_data := l_data
   RETURN Self

    
METHOD compareTo_1(l_componentInterface) CLASS Ethernet
        RETURN .T.

    
METHOD toString_0() CLASS Ethernet
        RETURN Self:f_data



