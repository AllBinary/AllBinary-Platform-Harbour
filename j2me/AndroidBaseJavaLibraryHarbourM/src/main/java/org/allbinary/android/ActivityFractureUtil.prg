// Generated Code Do Not Modify
// package org.allbinary.android
#include "hbclass.ch"

CREATE CLASS ActivityFractureUtil INHERIT JObject
   METHOD initFields_ActivityFractureUtil()
   METHOD jinit_ActivityFractureUtil_0()
   METHOD process_1(l_activity)
   METHOD setFullScreen_1(l_activity)
ENDCLASS

CREATE CLASS ActivityFractureUtil_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ActivityFractureUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ActivityFractureUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ActivityFractureUtil_jstatics
   RETURN Self

METHOD initFields_ActivityFractureUtil() CLASS ActivityFractureUtil
   ActivityFractureUtil_jcls()
   RETURN Self

METHOD jinit_ActivityFractureUtil_0() CLASS ActivityFractureUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ActivityFractureUtil()
   RETURN Self

    
METHOD process_1(l_activity) CLASS ActivityFractureUtil
    RETURN NIL

    
METHOD setFullScreen_1(l_activity) CLASS ActivityFractureUtil
    RETURN NIL



