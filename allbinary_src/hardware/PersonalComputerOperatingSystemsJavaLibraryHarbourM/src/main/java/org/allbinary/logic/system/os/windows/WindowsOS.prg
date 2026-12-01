// Generated Code Do Not Modify
// package org.allbinary.logic.system.os.windows
#include "hbclass.ch"

CREATE CLASS WindowsOS INHERIT GenericOperatingSystem
   METHOD initFields_WindowsOS()
   METHOD jinit_WindowsOS_0()
   METHOD isAutoHide_0()
ENDCLASS

CREATE CLASS WindowsOS_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WindowsOS_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WindowsOS_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WindowsOS_jstatics
   RETURN Self

METHOD initFields_WindowsOS() CLASS WindowsOS
   WindowsOS_jcls()
   RETURN Self

    
METHOD jinit_WindowsOS_0() CLASS WindowsOS
   ::GenericOperatingSystem:jinit_GenericOperatingSystem_0()
   ::initFields_WindowsOS()
        Self:f_scalable := .T.
   RETURN Self

    
METHOD isAutoHide_0() CLASS WindowsOS
        RETURN .T.



