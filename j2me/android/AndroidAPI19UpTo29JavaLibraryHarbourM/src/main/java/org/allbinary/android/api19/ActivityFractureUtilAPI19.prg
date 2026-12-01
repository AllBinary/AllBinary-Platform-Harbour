// Generated Code Do Not Modify
// package org.allbinary.android.api19
#include "hbclass.ch"

CREATE CLASS ActivityFractureUtilAPI19 INHERIT ActivityFractureUtilAPI5
   METHOD initFields_ActivityFractureUtilAPI19()
   METHOD jinit_ActivityFractureUtilAPI19_0()
   METHOD setFullScreen_1(l_activity)
ENDCLASS

CREATE CLASS ActivityFractureUtilAPI19_jstatics
   VAR f_instance19
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ActivityFractureUtilAPI19_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ActivityFractureUtilAPI19_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ActivityFractureUtilAPI19_jstatics
    ::f_instance19 := ActivityFractureUtilAPI19():jinit_ActivityFractureUtilAPI19_0()
   RETURN Self

METHOD initFields_ActivityFractureUtilAPI19() CLASS ActivityFractureUtilAPI19
   ActivityFractureUtilAPI19_jcls()
   RETURN Self

METHOD jinit_ActivityFractureUtilAPI19_0() CLASS ActivityFractureUtilAPI19
   ::ActivityFractureUtilAPI5:jinit_ActivityFractureUtilAPI5_0()
   ::initFields_ActivityFractureUtilAPI19()
   RETURN Self

    
METHOD getInstance_0() CLASS ActivityFractureUtilAPI19_jstatics
        RETURN ActivityFractureUtilAPI19_jcls():f_instance19

    
METHOD setFullScreen_1(l_activity) CLASS ActivityFractureUtilAPI19
   LOCAL l_decorView, l_visibility
        l_decorView := l_activity:getWindow_0():getDecorView_0()
        l_visibility := JR_I32( hb_bitOr( JR_I32( hb_bitOr( View_jcls():f_SYSTEM_UI_FLAG_IMMERSIVE_STICKY, View_jcls():f_SYSTEM_UI_FLAG_HIDE_NAVIGATION ) ), View_jcls():f_SYSTEM_UI_FLAG_FULLSCREEN ) )
        l_decorView:setSystemUiVisibility_1( l_visibility )
    RETURN NIL



