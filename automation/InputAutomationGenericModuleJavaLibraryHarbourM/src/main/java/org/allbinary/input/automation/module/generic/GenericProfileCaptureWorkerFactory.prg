// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic
#include "hbclass.ch"

CREATE CLASS GenericProfileCaptureWorkerFactory INHERIT JObject
   MESSAGE initFields_GenericProfileCapture_63f82c3569 METHOD jm1()
   MESSAGE jinit_GenericProfileCaptureWorkerFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS GenericProfileCaptureWorkerFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1(l_genericProfile)
ENDCLASS

FUNCTION GenericProfileCaptureWorkerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileCaptureWorkerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileCaptureWorkerFactory_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileCaptureWorkerFactory
   GenericProfileCaptureWorkerFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS GenericProfileCaptureWorkerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileCapture_63f82c3569()
   RETURN Self

    
METHOD getInstance_1(l_genericProfile) CLASS GenericProfileCaptureWorkerFactory_jstatics
   LOCAL l_vector, l_size, l_index, jvforN68053, l_genericProfileDataWorkerType
        l_vector := l_genericProfile:getGenericProfileDataWorkerTypeVector_0()
        l_size := l_vector:size_0()
        l_index := 0
        jvforN68053 := .T.
        DO WHILE IIF( jvforN68053, ( jvforN68053 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_genericProfileDataWorkerType := l_vector:get_1( l_index )
            IF ( JR_Eq( l_genericProfileDataWorkerType, GenericProfileDataWorkerType_jcls():f_SCREEN_CAPTURE ) )
                RETURN ScreenCaptureImagesWorker():jinit_ScreenCaptureImagesWorker_0()
            ELSEIF ( JR_Eq( l_genericProfileDataWorkerType, GenericProfileDataWorkerType_jcls():f_SAVED_CAPTURE ) )
                RETURN SavedCaptureImagesWorker():jinit_SavedCaptureImagesWorker_1( l_genericProfileDataWorkerType )
            ENDIF
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( e"No CaptureWorkerInterface specified in GenericProfile" ) ) )



