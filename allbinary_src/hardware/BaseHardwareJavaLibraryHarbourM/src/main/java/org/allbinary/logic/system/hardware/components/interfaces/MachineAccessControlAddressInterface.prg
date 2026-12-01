// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.interfaces
#include "hbclass.ch"

CREATE CLASS MachineAccessControlAddressInterface INHERIT JObject
   MESSAGE jinit_MachineAccessControlAddressInterface_0 METHOD jm1()
ENDCLASS

CREATE CLASS MachineAccessControlAddressInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MachineAccessControlAddressInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MachineAccessControlAddressInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MachineAccessControlAddressInterface_jstatics
   RETURN Self

METHOD jm1() CLASS MachineAccessControlAddressInterface
   RETURN Self



