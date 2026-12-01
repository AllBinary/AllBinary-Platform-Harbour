// Generated Code Do Not Modify
// package org.allbinary.logic.system.os
#include "hbclass.ch"

CREATE CLASS NoOperatingSystem INHERIT GenericOperatingSystem
   METHOD initFields_NoOperatingSystem()
   METHOD jinit_NoOperatingSystem_0()
ENDCLASS

CREATE CLASS NoOperatingSystem_jstatics
   VAR f_NO_OPERATING_SYSTEM
   METHOD jclinit()
ENDCLASS

FUNCTION NoOperatingSystem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoOperatingSystem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoOperatingSystem_jstatics
    ::f_NO_OPERATING_SYSTEM := GenericOperatingSystem():jinit_GenericOperatingSystem_0()
   RETURN Self

METHOD initFields_NoOperatingSystem() CLASS NoOperatingSystem
   NoOperatingSystem_jcls()
   RETURN Self

    
METHOD jinit_NoOperatingSystem_0() CLASS NoOperatingSystem
   ::GenericOperatingSystem:jinit_GenericOperatingSystem_0()
   ::initFields_NoOperatingSystem()
   RETURN Self



