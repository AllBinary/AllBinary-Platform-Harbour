// Generated Code Do Not Modify
// package org.allbinary.android.api1
#include "hbclass.ch"

CREATE CLASS ActivityFractureUtilAPI1 INHERIT ActivityFractureUtil
   METHOD initFields_ActivityFractureUtilAPI1()
   METHOD jinit_ActivityFractureUtilAPI1_0()
   METHOD process_1(l_activity)
   METHOD setFullScreen_1(l_activity)
ENDCLASS

CREATE CLASS ActivityFractureUtilAPI1_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ActivityFractureUtilAPI1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ActivityFractureUtilAPI1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ActivityFractureUtilAPI1_jstatics
    ::f_instance := ActivityFractureUtilAPI1():jinit_ActivityFractureUtilAPI1_0()
   RETURN Self

METHOD initFields_ActivityFractureUtilAPI1() CLASS ActivityFractureUtilAPI1
   ActivityFractureUtilAPI1_jcls()
   RETURN Self

METHOD jinit_ActivityFractureUtilAPI1_0() CLASS ActivityFractureUtilAPI1
   ::ActivityFractureUtil:jinit_ActivityFractureUtil_0()
   ::initFields_ActivityFractureUtilAPI1()
   RETURN Self

    
METHOD getInstance_0() CLASS ActivityFractureUtilAPI1_jstatics
        RETURN ActivityFractureUtilAPI1_jcls():f_instance

    
METHOD process_1(l_activity) CLASS ActivityFractureUtilAPI1
    RETURN NIL

    
METHOD setFullScreen_1(l_activity) CLASS ActivityFractureUtilAPI1
        l_activity:getWindow_0():setFlags_2( WindowManager_jcls():f_LayoutParams:f_FLAG_FULLSCREEN, WindowManager_jcls():f_LayoutParams:f_FLAG_FULLSCREEN )
    RETURN NIL



