// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS KeyboardInputAutomationProcessor INHERIT JObject
   MESSAGE initFields_KeyboardInputAutomationProcessor METHOD jm1()
   MESSAGE jinit_KeyboardInputAutomationProcessor_0 METHOD jm2()
ENDCLASS

CREATE CLASS KeyboardInputAutomationProcessor_jstatics
   METHOD jclinit()
   METHOD process_1(l_keyActionScriptInputInterface)
ENDCLASS

FUNCTION KeyboardInputAutomationProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardInputAutomationProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardInputAutomationProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS KeyboardInputAutomationProcessor
   KeyboardInputAutomationProcessor_jcls()
   RETURN Self

    
METHOD jm2() CLASS KeyboardInputAutomationProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_KeyboardInputAutomationProcessor()
   RETURN Self

    
METHOD process_1(l_keyActionScriptInputInterface) CLASS KeyboardInputAutomationProcessor_jstatics
   LOCAL l_logUtil, l_commonStrings, l_inputRobotInterface, l_integer, l_index, jvforN70554, jvforN70753, jvforN70095, l_timeHelper, l_toLong
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_START + l_keyActionScriptInputInterface:toString_0() ), e"KeyInputAutomationProcessor", l_commonStrings:f_PROCESS )
        l_inputRobotInterface := l_keyActionScriptInputInterface:getInputRobotInterface_0()
        l_integer := l_keyActionScriptInputInterface:getKeyArray_0()
        IF ( l_keyActionScriptInputInterface:getDelayBetweenKeys_0() == 0 )
            l_index := 0
            jvforN70554 := .T.
            DO WHILE IIF( jvforN70554, ( jvforN70554 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_keyActionScriptInputInterface:getKeyArray_0() ) ) )
                IF l_keyActionScriptInputInterface:isPress_0()
                    l_inputRobotInterface:keyPress_1( l_integer[ l_index + 1 ] )
                ENDIF
            ENDDO
            JThread_jcls():sleep_1( l_keyActionScriptInputInterface:getTime_0() )
            l_index := JR_I32( Len( l_keyActionScriptInputInterface:getKeyArray_0() ) - 1 )
            jvforN70753 := .T.
            DO WHILE IIF( jvforN70753, ( jvforN70753 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                IF l_keyActionScriptInputInterface:isRelease_0()
                    l_inputRobotInterface:keyRelease_1( l_integer[ l_index + 1 ] )
                ENDIF
            ENDDO
        ELSE
            l_index := 0
            jvforN70095 := .T.
            DO WHILE IIF( jvforN70095, ( jvforN70095 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_keyActionScriptInputInterface:getKeyArray_0() ) ) )
                IF l_keyActionScriptInputInterface:isPress_0()
                    l_inputRobotInterface:keyPress_1( l_integer[ l_index + 1 ] )
                ENDIF
                JThread_jcls():sleep_1( l_keyActionScriptInputInterface:getTime_0() )
                IF l_keyActionScriptInputInterface:isRelease_0()
                    l_inputRobotInterface:keyRelease_1( l_integer[ l_index + 1 ] )
                ENDIF
                l_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( l_keyActionScriptInputInterface:getDelayBetweenKeys_0() )
                l_toLong := 0
                DO WHILE ( ( ! l_timeHelper:isTimeTNT_0() ) .OR. ( l_toLong > 6000 ) )
                    l_toLong++
                    JThread_jcls():sleep_1( 50 )
                ENDDO
            ENDDO
        ENDIF
    RETURN NIL



