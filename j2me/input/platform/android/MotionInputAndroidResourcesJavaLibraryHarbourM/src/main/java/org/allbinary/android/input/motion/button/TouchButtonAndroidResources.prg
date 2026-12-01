// Generated Code Do Not Modify
// package org.allbinary.android.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonAndroidResources INHERIT Init
   MESSAGE initFields_TouchButtonAndroidResources METHOD jm1()
   METHOD jinit_TouchButtonAndroidResources_0()
   METHOD init_0()
ENDCLASS

CREATE CLASS TouchButtonAndroidResources_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonAndroidResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonAndroidResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonAndroidResources_jstatics
   RETURN Self

METHOD jm1() CLASS TouchButtonAndroidResources
   TouchButtonAndroidResources_jcls()
   RETURN Self

METHOD jinit_TouchButtonAndroidResources_0() CLASS TouchButtonAndroidResources
   ::Init:jinit_Init_0()
   ::initFields_TouchButtonAndroidResources()
   RETURN Self

    
METHOD init_0() CLASS TouchButtonAndroidResources
   LOCAL l_resourceUtil, l_androidResources, l_RESOURCE_STRING_ARRAY, l_RESOURCE_ARRAY, l_index, jvforN70306
        l_resourceUtil := ResourceUtil_jcls():getInstance_0()
        l_androidResources := AndroidResources_jcls():getInstance_0()
        l_RESOURCE_STRING_ARRAY := { TouchButtonBlankResource_jcls():getInstance_0(), TouchButtonGenericActionResource_jcls():getInstance_0(), TouchButtonStartResource_jcls():getInstance_0(), TouchButtonUpResource_jcls():getInstance_0(), TouchButtonDownResource_jcls():getInstance_0(), TouchButtonTurnLeftResource_jcls():getInstance_0(), TouchButtonTurnRightResource_jcls():getInstance_0(), TouchButtonStrafeLeftResource_jcls():getInstance_0(), TouchButtonStrafeRightResource_jcls():getInstance_0() }
        l_RESOURCE_ARRAY := JR_NewArray( Len( l_RESOURCE_STRING_ARRAY ), 0 )
        IF ( CommonButtons_jcls():getInstance_0():f_STANDARD_BUTTON_SIZE == 128 )
            l_RESOURCE_ARRAY[ 1 ] := l_androidResources:f_raw:f_touch_button_128_by_128
            l_RESOURCE_ARRAY[ 2 ] := l_androidResources:f_raw:f_touch_button_generic_action_128_by_128
            l_RESOURCE_ARRAY[ 3 ] := l_androidResources:f_raw:f_touch_button_start_128_by_128
            l_RESOURCE_ARRAY[ 4 ] := l_androidResources:f_raw:f_touch_button_up_arrow_128_by_128
            l_RESOURCE_ARRAY[ 5 ] := l_androidResources:f_raw:f_touch_button_down_arrow_128_by_128
            l_RESOURCE_ARRAY[ 6 ] := l_androidResources:f_raw:f_touch_button_turn_left_arrow_128_by_128
            l_RESOURCE_ARRAY[ 7 ] := l_androidResources:f_raw:f_touch_button_turn_right_arrow_128_by_128
            l_RESOURCE_ARRAY[ 8 ] := l_androidResources:f_raw:f_touch_button_strafe_left_arrow_128_by_128
            l_RESOURCE_ARRAY[ 9 ] := l_androidResources:f_raw:f_touch_button_strafe_right_arrow_128_by_128
            IF OperatingSystemFactory_jcls():getInstance_0():getOperatingSystemInstance_0():isOverScan_0()
                l_resourceUtil:addResource_2( l_RESOURCE_STRING_ARRAY[ 3 ]:f_HINT, Integer_jcls():valueOf_1( l_androidResources:f_raw:f_ouya_o ) )
            ENDIF
        ELSE
            l_RESOURCE_ARRAY[ 1 ] := l_androidResources:f_raw:f_touch_button_64_by_64
            l_RESOURCE_ARRAY[ 2 ] := l_androidResources:f_raw:f_touch_button_generic_action_64_by_64
            l_RESOURCE_ARRAY[ 3 ] := l_androidResources:f_raw:f_touch_button_start_64_by_64
            l_RESOURCE_ARRAY[ 4 ] := l_androidResources:f_raw:f_touch_button_up_arrow_64_by_64
            l_RESOURCE_ARRAY[ 5 ] := l_androidResources:f_raw:f_touch_button_down_arrow_64_by_64
            l_RESOURCE_ARRAY[ 6 ] := l_androidResources:f_raw:f_touch_button_turn_left_arrow_64_by_64
            l_RESOURCE_ARRAY[ 7 ] := l_androidResources:f_raw:f_touch_button_turn_right_arrow_64_by_64
            l_RESOURCE_ARRAY[ 8 ] := l_androidResources:f_raw:f_touch_button_strafe_left_arrow_64_by_64
            l_RESOURCE_ARRAY[ 9 ] := l_androidResources:f_raw:f_touch_button_strafe_right_arrow_64_by_64
        ENDIF
        l_index := 0
        jvforN70306 := .T.
        DO WHILE IIF( jvforN70306, ( jvforN70306 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_RESOURCE_ARRAY ) ) )
            l_resourceUtil:addResource_2( l_RESOURCE_STRING_ARRAY[ l_index + 1 ]:f_RESOURCE, Integer_jcls():valueOf_1( l_RESOURCE_ARRAY[ l_index + 1 ] ) )
        ENDDO
    RETURN NIL



