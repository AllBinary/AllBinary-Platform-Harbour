// Generated Code Do Not Modify
// package org.allbinary.time
#include "hbclass.ch"

CREATE CLASS TimeTypeUtil INHERIT JObject
   VAR f_NIGHT
   VAR f_DAY
   METHOD initFields_TimeTypeUtil()
   METHOD jinit_TimeTypeUtil_0()
   METHOD isNight_0()
   METHOD getHourOfDay_0()
   METHOD getNightOrDay_0()
   METHOD getHourOfDay_1(l_timeInMillis)
   METHOD isNight_1(l_timeInMillis)
   METHOD getNightOrDay_1(l_timeInMillis)
ENDCLASS

CREATE CLASS TimeTypeUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TimeTypeUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeTypeUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeTypeUtil_jstatics
    ::f_instance := TimeTypeUtil():jinit_TimeTypeUtil_0()
   RETURN Self

METHOD initFields_TimeTypeUtil() CLASS TimeTypeUtil
   TimeTypeUtil_jcls()
    ::f_NIGHT := e"Night"
    ::f_DAY := e"Day"
   RETURN Self

METHOD jinit_TimeTypeUtil_0() CLASS TimeTypeUtil
   ::JObject:jinit_JObject_0()
   ::initFields_TimeTypeUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS TimeTypeUtil_jstatics
        RETURN TimeTypeUtil_jcls():f_instance

    
METHOD isNight_0() CLASS TimeTypeUtil
   LOCAL l_hoursOfDay
        l_hoursOfDay := ::getHourOfDay_0()
        RETURN ( ( l_hoursOfDay < 6 ) .OR. ( l_hoursOfDay > 18 ) )

    
METHOD getHourOfDay_0() CLASS TimeTypeUtil
   LOCAL l_calendar
        l_calendar := Calendar_jcls():getInstance_0()
        RETURN l_calendar:get_1( Calendar_jcls():f_HOUR_OF_DAY )

    
METHOD getNightOrDay_0() CLASS TimeTypeUtil
        RETURN IIF( ::isNight_0(), Self:f_NIGHT, Self:f_DAY )

    
METHOD getHourOfDay_1(l_timeInMillis) CLASS TimeTypeUtil
   LOCAL l_calendar
        l_calendar := Calendar_jcls():getInstance_0()
        l_calendar:setTimeInMillis_1( l_timeInMillis )
        RETURN l_calendar:get_1( Calendar_jcls():f_HOUR_OF_DAY )

    
METHOD isNight_1(l_timeInMillis) CLASS TimeTypeUtil
   LOCAL l_hoursOfDay
        l_hoursOfDay := ::getHourOfDay_1( l_timeInMillis )
        RETURN ( ( l_hoursOfDay < 6 ) .OR. ( l_hoursOfDay > 18 ) )

    
METHOD getNightOrDay_1(l_timeInMillis) CLASS TimeTypeUtil
        RETURN IIF( ::isNight_1( l_timeInMillis ), Self:f_NIGHT, Self:f_DAY )



