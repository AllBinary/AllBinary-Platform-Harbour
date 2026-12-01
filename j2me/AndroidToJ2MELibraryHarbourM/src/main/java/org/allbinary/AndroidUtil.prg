// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS AndroidUtil INHERIT JObject
   METHOD initFields_AndroidUtil()
   METHOD jinit_AndroidUtil_0()
ENDCLASS

CREATE CLASS AndroidUtil_jstatics
   VAR f_NULL_ACTIVITY
   VAR f_version INIT 0
   METHOD jclinit()
   METHOD isMemoryRestrictive_0()
   METHOD isAndroid_0()
ENDCLASS

FUNCTION AndroidUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidUtil_jstatics
    ::f_NULL_ACTIVITY := Activity():jinit_Activity_0()
    ::f_version := Integer_jcls():parseInt_1( Build_jcls():f_VERSION:f_SDK )
   RETURN Self

METHOD initFields_AndroidUtil() CLASS AndroidUtil
   AndroidUtil_jcls()
   RETURN Self

METHOD jinit_AndroidUtil_0() CLASS AndroidUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidUtil()
   RETURN Self

    
METHOD isMemoryRestrictive_0() CLASS AndroidUtil_jstatics
        IF ( AndroidUtil_jcls():f_version < 30 )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isAndroid_0() CLASS AndroidUtil_jstatics
        RETURN .T.



