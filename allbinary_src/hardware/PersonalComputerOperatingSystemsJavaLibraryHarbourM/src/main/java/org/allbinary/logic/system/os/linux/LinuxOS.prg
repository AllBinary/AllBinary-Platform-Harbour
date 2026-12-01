// Generated Code Do Not Modify
// package org.allbinary.logic.system.os.linux
#include "hbclass.ch"

CREATE CLASS LinuxOS INHERIT GenericOperatingSystem
   METHOD initFields_LinuxOS()
   METHOD jinit_LinuxOS_0()
   METHOD isAutoHide_0()
ENDCLASS

CREATE CLASS LinuxOS_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LinuxOS_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LinuxOS_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LinuxOS_jstatics
   RETURN Self

METHOD initFields_LinuxOS() CLASS LinuxOS
   LinuxOS_jcls()
   RETURN Self

    
METHOD jinit_LinuxOS_0() CLASS LinuxOS
   ::GenericOperatingSystem:jinit_GenericOperatingSystem_0()
   ::initFields_LinuxOS()
        Self:f_scalable := .T.
   RETURN Self

    
METHOD isAutoHide_0() CLASS LinuxOS
        RETURN .T.



