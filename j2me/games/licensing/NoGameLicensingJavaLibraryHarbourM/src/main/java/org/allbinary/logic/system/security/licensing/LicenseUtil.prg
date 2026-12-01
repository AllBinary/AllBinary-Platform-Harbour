// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LicenseUtil INHERIT JObject
   METHOD initFields_LicenseUtil()
   METHOD jinit_LicenseUtil_0()
   METHOD init_0()
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD shouldWait_1(l_commandListener)
ENDCLASS

CREATE CLASS LicenseUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LicenseUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseUtil_jstatics
    ::f_instance := LicenseUtil():jinit_LicenseUtil_0()
   RETURN Self

METHOD initFields_LicenseUtil() CLASS LicenseUtil
   LicenseUtil_jcls()
   RETURN Self

METHOD jinit_LicenseUtil_0() CLASS LicenseUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS LicenseUtil_jstatics
        RETURN LicenseUtil_jcls():f_instance

    
METHOD init_0() CLASS LicenseUtil
    RETURN NIL

    
METHOD isRunning_0() CLASS LicenseUtil
        RETURN .F.

    
METHOD setRunning_1(l_running) CLASS LicenseUtil
    RETURN NIL

    
METHOD shouldWait_1(l_commandListener) CLASS LicenseUtil
        RETURN ::isRunning_0()



