// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LockedUtil INHERIT JObject
   METHOD initFields_LockedUtil()
   METHOD jifaces()
   METHOD jinit_LockedUtil_0()
   METHOD isLocked_0()
   METHOD isLockedFeature_1(l_lockableFeatrue)
ENDCLASS

CREATE CLASS LockedUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LockedUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LockedUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LockedUtil_jstatics
    ::f_instance := LockedUtil():jinit_LockedUtil_0()
   RETURN Self

METHOD initFields_LockedUtil() CLASS LockedUtil
   LockedUtil_jcls()
   RETURN Self

METHOD jifaces() CLASS LockedUtil
   RETURN " LockedUtilInterface " + ::JObject:jifaces()

METHOD jinit_LockedUtil_0() CLASS LockedUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LockedUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS LockedUtil_jstatics
        RETURN LockedUtil_jcls():f_instance

    
METHOD isLocked_0() CLASS LockedUtil
        RETURN .T.

    
METHOD isLockedFeature_1(l_lockableFeatrue) CLASS LockedUtil
        RETURN .T.



