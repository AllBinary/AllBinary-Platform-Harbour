// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS TestInputAutomationActionWorker INHERIT AbstractInputAutomationWorker
   VAR f_logUtil
   VAR f_sleep INIT 0
   MESSAGE initFields_TestInputAutomationActionWorker METHOD jm1()
   MESSAGE jinit_TestInputAutomationActionWorker_4 METHOD jm2(l_sleep, l_inputAutomationActionInterface, l_imageComparatorConstraintsInterface, l_motionRectangleConstraintsInterface)
   METHOD processBetweenWorkers_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS TestInputAutomationActionWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestInputAutomationActionWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestInputAutomationActionWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestInputAutomationActionWorker_jstatics
   RETURN Self

METHOD jm1() CLASS TestInputAutomationActionWorker
   TestInputAutomationActionWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_sleep, l_inputAutomationActionInterface, l_imageComparatorConstraintsInterface, l_motionRectangleConstraintsInterface) CLASS TestInputAutomationActionWorker
        ::AbstractInputAutomationWorker:jinit_AbstractInputAutomationWorker_1( l_inputAutomationActionInterface )
        ::initFields_TestInputAutomationActionWorker()
        Self:f_logUtil:putF_3( e"BasicTestAttackWorder", Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_sleep := l_sleep
   RETURN Self

    
METHOD processBetweenWorkers_0() CLASS TestInputAutomationActionWorker
        JThread_jcls():sleep_1( 2000 )
    RETURN NIL

    
METHOD process_0() CLASS TestInputAutomationActionWorker
   LOCAL l_hashtable, l_set, l_inputTypeNameArray, l_size, l_index, jvforN71555, l_inputTypeNameString, l_robot
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_PROCESS )
        l_hashtable := InputRobotFactory_jcls():getInstance_0():get_0()
        l_set := l_hashtable:keySet_0()
        l_inputTypeNameArray := l_set:toArray_0()
        l_size := Len( l_inputTypeNameArray )
        l_index := 0
        jvforN71555 := .T.
        DO WHILE IIF( jvforN71555, ( jvforN71555 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_inputTypeNameString := l_inputTypeNameArray[ l_index + 1 ]
            l_robot := l_hashtable:get_1( l_inputTypeNameString )
            IF ( Self:f_sleep > 0 )
                JThread_jcls():sleep_1( Self:f_sleep )
            ENDIF
        ENDDO
    RETURN NIL



