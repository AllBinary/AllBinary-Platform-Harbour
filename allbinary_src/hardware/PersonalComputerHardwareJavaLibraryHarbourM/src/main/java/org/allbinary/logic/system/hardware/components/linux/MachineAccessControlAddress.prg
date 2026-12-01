// Generated Code Do Not Modify
// package org.allbinary.logic.system.hardware.components.linux
#include "hbclass.ch"

CREATE CLASS MachineAccessControlAddress INHERIT JObject
   MESSAGE initFields_MachineAccessControlAddress METHOD jm1()
   METHOD jifaces()
   METHOD jinit_MachineAccessControlAddress_0()
   METHOD compareTo_1(l_componentInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS MachineAccessControlAddress_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MachineAccessControlAddress_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MachineAccessControlAddress_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MachineAccessControlAddress_jstatics
   RETURN Self

METHOD jm1() CLASS MachineAccessControlAddress
   MachineAccessControlAddress_jcls()
   RETURN Self

METHOD jifaces() CLASS MachineAccessControlAddress
   RETURN " HardwareComponentInterface MachineAccessControlAddressInterface " + ::JObject:jifaces()

    
METHOD jinit_MachineAccessControlAddress_0() CLASS MachineAccessControlAddress
   ::JObject:jinit_JObject_0()
   ::initFields_MachineAccessControlAddress()
   RETURN Self

    
METHOD compareTo_1(l_componentInterface) CLASS MachineAccessControlAddress
        RETURN .T.

    
METHOD toString_0() CLASS MachineAccessControlAddress
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING



