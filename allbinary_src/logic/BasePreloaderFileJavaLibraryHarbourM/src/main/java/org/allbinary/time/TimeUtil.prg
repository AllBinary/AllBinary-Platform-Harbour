// Generated Code Do Not Modify
// package org.allbinary.time
#include "hbclass.ch"

CREATE CLASS TimeUtil INHERIT JObject
   METHOD initFields_TimeUtil()
   METHOD jinit_TimeUtil_0()
   METHOD setCalendar_5(l_calendar, l_yearString, l_monthString, l_dayString, l_hourString)
   METHOD setCalendarWithTime_7(l_calendar, l_yearString, l_monthString, l_dayString, l_hourString, l_minuteString, l_secondString)
   METHOD setExpirationCalendar_7(l_calendar, l_yearsString, l_monthsString, l_daysString, l_hoursString, l_minutesString, l_secondsString)
   METHOD getTotalTime_6(l_yearString, l_monthString, l_dayString, l_hourString, l_minuteString, l_secondString)
ENDCLASS

CREATE CLASS TimeUtil_jstatics
   VAR f_instance
   VAR f_calendar
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TimeUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeUtil_jstatics
    ::f_instance := TimeUtil():jinit_TimeUtil_0()
    ::f_calendar := Calendar_jcls():getInstance_0()
   RETURN Self

METHOD initFields_TimeUtil() CLASS TimeUtil
   TimeUtil_jcls()
   RETURN Self

METHOD jinit_TimeUtil_0() CLASS TimeUtil
   ::JObject:jinit_JObject_0()
   ::initFields_TimeUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS TimeUtil_jstatics
        RETURN TimeUtil_jcls():f_instance

    
METHOD setCalendar_5(l_calendar, l_yearString, l_monthString, l_dayString, l_hourString) CLASS TimeUtil
   LOCAL l_year, l_month, l_day, l_hour
        l_year := l_yearString:intValue_0()
        l_month := l_monthString:intValue_0()
        l_day := l_dayString:intValue_0()
        l_hour := l_hourString:intValue_0()
        l_calendar:set_5( l_year, l_month, l_day, l_hour, 0 )
    RETURN NIL

    
METHOD setCalendarWithTime_7(l_calendar, l_yearString, l_monthString, l_dayString, l_hourString, l_minuteString, l_secondString) CLASS TimeUtil
   LOCAL l_year, l_month, l_day, l_hour, l_minute, l_second
        l_year := l_yearString:intValue_0()
        l_month := l_monthString:intValue_0()
        l_day := l_dayString:intValue_0()
        l_hour := l_hourString:intValue_0()
        l_minute := l_minuteString:intValue_0()
        l_second := l_secondString:intValue_0()
        l_calendar:set_6( l_year, l_month, l_day, l_hour, l_minute, l_second )
    RETURN NIL

    
METHOD setExpirationCalendar_7(l_calendar, l_yearsString, l_monthsString, l_daysString, l_hoursString, l_minutesString, l_secondsString) CLASS TimeUtil
   LOCAL l_year, l_month, l_day, l_hour, l_minute, l_second
        l_year := JR_I32( l_calendar:get_1( Calendar_jcls():f_YEAR ) + l_yearsString:intValue_0() )
        l_month := JR_I32( l_calendar:get_1( Calendar_jcls():f_MONTH ) + l_monthsString:intValue_0() )
        l_day := JR_I32( l_calendar:get_1( Calendar_jcls():f_DAY_OF_MONTH ) + l_daysString:intValue_0() )
        l_hour := JR_I32( l_calendar:get_1( Calendar_jcls():f_HOUR ) + l_hoursString:intValue_0() )
        l_minute := JR_I32( l_calendar:get_1( Calendar_jcls():f_MINUTE ) + l_minutesString:intValue_0() )
        l_second := JR_I32( l_calendar:get_1( Calendar_jcls():f_SECOND ) + l_secondsString:intValue_0() )
        l_calendar:set_6( l_year, l_month, l_day, l_hour, l_minute, l_second )
    RETURN NIL

    
METHOD getTotalTime_6(l_yearString, l_monthString, l_dayString, l_hourString, l_minuteString, l_secondString) CLASS TimeUtil
   LOCAL l_time, l_timeDelta
        l_time := TimeUtil_jcls():f_calendar:getTimeInMillis_0()
        ::setExpirationCalendar_7( TimeUtil_jcls():f_calendar, l_yearString, l_monthString, l_dayString, l_hourString, l_minuteString, l_secondString )
        l_timeDelta := TimeUtil_jcls():f_calendar:getTimeInMillis_0()
        RETURN JR_I64( l_timeDelta - l_time )



