// Generated Code Do Not Modify
// package org.allbinary.logic.system.os.solaris
#include "hbclass.ch"

CREATE CLASS SolarisOS INHERIT GenericOperatingSystem
   METHOD initFields_SolarisOS()
   METHOD jinit_SolarisOS_0()
   METHOD isAutoHide_0()
ENDCLASS

CREATE CLASS SolarisOS_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SolarisOS_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SolarisOS_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SolarisOS_jstatics
   RETURN Self

METHOD initFields_SolarisOS() CLASS SolarisOS
   SolarisOS_jcls()
   RETURN Self

    
METHOD jinit_SolarisOS_0() CLASS SolarisOS
   ::GenericOperatingSystem:jinit_GenericOperatingSystem_0()
   ::initFields_SolarisOS()
        Self:f_scalable := .T.
   RETURN Self

    
METHOD isAutoHide_0() CLASS SolarisOS
        RETURN .T.



