// Generated Code Do Not Modify
// package org.allbinary.time
#include "hbclass.ch"

CREATE CLASS TimeTypeTest INHERIT JObject
   METHOD initFields_TimeTypeTest()
   METHOD jinit_TimeTypeTest_0()
   METHOD isNight_returnsTrue_for_hours_less_than_6_0()
   METHOD isNight_returnsTrue_for_hours_gr_4c2fa9a0c7()
   METHOD isNight_returnsFalse_for_boundar_bc742c302f()
   METHOD getNightOrDay_returns_expected_label_0()
   METHOD getHourOfDay_long_converts_epoch_b0f567076c()
   METHOD isNight_long_expected_ranges_0()
   METHOD getNightOrDay_long_consistency_0()
   METHOD boundaries_day_for_long_based_api_0()
   METHOD constants_accessible_and_stable_0()
   METHOD getInstance_returns_same_singleton_0()
ENDCLASS

CREATE CLASS TimeTypeTest_jstatics
   METHOD jclinit()
   METHOD millisForHourLocal_1(l_hour)
ENDCLASS

FUNCTION TimeTypeTest_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeTypeTest_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeTypeTest_jstatics
   RETURN Self

METHOD initFields_TimeTypeTest() CLASS TimeTypeTest
   TimeTypeTest_jcls()
   RETURN Self

METHOD jinit_TimeTypeTest_0() CLASS TimeTypeTest
   ::JObject:jinit_JObject_0()
   ::initFields_TimeTypeTest()
   RETURN Self

    
METHOD millisForHourLocal_1(l_hour) CLASS TimeTypeTest_jstatics
   LOCAL l_cal
        l_cal := Calendar_jcls():getInstance_0()
        l_cal:set_2( Calendar_jcls():f_HOUR_OF_DAY, l_hour )
        l_cal:set_2( Calendar_jcls():f_MINUTE, 0 )
        l_cal:set_2( Calendar_jcls():f_SECOND, 0 )
        l_cal:set_2( Calendar_jcls():f_MILLISECOND, 0 )
        RETURN l_cal:getTimeInMillis_0()

    
METHOD isNight_returnsTrue_for_hours_less_than_6_0() CLASS TimeTypeTest
   LOCAL l_h, l_util
        FOR EACH l_h IN JR_Each( { 0, 1, 2, 3, 4, 5 } )
            l_util := TimeTypeTest_TestableTimeTypeUtil():jinit_TimeTypeTest_TestableTimeTypeUtil_1( l_h )
            Assertions_jcls():assertTrue_2( l_util:isNight_0(), ( e"Expected night for hour=" + JR_Str( l_h ) ) )
        NEXT
    RETURN NIL

    
METHOD isNight_returnsTrue_for_hours_gr_4c2fa9a0c7() CLASS TimeTypeTest
   LOCAL l_h, l_util
        FOR EACH l_h IN JR_Each( { 19, 20, 21, 22, 23 } )
            l_util := TimeTypeTest_TestableTimeTypeUtil():jinit_TimeTypeTest_TestableTimeTypeUtil_1( l_h )
            Assertions_jcls():assertTrue_2( l_util:isNight_0(), ( e"Expected night for hour=" + JR_Str( l_h ) ) )
        NEXT
    RETURN NIL

    
METHOD isNight_returnsFalse_for_boundar_bc742c302f() CLASS TimeTypeTest
   LOCAL l_h, l_util
        FOR EACH l_h IN JR_Each( { 6, 18 } )
            l_util := TimeTypeTest_TestableTimeTypeUtil():jinit_TimeTypeTest_TestableTimeTypeUtil_1( l_h )
            Assertions_jcls():assertFalse_2( l_util:isNight_0(), ( e"Expected day for boundary hour=" + JR_Str( l_h ) ) )
        NEXT
    RETURN NIL

    
METHOD getNightOrDay_returns_expected_label_0() CLASS TimeTypeTest
   LOCAL l_nightUtil, l_dayUtil
        l_nightUtil := TimeTypeTest_TestableTimeTypeUtil():jinit_TimeTypeTest_TestableTimeTypeUtil_1( 0 )
        Assertions_jcls():assertEquals_2( l_nightUtil:f_NIGHT, l_nightUtil:getNightOrDay_0() )
        l_dayUtil := TimeTypeTest_TestableTimeTypeUtil():jinit_TimeTypeTest_TestableTimeTypeUtil_1( 12 )
        Assertions_jcls():assertEquals_2( l_dayUtil:f_DAY, l_dayUtil:getNightOrDay_0() )
    RETURN NIL

    
METHOD getHourOfDay_long_converts_epoch_b0f567076c() CLASS TimeTypeTest
   LOCAL l_util, l_h, l_millis
        l_util := TimeTypeUtil():jinit_TimeTypeUtil_0()
        FOR EACH l_h IN JR_Each( { 0, 6, 12, 18, 23 } )
            l_millis := TimeTypeTest_jcls():millisForHourLocal_1( l_h )
            Assertions_jcls():assertEquals_3( l_h, l_util:getHourOfDay_1( l_millis ), ( e"Hour mismatch for h=" + JR_Str( l_h ) ) )
        NEXT
    RETURN NIL

    
METHOD isNight_long_expected_ranges_0() CLASS TimeTypeTest
   LOCAL l_util, l_h, l_millis
        l_util := TimeTypeUtil():jinit_TimeTypeUtil_0()
        FOR EACH l_h IN JR_Each( { 0, 1, 2, 3, 4, 5, 19, 20, 21, 22, 23 } )
            l_millis := TimeTypeTest_jcls():millisForHourLocal_1( l_h )
            Assertions_jcls():assertTrue_2( l_util:isNight_1( l_millis ), ( e"Expected night for hour=" + JR_Str( l_h ) ) )
        NEXT
        FOR EACH l_h IN JR_Each( { 6, 7, 12, 18 } )
            l_millis := TimeTypeTest_jcls():millisForHourLocal_1( l_h )
            Assertions_jcls():assertFalse_2( l_util:isNight_1( l_millis ), ( e"Expected day for hour=" + JR_Str( l_h ) ) )
        NEXT
    RETURN NIL

    
METHOD getNightOrDay_long_consistency_0() CLASS TimeTypeTest
   LOCAL l_util, l_nightMillis, l_dayMillis
        l_util := TimeTypeUtil():jinit_TimeTypeUtil_0()
        l_nightMillis := TimeTypeTest_jcls():millisForHourLocal_1( 0 )
        l_dayMillis := TimeTypeTest_jcls():millisForHourLocal_1( 12 )
        Assertions_jcls():assertEquals_2( l_util:f_NIGHT, l_util:getNightOrDay_1( l_nightMillis ) )
        Assertions_jcls():assertEquals_2( l_util:f_DAY, l_util:getNightOrDay_1( l_dayMillis ) )
    RETURN NIL

    
METHOD boundaries_day_for_long_based_api_0() CLASS TimeTypeTest
   LOCAL l_util, l_h, l_millis
        l_util := TimeTypeUtil():jinit_TimeTypeUtil_0()
        FOR EACH l_h IN JR_Each( { 6, 18 } )
            l_millis := TimeTypeTest_jcls():millisForHourLocal_1( l_h )
            Assertions_jcls():assertFalse_1( l_util:isNight_1( l_millis ) )
            Assertions_jcls():assertEquals_2( l_util:f_DAY, l_util:getNightOrDay_1( l_millis ) )
        NEXT
    RETURN NIL

    
METHOD constants_accessible_and_stable_0() CLASS TimeTypeTest
   LOCAL l_util
        l_util := TimeTypeUtil():jinit_TimeTypeUtil_0()
        Assertions_jcls():assertEquals_2( e"Night", l_util:f_NIGHT )
        Assertions_jcls():assertEquals_2( e"Day", l_util:f_DAY )
    RETURN NIL

    
METHOD getInstance_returns_same_singleton_0() CLASS TimeTypeTest
   LOCAL l_a, l_b
        l_a := TimeTypeUtil_jcls():getInstance_0()
        l_b := TimeTypeUtil_jcls():getInstance_0()
        Assertions_jcls():assertSame_2( l_a, l_b )
    RETURN NIL


CREATE CLASS TimeTypeTest_TestableTimeTypeUtil INHERIT TimeTypeUtil
   VAR f_hour INIT 0
   MESSAGE initFields_TimeTypeTest_TestableTimeTypeUtil METHOD jm1()
   MESSAGE jinit_TimeTypeTest_TestableTimeTypeUtil_1 METHOD jm2(l_hour)
   METHOD getHourOfDay_0()
ENDCLASS

CREATE CLASS TimeTypeTest_TestableTimeTypeUtil_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimeTypeTest_TestableTimeTypeUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeTypeTest_TestableTimeTypeUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeTypeTest_TestableTimeTypeUtil_jstatics
   RETURN Self

METHOD jm1() CLASS TimeTypeTest_TestableTimeTypeUtil
   TimeTypeTest_TestableTimeTypeUtil_jcls()
   RETURN Self

        
METHOD jm2(l_hour) CLASS TimeTypeTest_TestableTimeTypeUtil
   ::TimeTypeUtil:jinit_TimeTypeUtil_0()
   ::initFields_TimeTypeTest_TestableTimeTypeUtil()
            Self:f_hour := l_hour
   RETURN Self

        
METHOD getHourOfDay_0() CLASS TimeTypeTest_TestableTimeTypeUtil
            RETURN Self:f_hour



