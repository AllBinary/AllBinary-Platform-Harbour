// Generated Code Do Not Modify
// package org.allbinary.time
#include "hbclass.ch"

CREATE CLASS TimeStampUtil INHERIT JObject
   VAR f_simpleDataFormat
   METHOD initFields_TimeStampUtil()
   METHOD jinit_TimeStampUtil_0()
   METHOD getAsString_0()
ENDCLASS

CREATE CLASS TimeStampUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TimeStampUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeStampUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeStampUtil_jstatics
    ::f_instance := TimeStampUtil():jinit_TimeStampUtil_0()
   RETURN Self

METHOD initFields_TimeStampUtil() CLASS TimeStampUtil
   TimeStampUtil_jcls()
    ::f_simpleDataFormat := SimpleDateFormat():jinit_SimpleDateFormat_1( e"yyyy-MM-dd HH:mm:ss.SSS" )
   RETURN Self

    
METHOD getInstance_0() CLASS TimeStampUtil_jstatics
        RETURN TimeStampUtil_jcls():f_instance

    
METHOD jinit_TimeStampUtil_0() CLASS TimeStampUtil
   ::JObject:jinit_JObject_0()
   ::initFields_TimeStampUtil()
   RETURN Self

    
METHOD getAsString_0() CLASS TimeStampUtil
   LOCAL l_calendar, l_date
        l_calendar := Calendar_jcls():getInstance_0()
        l_date := l_calendar:getTime_0()
        RETURN Self:f_simpleDataFormat:format_1( l_date )



