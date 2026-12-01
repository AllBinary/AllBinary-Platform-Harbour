// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS MouseInputAutomationProcessor INHERIT JObject
   MESSAGE initFields_MouseInputAutomationProcessor METHOD jm1()
   MESSAGE jinit_MouseInputAutomationProcessor_0 METHOD jm2()
ENDCLASS

CREATE CLASS MouseInputAutomationProcessor_jstatics
   METHOD jclinit()
   METHOD process_1(l_mouseActionScriptInputInterface)
ENDCLASS

FUNCTION MouseInputAutomationProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MouseInputAutomationProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MouseInputAutomationProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS MouseInputAutomationProcessor
   MouseInputAutomationProcessor_jcls()
   RETURN Self

    
METHOD jm2() CLASS MouseInputAutomationProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_MouseInputAutomationProcessor()
   RETURN Self

    
METHOD process_1(l_mouseActionScriptInputInterface) CLASS MouseInputAutomationProcessor_jstatics
   LOCAL l_logUtil, l_commonStrings, l_inputRobotInterface
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Start - Processing Mouse Input at: " ):append_1( l_mouseActionScriptInputInterface:getPoint_0():toString_0() ):append_1( e" clicks: " ):appendint_1( l_mouseActionScriptInputInterface:getButtonClicks_0() ):toString_0(), e"MouseInputAutomationProcessor", l_commonStrings:f_PROCESS )
        l_inputRobotInterface := l_mouseActionScriptInputInterface:getInputRobotInterface_0()
        IF ( ( l_mouseActionScriptInputInterface:getPoint_0():f_x != JR_I32( - ( 1 ) ) ) .AND. ( l_mouseActionScriptInputInterface:getPoint_0():f_y != JR_I32( - ( 1 ) ) ) )
            l_inputRobotInterface:mouseMove_1( l_mouseActionScriptInputInterface:getPoint_0() )
        ENDIF
        JThread_jcls():sleep_1( l_mouseActionScriptInputInterface:getTime_0() )
        IF ( l_mouseActionScriptInputInterface:getButtonClicks_0() != 0 )
            l_inputRobotInterface:mousePress_1( l_mouseActionScriptInputInterface:getButtonClicks_0() )
            JThread_jcls():sleep_1( l_mouseActionScriptInputInterface:getTime_0() )
            l_inputRobotInterface:mouseRelease_1( l_mouseActionScriptInputInterface:getButtonClicks_0() )
        ENDIF
        JThread_jcls():sleep_1( l_mouseActionScriptInputInterface:getTime_0() )
    RETURN NIL



