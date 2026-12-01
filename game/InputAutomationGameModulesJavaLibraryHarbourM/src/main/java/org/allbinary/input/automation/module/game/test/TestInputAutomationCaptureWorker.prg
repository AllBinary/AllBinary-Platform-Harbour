// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game.test
#include "hbclass.ch"

CREATE CLASS TestInputAutomationCaptureWorker INHERIT AbstractInputAutomationWorker
   VAR f_logUtil
   VAR f_genericProfileActions
   VAR f_MESSAGE
   VAR f_PROCESS_DATA_WORKER_RESULTS
   VAR f_IMAGE_AVAILABLE_SO_PROCESSING
   VAR f_IMAGE_NOT_AVAILABLE
   MESSAGE initFields_TestInputAutomationCaptureWorker METHOD jm1()
   MESSAGE jinit_TestInputAutomationCaptureWorker_4 METHOD jm2(l_inputAutomationActionInterface, l_genericProfileActions, l_imageComparatorConstraintsInterface, l_motionRectangleConstraintsInterface)
   METHOD processDataWorkerResults_0()
   METHOD process_0()
   METHOD getGenericProfileActions_0()
   METHOD setGenericProfileActions_1(l_genericProfileActions)
ENDCLASS

CREATE CLASS TestInputAutomationCaptureWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestInputAutomationCaptureWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestInputAutomationCaptureWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestInputAutomationCaptureWorker_jstatics
   RETURN Self

METHOD jm1() CLASS TestInputAutomationCaptureWorker
   TestInputAutomationCaptureWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_MESSAGE := e"GenericInputAutomationCaptureWorker"
    ::f_PROCESS_DATA_WORKER_RESULTS := e"processDataWorkerResults"
    ::f_IMAGE_AVAILABLE_SO_PROCESSING := e"Image Available so processing"
    ::f_IMAGE_NOT_AVAILABLE := e"Image Not Available"
   RETURN Self

    
METHOD jm2(l_inputAutomationActionInterface, l_genericProfileActions, l_imageComparatorConstraintsInterface, l_motionRectangleConstraintsInterface) CLASS TestInputAutomationCaptureWorker
        ::AbstractInputAutomationWorker:jinit_AbstractInputAutomationWorker_1( l_inputAutomationActionInterface )
        ::initFields_TestInputAutomationCaptureWorker()
        Self:f_logUtil:putF_3( Self:f_MESSAGE, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::setGenericProfileActions_1( l_genericProfileActions )
   RETURN Self

    
METHOD processDataWorkerResults_0() CLASS TestInputAutomationCaptureWorker
   LOCAL l_cacheInterface, l_anyType, l_hashMap, l_set, l_actionNameArray, l_size, l_index, jvforN71992, l_actionNameString, l_genericProfileAction, l_genericProfileActionScript, l_vector
        l_cacheInterface := CapturedBufferedImagesCacheSingleton_jcls():getInstance_0()
        IF ( l_cacheInterface:keySet_0():size_0() > 0 )
            Self:f_logUtil:putF_3( Self:f_IMAGE_AVAILABLE_SO_PROCESSING, Self, Self:f_PROCESS_DATA_WORKER_RESULTS )
            l_anyType := l_cacheInterface:keySet_0():toArray_0()[ 1 ]
            l_hashMap := ::getGenericProfileActions_0():getHashMap_0()
            l_set := l_hashMap:keySet_0()
            l_actionNameArray := l_set:toArray_0()
            l_size := Len( l_actionNameArray )
            l_index := 0
            jvforN71992 := .T.
            DO WHILE IIF( jvforN71992, ( jvforN71992 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_actionNameString := l_actionNameArray[ l_index + 1 ]
                l_genericProfileAction := l_hashMap:get_1( l_actionNameString )
                l_genericProfileActionScript := l_genericProfileAction:getGenericProfileActionScript_0()
                l_vector := l_genericProfileActionScript:getProfileActionConditionInterfaceVector_0()
            ENDDO
            l_cacheInterface:get_1( l_anyType )
        ELSE
            Self:f_logUtil:putF_3( Self:f_IMAGE_NOT_AVAILABLE, Self, Self:f_PROCESS_DATA_WORKER_RESULTS )
        ENDIF
    RETURN NIL

    
METHOD process_0() CLASS TestInputAutomationCaptureWorker
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_PROCESS )
        ::startDataWorkers_0()
        ::processDataWorkerResults_0()
    RETURN NIL

    
METHOD getGenericProfileActions_0() CLASS TestInputAutomationCaptureWorker
        RETURN Self:f_genericProfileActions

    
METHOD setGenericProfileActions_1(l_genericProfileActions) CLASS TestInputAutomationCaptureWorker
        Self:f_genericProfileActions := l_genericProfileActions
    RETURN NIL



