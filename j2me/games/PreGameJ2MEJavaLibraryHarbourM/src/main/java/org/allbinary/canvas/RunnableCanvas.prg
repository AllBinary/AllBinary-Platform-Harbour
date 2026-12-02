// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS RunnableCanvas INHERIT MyCanvas
   VAR f_nullUtil
   VAR f_stdUtil
   VAR f_systemWrapper
   VAR f_tsUtil
   VAR f_thread_0
   VAR f_currentThread
   VAR f_running INIT .F.
   VAR f_loopTimeHelper
   VAR f_runnableCanvasRefreshHelper
   VAR f_commonLabels
   VAR f_threadObjectUtil
   VAR f_SET_RUNNING
   VAR f_IS_RUNNING
   VAR f_THREAD_6
   VAR f_NOT_EQUAL
   VAR f_PAUSE_SLEEP
   VAR f_START_PAUSE
   VAR f_END_PAUSE
   VAR f_PROCESS_LOOP_SLEEP
   VAR f_pauseWait INIT 0
   VAR f_notified INIT .F.
   METHOD initFields_RunnableCanvas()
   METHOD jifaces()
   METHOD jinit_RunnableCanvas_3(l_commandListener, l_childNameList, l_hasParam)
   METHOD initCommands_1(l_cmdListener)
   METHOD isMainCanvas_0()
   METHOD setThread_1(l_thread)
   METHOD setRunning_1(l_running)
   METHOD isRunning_0()
   METHOD getLoopTimeHelperP_0()
   METHOD setWait_1(l_wait)
   METHOD getWait_0()
   METHOD setCurrentThread_0()
   METHOD setCurrentThreadFake_0()
   METHOD showNotify_0()
   METHOD stopWaiting_0()
   METHOD waitOnNotify_1_long(l_wait)
   METHOD processSleep_0()
   METHOD isPausable_0()
   METHOD processGameSleep_1(l_sleep)
   METHOD processLoopSleep_0()
   METHOD isSingleThread_0()
   METHOD run_0()
   METHOD end2_0()
   METHOD getType_0()
   METHOD waitOnNotify_1_int(a1)
   METHOD waitOnNotify_1(a1)
ENDCLASS

CREATE CLASS RunnableCanvas_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RunnableCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RunnableCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RunnableCanvas_jstatics
   RETURN Self

METHOD initFields_RunnableCanvas() CLASS RunnableCanvas
   RunnableCanvas_jcls()
    ::f_nullUtil := NullUtil_jcls():getInstance_0()
    ::f_stdUtil := StdUtil_jcls():getInstance_0()
    ::f_systemWrapper := ABSystemWrapper_jcls():getInstance_0()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_thread_0 := NullThread_jcls():f_NULL_THREAD
    ::f_currentThread := NullThread_jcls():f_NULL_THREAD
    ::f_loopTimeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( NullWaitGameRunnable_jcls():getInstance_0():f_WAIT )
    ::f_runnableCanvasRefreshHelper := Processor_jcls():getInstance_0()
    ::f_commonLabels := CommonLabels_jcls():getInstance_0()
    ::f_threadObjectUtil := ThreadObjectUtil_jcls():getInstance_0()
    ::f_SET_RUNNING := e"setRunning"
    ::f_IS_RUNNING := e"isRunning"
    ::f_THREAD_6 := e"Thread: "
    ::f_NOT_EQUAL := e" != "
    ::f_PAUSE_SLEEP := e"pause sleep"
    ::f_START_PAUSE := e"start pause - game thread sleep at: "
    ::f_END_PAUSE := e"end pause - game thread sleep at: "
    ::f_PROCESS_LOOP_SLEEP := e"processLoopSleep"
    ::f_pauseWait := 0
    ::f_notified := .F.
   RETURN Self

METHOD jifaces() CLASS RunnableCanvas
   RETURN " RunnableInterface " + ::MyCanvas:jifaces()

    
METHOD jinit_RunnableCanvas_3(l_commandListener, l_childNameList, l_hasParam) CLASS RunnableCanvas
        ::MyCanvas:jinit_MyCanvas_2( CommonStrings_jcls():getInstance_0():f_UNKNOWN, l_childNameList )
        ::initFields_RunnableCanvas()
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"RunnableCanvas delay: " ):appendint_1( Self:f_loopTimeHelper:f_delay ):toString_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_runnableCanvasRefreshHelper := RunnableCanvasRefreshHelper():jinit_RunnableCanvasRefreshHelper_1( Self )
        IF ( l_commandListener != NIL )
            ::initCommands_1( l_commandListener )
        ELSEIF l_hasParam
            Self:f_logUtil:putF_3( e"commandListener was null", Self, e"initCommands" )
        ENDIF
   RETURN Self

    
METHOD initCommands_1(l_cmdListener) CLASS RunnableCanvas
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_NOT_IMPLEMENTED, Self, e"initCommands" )
    RETURN NIL

    
METHOD isMainCanvas_0() CLASS RunnableCanvas
        IF ( ::getCustomCommandListener_0() != NIL )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD setThread_1(l_thread) CLASS RunnableCanvas
        Self:f_thread_0 := l_thread
    RETURN NIL

    
METHOD setRunning_1(l_running) CLASS RunnableCanvas
        Self:f_running := l_running
        IF ( ! Self:f_running )
            Self:f_thread_0 := NullThread_jcls():f_NULL_THREAD
            // synchronized
                Self:f_threadObjectUtil:notifyObject_1( Self )
        ENDIF
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_IS_RUNNING ):appendboolean_1( Self:f_running ):toString_0(), Self, Self:f_SET_RUNNING )
    RETURN NIL

    
METHOD isRunning_0() CLASS RunnableCanvas
   LOCAL l_stringBuffer
        IF ( JR_Eq( Self:f_thread_0, Self:f_currentThread ) )
            RETURN Self:f_running
        ELSE
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_THREAD_6 )
            IF ( Self:f_thread_0 != NIL )
                l_stringBuffer:append_1( Self:f_thread_0:toString_0() )
            ENDIF
            l_stringBuffer:append_1( Self:f_NOT_EQUAL )
            IF ( Self:f_currentThread != NIL )
                l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( Self:f_currentThread ) )
            ENDIF
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_IS_RUNNING )
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD getLoopTimeHelperP_0() CLASS RunnableCanvas
        RETURN Self:f_loopTimeHelper

    
METHOD setWait_1(l_wait) CLASS RunnableCanvas
        Self:f_loopTimeHelper:f_delay := l_wait
        Self:f_pauseWait := JR_I64( l_wait * 3 )
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"setWait - delay: " ):appendint_1( Self:f_loopTimeHelper:f_delay ):toString_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR )
    RETURN NIL

    
METHOD getWait_0() CLASS RunnableCanvas
        RETURN Self:f_loopTimeHelper:f_delay

    
METHOD setCurrentThread_0() CLASS RunnableCanvas
        Self:f_currentThread := JThread_jcls():currentThread_0()
    RETURN NIL

    
METHOD setCurrentThreadFake_0() CLASS RunnableCanvas
        Self:f_currentThread := Self:f_thread_0
    RETURN NIL

    
METHOD showNotify_0() CLASS RunnableCanvas
   LOCAL jvcN80316, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::stopWaiting_0()
        RECOVER USING jvcN80316
            IF ValType( jvcN80316 ) != "C"
                jvcN80316 := JR_Caught( jvcN80316 )
                IF JR_InstanceOf( jvcN80316, "Exception" )
                l_e := jvcN80316
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"showNotify", l_e )
                ELSE
                    Break( jvcN80316 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD stopWaiting_0() CLASS RunnableCanvas
        Self:f_notified := .T.
        // synchronized
            Self:f_threadObjectUtil:notifyObject_1( Self )
        ::repaint_0()
    RETURN NIL

    
METHOD waitOnNotify_1_long(l_wait) CLASS RunnableCanvas
        IF ( ! Self:f_notified )
            IF ( l_wait > 0 )
                Self:f_threadObjectUtil:waitObjectFor_2( Self, l_wait )
            ELSE
                Self:f_threadObjectUtil:waitObject_1( Self )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD processSleep_0() CLASS RunnableCanvas
        JThread_jcls():sleep_1( Self:f_pauseWait )
    RETURN NIL

    
METHOD isPausable_0() CLASS RunnableCanvas
        RETURN .F.

    
METHOD processGameSleep_1(l_sleep) CLASS RunnableCanvas
        JThread_jcls():sleep_1( l_sleep )
    RETURN NIL

    
METHOD processLoopSleep_0() CLASS RunnableCanvas
   LOCAL l_stringMaker, l_currentTimeMillis, l_elapsedTime, l_wait
        Self:f_runnableCanvasRefreshHelper:process_0()
        IF ::isPaused_0()
            l_stringMaker := StringMaker():jinit_StringMaker_0()
            IF ( ::isRunning_0() .AND. ( ! ::isSingleThread_0() ) )
                l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                l_currentTimeMillis := Self:f_systemWrapper:currentTimeMillis_0()
                Self:f_logUtil:putF_3( l_stringMaker:append_1( Self:f_START_PAUSE ):appendlong_1( l_currentTimeMillis ):append_1( Self:f_PAUSE_SLEEP ):appendlong_1( Self:f_pauseWait ):toString_0(), Self, Self:f_PROCESS_LOOP_SLEEP )
                DO WHILE ( ( ::isPaused_0() .AND. ::isRunning_0() ) .AND. ( ! ::isSingleThread_0() ) )
                    ::processSleep_0()
                    IF ( ! ::isPausable_0() )
                        l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                        Self:f_logUtil:putF_3( l_stringMaker:append_1( Self:f_END_PAUSE ):appendlong_1( l_currentTimeMillis ):toString_0(), Self, Self:f_PROCESS_LOOP_SLEEP )
                        RETURN NIL
                    ENDIF
                ENDDO
            ENDIF
        ENDIF
        l_elapsedTime := Self:f_loopTimeHelper:getElapsedTNT_0()
        l_wait := Self:f_loopTimeHelper:f_delay
        IF ( l_elapsedTime > l_wait )
            l_elapsedTime := l_wait
        ELSE
            ::processGameSleep_1( JR_I64( l_wait - l_elapsedTime ) )
        ENDIF
    RETURN NIL

    
METHOD isSingleThread_0() CLASS RunnableCanvas
        RETURN .F.

    
METHOD run_0() CLASS RunnableCanvas
        ::setCurrentThread_0()
    RETURN NIL

    
METHOD end2_0() CLASS RunnableCanvas
    RETURN NIL

    
METHOD getType_0() CLASS RunnableCanvas
        RETURN JR_I32( - ( 1 ) )


METHOD waitOnNotify_1_int(a1) CLASS RunnableCanvas
    RETURN __objSendMsg( ::MyCanvas, "waitOnNotify_1", a1 )

METHOD waitOnNotify_1(a1) CLASS RunnableCanvas
    IF JR_IsInt(a1)
        RETURN ::waitOnNotify_1_long(a1)
    ENDIF
    IF JR_IsInt(a1)
        RETURN ::waitOnNotify_1_int(a1)
    ENDIF
    RETURN ::waitOnNotify_1_long(a1)


