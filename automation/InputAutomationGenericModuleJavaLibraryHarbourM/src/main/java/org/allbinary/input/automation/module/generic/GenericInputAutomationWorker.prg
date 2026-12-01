// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic
#include "hbclass.ch"

CREATE CLASS GenericInputAutomationWorker INHERIT AbstractInputAutomationWorker
   VAR f_logUtil
   VAR f_PROCESS_DATA_WORKER_RESULTS
   VAR f_lastFrame
   VAR f_frame
   VAR f_genericProfile
   MESSAGE initFields_GenericInputAutomationWorker METHOD jm1()
   MESSAGE jinit_GenericInputAutomationWorker_4 METHOD jm2(l_inputAutomationActionInterface, l_genericProfile, l_motionRectangleConstraintsInterface, l_imageComparatorConstraintsInterface)
   METHOD processDataWorkerResults_0()
   METHOD process_0()
   METHOD getGenericProfile_0()
   METHOD setGenericProfile_1(l_genericProfile)
   METHOD getFrame_0()
   METHOD setFrame_1(l_frame)
ENDCLASS

CREATE CLASS GenericInputAutomationWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericInputAutomationWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericInputAutomationWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericInputAutomationWorker_jstatics
   RETURN Self

METHOD jm1() CLASS GenericInputAutomationWorker
   GenericInputAutomationWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_PROCESS_DATA_WORKER_RESULTS := e"processDataWorkerResults"
    ::f_lastFrame := JR_I32( - ( 1 ) )
   RETURN Self

    
METHOD jm2(l_inputAutomationActionInterface, l_genericProfile, l_motionRectangleConstraintsInterface, l_imageComparatorConstraintsInterface) CLASS GenericInputAutomationWorker
   LOCAL l_vector, l_size, l_index, jvforN70832, l_genericProfileDataWorkerType
        ::AbstractInputAutomationWorker:jinit_AbstractInputAutomationWorker_1( l_inputAutomationActionInterface )
        ::initFields_GenericInputAutomationWorker()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ::setCaptureWorker_1( GenericProfileCaptureWorkerFactory_jcls():getInstance_1( l_genericProfile ) )
        ::setInputAutomationActionInterface_1( l_inputAutomationActionInterface )
        ::setImageComparisonWorker_1( ImageComparisonWorker():jinit_ImageComparisonWorker_1( l_imageComparatorConstraintsInterface ) )
        ::setMotionRectanglesWorker_1( MotionRectanglesWorker():jinit_MotionRectanglesWorker_1( l_motionRectangleConstraintsInterface ) )
        ::setGenericProfile_1( l_genericProfile )
        l_vector := ::getGenericProfile_0():getGenericProfileDataWorkerTypeVector_0()
        l_size := l_vector:size_0()
        l_index := 0
        jvforN70832 := .T.
        DO WHILE IIF( jvforN70832, ( jvforN70832 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_genericProfileDataWorkerType := l_vector:get_1( l_index )
            Self:f_logUtil:putF_3( ( e"Adding Listener: " + JR_Str( l_genericProfileDataWorkerType ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
            IF ( JR_Eq( l_genericProfileDataWorkerType, GenericProfileDataWorkerType_jcls():f_COMPARISON ) )
                ::getCaptureWorker_0():addListenerInterface_1( ::getImageComparisonWorker_0() )
            ELSEIF ( JR_Eq( l_genericProfileDataWorkerType, GenericProfileDataWorkerType_jcls():f_MOTION ) )
                ::getImageComparisonWorker_0():addListenerInterface_1( ::getMotionRectanglesWorker_0() )
            ENDIF
        ENDDO
   RETURN Self

    
METHOD processDataWorkerResults_0() CLASS GenericInputAutomationWorker
   LOCAL l_cacheInterface, l_keyArray, l_hashMap, l_set, l_actionNameArray, l_size, l_index, jvforN72100, l_actionNameString, l_genericProfileAction, l_genericProfileActionScript, l_vector
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_PROCESS_DATA_WORKER_RESULTS )
        ::waitForDataWorkers_0()
        l_cacheInterface := CapturedBufferedImagesCacheSingleton_jcls():getInstance_0()
        l_keyArray := l_cacheInterface:keySet_0():toArray_0()
        IF ( Len( l_keyArray ) > 0 )
            Self:f_logUtil:putF_3( e"Image Available", Self, Self:f_PROCESS_DATA_WORKER_RESULTS )
            ::setFrame_1( l_keyArray[ JR_I32( Len( l_keyArray ) - 1 ) + 1 ] )
            IF ( ::getFrame_0() > Self:f_lastFrame )
                Self:f_logUtil:putF_3( ( e"Processing new frame: " + JR_Str( ::getFrame_0() ) ), Self, Self:f_PROCESS_DATA_WORKER_RESULTS )
                l_hashMap := ::getGenericProfile_0():getGenericProfileActions_0():getHashMap_0()
                l_set := l_hashMap:keySet_0()
                Self:f_logUtil:putF_3( ( ( e"Processing " + JR_Str( l_set:size_0() ) ) + e"Actions" ), Self, Self:f_PROCESS_DATA_WORKER_RESULTS )
                l_actionNameArray := l_set:toArray_0()
                l_size := Len( l_actionNameArray )
                l_index := 0
                jvforN72100 := .T.
                DO WHILE IIF( jvforN72100, ( jvforN72100 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_actionNameString := l_actionNameArray[ l_index + 1 ]
                    Self:f_logUtil:putF_3( ( e"Processing Action: " + l_actionNameString ), Self, Self:f_PROCESS_DATA_WORKER_RESULTS )
                    l_genericProfileAction := l_hashMap:get_1( l_actionNameString )
                    l_genericProfileActionScript := l_genericProfileAction:getGenericProfileActionScript_0()
                    l_vector := l_genericProfileActionScript:getProfileActionConditionInterfaceVector_0()
                    CaptureWorkerUtil_jcls():processProfileActionConditions_2( l_vector, ::getFrame_0() )
                ENDDO
                Self:f_lastFrame := ::getFrame_0()
            ENDIF
        ELSE
            Self:f_logUtil:putF_3( e"Image Not Available", Self, Self:f_PROCESS_DATA_WORKER_RESULTS )
        ENDIF
    RETURN NIL

    
METHOD process_0() CLASS GenericInputAutomationWorker
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_PROCESS )
        ::startDataWorkers_0()
        ::processDataWorkerResults_0()
    RETURN NIL

    
METHOD getGenericProfile_0() CLASS GenericInputAutomationWorker
        RETURN Self:f_genericProfile

    
METHOD setGenericProfile_1(l_genericProfile) CLASS GenericInputAutomationWorker
        Self:f_genericProfile := l_genericProfile
    RETURN NIL

    
METHOD getFrame_0() CLASS GenericInputAutomationWorker
        RETURN Self:f_frame

    
METHOD setFrame_1(l_frame) CLASS GenericInputAutomationWorker
        Self:f_frame := l_frame
    RETURN NIL



