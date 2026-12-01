// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison
#include "hbclass.ch"

CREATE CLASS SaveImageComparisonWorker INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_running INIT .F.
   VAR f_imageComparisonInfoVector
   METHOD initFields_SaveImageComparisonWorker()
   METHOD jifaces()
   METHOD jinit_SaveImageComparisonWorker_0()
   METHOD onImageComparisonResultsEvent_1(l_imageComparisonResultsEvent)
   METHOD onEvent_1(l_allBinaryEventObject)
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD run_0()
ENDCLASS

CREATE CLASS SaveImageComparisonWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SaveImageComparisonWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SaveImageComparisonWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SaveImageComparisonWorker_jstatics
   RETURN Self

METHOD initFields_SaveImageComparisonWorker() CLASS SaveImageComparisonWorker
   SaveImageComparisonWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_imageComparisonInfoVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jifaces() CLASS SaveImageComparisonWorker
   RETURN " ImageComparisonResultsListener " + ::JObject:jifaces()

    
METHOD jinit_SaveImageComparisonWorker_0() CLASS SaveImageComparisonWorker
   ::JObject:jinit_JObject_0()
   ::initFields_SaveImageComparisonWorker()
   RETURN Self

    
METHOD onImageComparisonResultsEvent_1(l_imageComparisonResultsEvent) CLASS SaveImageComparisonWorker
        Self:f_imageComparisonInfoVector:add_1( l_imageComparisonResultsEvent )
        ::run_0()
    RETURN NIL

    
METHOD onEvent_1(l_allBinaryEventObject) CLASS SaveImageComparisonWorker
        ::onImageComparisonResultsEvent_1( l_allBinaryEventObject )
    RETURN NIL

    
METHOD isRunning_0() CLASS SaveImageComparisonWorker
        RETURN Self:f_running

    
METHOD setRunning_1(l_running) CLASS SaveImageComparisonWorker
        Self:f_running := l_running
    RETURN NIL

    
METHOD run_0() CLASS SaveImageComparisonWorker
   LOCAL l_timeHelper, l_imageComparisonResultsEvent, l_imageComparisonInfo, jvcN69712, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .T. )
            l_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1000 )
            l_timeHelper:setStartTimeTNT_0()
            l_imageComparisonResultsEvent := Self:f_imageComparisonInfoVector:get_1( 0 )
            l_imageComparisonInfo := l_imageComparisonResultsEvent:getImageComparisonResult_0()
            Self:f_logUtil:putF_3( l_imageComparisonInfo:toString_0(), Self, Self:f_commonStrings:f_RUN )
            ComparisonImageInputOutput():jinit_ComparisonImageInputOutput_0():save_2( l_imageComparisonInfo, l_imageComparisonInfo:getFrameTwo_0() )
            Self:f_imageComparisonInfoVector:remove_1( l_imageComparisonInfo )
            Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_ELAPSED + JR_Str( l_timeHelper:getElapsedTNT_0() ) ), Self, Self:f_commonStrings:f_RUN )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN69712
            IF ValType( jvcN69712 ) != "C"
                jvcN69712 := JR_Caught( jvcN69712 )
                IF JR_InstanceOf( jvcN69712, "Exception" )
                l_e := jvcN69712
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN69712 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



