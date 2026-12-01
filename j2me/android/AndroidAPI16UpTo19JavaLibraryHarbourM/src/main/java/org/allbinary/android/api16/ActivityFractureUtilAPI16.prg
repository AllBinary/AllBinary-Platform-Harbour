// Generated Code Do Not Modify
// package org.allbinary.android.api16
#include "hbclass.ch"

CREATE CLASS ActivityFractureUtilAPI16 INHERIT ActivityFractureUtilAPI5
   METHOD initFields_ActivityFractureUtilAPI16()
   METHOD jinit_ActivityFractureUtilAPI16_0()
   METHOD setFullScreen_1(l_activity)
ENDCLASS

CREATE CLASS ActivityFractureUtilAPI16_jstatics
   VAR f_instance16
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ActivityFractureUtilAPI16_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ActivityFractureUtilAPI16_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ActivityFractureUtilAPI16_jstatics
    ::f_instance16 := ActivityFractureUtilAPI16():jinit_ActivityFractureUtilAPI16_0()
   RETURN Self

METHOD initFields_ActivityFractureUtilAPI16() CLASS ActivityFractureUtilAPI16
   ActivityFractureUtilAPI16_jcls()
   RETURN Self

METHOD jinit_ActivityFractureUtilAPI16_0() CLASS ActivityFractureUtilAPI16
   ::ActivityFractureUtilAPI5:jinit_ActivityFractureUtilAPI5_0()
   ::initFields_ActivityFractureUtilAPI16()
   RETURN Self

    
METHOD getInstance_0() CLASS ActivityFractureUtilAPI16_jstatics
        RETURN ActivityFractureUtilAPI16_jcls():f_instance16

    
METHOD setFullScreen_1(l_activity) CLASS ActivityFractureUtilAPI16
   LOCAL l_decorView, l_visibility
        l_decorView := l_activity:getWindow_0():getDecorView_0()
        l_visibility := JR_I32( hb_bitOr( View_jcls():f_SYSTEM_UI_FLAG_HIDE_NAVIGATION, View_jcls():f_SYSTEM_UI_FLAG_FULLSCREEN ) )
        l_decorView:setSystemUiVisibility_1( l_visibility )
    RETURN NIL



