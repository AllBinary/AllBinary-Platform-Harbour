// Generated Code Do Not Modify
// package org.allbinary.android.api5
#include "hbclass.ch"

CREATE CLASS ActivityFractureUtilAPI5 INHERIT ActivityFractureUtilAPI1
   VAR f_FEATURE_TOUCHSCREEN_MULTITOUCH
   VAR f_FEATURE_TOUCHSCREEN
   VAR f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT
   METHOD initFields_ActivityFractureUtilAPI5()
   METHOD jinit_ActivityFractureUtilAPI5_0()
   METHOD process_1(l_activity)
   METHOD isTouch_1(l_activity)
   METHOD isMultiTouch_1(l_activity)
   METHOD isMultiTouchDistinct_1(l_activity)
   METHOD isFeature_2(l_activity, l_property)
ENDCLASS

CREATE CLASS ActivityFractureUtilAPI5_jstatics
   VAR f_instance5
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ActivityFractureUtilAPI5_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ActivityFractureUtilAPI5_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ActivityFractureUtilAPI5_jstatics
    ::f_instance5 := ActivityFractureUtilAPI5():jinit_ActivityFractureUtilAPI5_0()
   RETURN Self

METHOD initFields_ActivityFractureUtilAPI5() CLASS ActivityFractureUtilAPI5
   ActivityFractureUtilAPI5_jcls()
    ::f_FEATURE_TOUCHSCREEN_MULTITOUCH := e"android.hardware.touchscreen.multitouch"
    ::f_FEATURE_TOUCHSCREEN := e"android.hardware.touchscreen"
    ::f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT := e"android.hardware.touchscreen.multitouch.distinct"
   RETURN Self

METHOD jinit_ActivityFractureUtilAPI5_0() CLASS ActivityFractureUtilAPI5
   ::ActivityFractureUtilAPI1:jinit_ActivityFractureUtilAPI1_0()
   ::initFields_ActivityFractureUtilAPI5()
   RETURN Self

    
METHOD getInstance_0() CLASS ActivityFractureUtilAPI5_jstatics
        RETURN ActivityFractureUtilAPI5_jcls():f_instance5

    
METHOD process_1(l_activity) CLASS ActivityFractureUtilAPI5
   LOCAL l_touchScreenFactory, l_touchScreenTypeFactory, l_commonStrings
        l_touchScreenFactory := TouchScreenFactory_jcls():getInstance_0()
        l_touchScreenTypeFactory := TouchScreenTypeFactory_jcls():getInstance_0()
        l_touchScreenFactory:setTouch_1( ::isTouch_1( l_activity ) )
        l_touchScreenFactory:setMultiTouch_1( ::isMultiTouch_1( l_activity ) )
        l_touchScreenFactory:setMultiTouchDistinct_1( ::isMultiTouchDistinct_1( l_activity ) )
        l_touchScreenTypeFactory:update_1( l_activity )
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        PreLogUtil_jcls():put_3( l_touchScreenFactory:toString_0(), Self, l_commonStrings:f_PROCESS )
    RETURN NIL

    
METHOD isTouch_1(l_activity) CLASS ActivityFractureUtilAPI5
        RETURN ::isFeature_2( l_activity, Self:f_FEATURE_TOUCHSCREEN )

    
METHOD isMultiTouch_1(l_activity) CLASS ActivityFractureUtilAPI5
        RETURN ::isFeature_2( l_activity, Self:f_FEATURE_TOUCHSCREEN_MULTITOUCH )

    
METHOD isMultiTouchDistinct_1(l_activity) CLASS ActivityFractureUtilAPI5
        RETURN ::isFeature_2( l_activity, Self:f_FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT )

    
METHOD isFeature_2(l_activity, l_property) CLASS ActivityFractureUtilAPI5
        RETURN l_activity:getPackageManager_0():hasSystemFeature_1( l_property )



