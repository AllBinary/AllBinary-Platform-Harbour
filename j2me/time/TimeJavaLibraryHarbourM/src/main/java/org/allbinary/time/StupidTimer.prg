// Generated Code Do Not Modify
// package org.allbinary.time
#include "hbclass.ch"

CREATE CLASS StupidTimer INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_nullUtil
   VAR f_threadObjectUtil
   METHOD initFields_StupidTimer()
   METHOD jinit_StupidTimer_0()
   METHOD visitBool_1(l_visitorInterface)
   METHOD visit_2(l_visitorInterface, l_timeDelayHelper)
   METHOD stopWaiting_0()
ENDCLASS

CREATE CLASS StupidTimer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StupidTimer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StupidTimer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StupidTimer_jstatics
   RETURN Self

METHOD initFields_StupidTimer() CLASS StupidTimer
   StupidTimer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_nullUtil := NullUtil_jcls():getInstance_0()
    ::f_threadObjectUtil := ThreadObjectUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_StupidTimer_0() CLASS StupidTimer
   ::JObject:jinit_JObject_0()
   ::initFields_StupidTimer()
   RETURN Self

    
METHOD visitBool_1(l_visitorInterface) CLASS StupidTimer
   LOCAL l_result, l_result2
        l_result := l_visitorInterface:visit_1( Self:f_nullUtil:f_NULL_OBJECT )
        l_result2 := l_result:booleanValue_0()
        RETURN l_result2

    
METHOD visit_2(l_visitorInterface, l_timeDelayHelper) CLASS StupidTimer
   LOCAL l_tookTooLong, l_WAITING_FOR, l_index
        l_tookTooLong := .F.
        l_WAITING_FOR := e"Waiting for: "
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( l_WAITING_FOR ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_visitorInterface ) ):toString_0(), Self, Self:f_commonStrings:f_VISIT )
        l_index := 0
        DO WHILE ::visitBool_1( l_visitorInterface )
            IF ( JR_IRem( l_index, 10 ) == 0 )
                PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( l_WAITING_FOR ):appendint_1( l_index ):toString_0(), Self, Self:f_commonStrings:f_VISIT )
            ENDIF
            l_index++
            // synchronized
                Self:f_threadObjectUtil:waitObjectFor_2( Self, 1800 )
            IF l_timeDelayHelper:isTimeTNT_0()
                l_tookTooLong := .T.
                EXIT
            ENDIF
        ENDDO
        IF l_tookTooLong
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_VISIT, Exception():jinit_Exception_1( StringMaker():jinit_StringMaker_0():append_1( e"Took Too Long: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_visitorInterface ) ):toString_0() ) )
        ELSE
            PreLogUtil_jcls():put_3( l_timeDelayHelper:toString_0(), Self, Self:f_commonStrings:f_VISIT )
        ENDIF
    RETURN NIL

    
METHOD stopWaiting_0() CLASS StupidTimer
        // synchronized
            Self:f_threadObjectUtil:notifyObject_1( Self )
    RETURN NIL



