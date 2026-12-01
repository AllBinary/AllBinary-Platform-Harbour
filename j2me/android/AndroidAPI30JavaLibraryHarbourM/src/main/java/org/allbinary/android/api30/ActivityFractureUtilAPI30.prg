// Generated Code Do Not Modify
// package org.allbinary.android.api30
#include "hbclass.ch"

CREATE CLASS ActivityFractureUtilAPI30 INHERIT ActivityFractureUtilAPI5
   METHOD initFields_ActivityFractureUtilAPI30()
   METHOD jinit_ActivityFractureUtilAPI30_0()
   METHOD setFullScreen_1(l_activity)
ENDCLASS

CREATE CLASS ActivityFractureUtilAPI30_jstatics
   VAR f_instance30
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ActivityFractureUtilAPI30_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ActivityFractureUtilAPI30_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ActivityFractureUtilAPI30_jstatics
    ::f_instance30 := ActivityFractureUtilAPI30():jinit_ActivityFractureUtilAPI30_0()
   RETURN Self

METHOD initFields_ActivityFractureUtilAPI30() CLASS ActivityFractureUtilAPI30
   ActivityFractureUtilAPI30_jcls()
   RETURN Self

METHOD jinit_ActivityFractureUtilAPI30_0() CLASS ActivityFractureUtilAPI30
   ::ActivityFractureUtilAPI5:jinit_ActivityFractureUtilAPI5_0()
   ::initFields_ActivityFractureUtilAPI30()
   RETURN Self

    
METHOD getInstance_0() CLASS ActivityFractureUtilAPI30_jstatics
        RETURN ActivityFractureUtilAPI30_jcls():f_instance30

    
METHOD setFullScreen_1(l_activity) CLASS ActivityFractureUtilAPI30
   LOCAL l_window, l_windowInsetsController
        l_window := l_activity:getWindow_0()
        l_windowInsetsController := WindowCompat_jcls():getInsetsController_2( l_window, l_window:getDecorView_0() )
        l_windowInsetsController:hide_1( WindowInsetsCompat_jcls():f_Type:systemBars_0() )
        l_windowInsetsController:setSystemBarsBehavior_1( WindowInsetsControllerCompat_jcls():f_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE )
    RETURN NIL



