// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include "hbclass.ch"

CREATE CLASS PCI INHERIT JObject
   VAR f_data
   METHOD initFields_PCI()
   METHOD jifaces()
   METHOD jinit_PCI_1(l_data)
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS PCI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PCI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PCI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PCI_jstatics
   RETURN Self

METHOD initFields_PCI() CLASS PCI
   PCI_jcls()
   RETURN Self

METHOD jifaces() CLASS PCI
   RETURN " HardwareComponentInterface VideoInterface " + ::JObject:jifaces()

    
METHOD jinit_PCI_1(l_data) CLASS PCI
   ::JObject:jinit_JObject_0()
   ::initFields_PCI()
        Self:f_data := l_data
   RETURN Self

    
METHOD compareTo_1(l_componentInterface) CLASS PCI
        RETURN .T.

    
METHOD toString_0() CLASS PCI
        RETURN Self:f_data



