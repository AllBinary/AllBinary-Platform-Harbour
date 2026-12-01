// Generated Code Do Not Modify
// package org.allbinary.media.image.search
#include "hbclass.ch"

CREATE CLASS ImageComparisonSearchWorker INHERIT BasicEventHandler
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_imageComparisonInfoVector
   VAR f_index INIT 0
   VAR f_running INIT .F.
   VAR f_imageSearchConstraintsInterface
   MESSAGE initFields_ImageComparisonSearchWorker METHOD jm1()
   METHOD jifaces()
   METHOD jinit_ImageComparisonSearchWorker_1(l_imageSearchConstraintsInterface)
   METHOD onImageComparisonResultsEvent_1(l_imageComparisonResultsEvent)
   METHOD onEvent_1(l_allBinaryEventObject)
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD run_0()
ENDCLASS

CREATE CLASS ImageComparisonSearchWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparisonSearchWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparisonSearchWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparisonSearchWorker_jstatics
   RETURN Self

METHOD jm1() CLASS ImageComparisonSearchWorker
   ImageComparisonSearchWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ImageComparisonSearchWorker
   RETURN " ImageComparisonResultsListener " + ::BasicEventHandler:jifaces()

    
METHOD jinit_ImageComparisonSearchWorker_1(l_imageSearchConstraintsInterface) CLASS ImageComparisonSearchWorker
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_ImageComparisonSearchWorker()
        Self:f_imageComparisonInfoVector := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_imageSearchConstraintsInterface := l_imageSearchConstraintsInterface
   RETURN Self

    
METHOD onImageComparisonResultsEvent_1(l_imageComparisonResultsEvent) CLASS ImageComparisonSearchWorker
        Self:f_imageComparisonInfoVector:add_1( l_imageComparisonResultsEvent:getImageComparisonResult_0() )
        ::run_0()
    RETURN NIL

    
METHOD onEvent_1(l_allBinaryEventObject) CLASS ImageComparisonSearchWorker
        ::onImageComparisonResultsEvent_1( l_allBinaryEventObject )
    RETURN NIL

    
METHOD isRunning_0() CLASS ImageComparisonSearchWorker
        RETURN Self:f_running

    
METHOD setRunning_1(l_running) CLASS ImageComparisonSearchWorker
        Self:f_running := l_running
    RETURN NIL

    
METHOD run_0() CLASS ImageComparisonSearchWorker
   LOCAL l_timeHelper, l_imageComparisonInfo, l_latestBufferedImage, jvcN70164, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .T. )
            l_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1000 )
            l_timeHelper:setStartTimeTNT_0()
            l_imageComparisonInfo := Self:f_imageComparisonInfoVector:get_1( 0 )
            Self:f_logUtil:putF_3( l_imageComparisonInfo:toString_0(), Self, Self:f_commonStrings:f_RUN )
            l_latestBufferedImage := l_imageComparisonInfo:getBufferedImages_0()[ 2 ]
            Self:f_imageComparisonInfoVector:remove_1( l_imageComparisonInfo )
            Self:f_index++
            Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_ELAPSED + JR_Str( l_timeHelper:getElapsedTNT_0() ) ), Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .F. )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN70164
            IF ValType( jvcN70164 ) != "C"
                jvcN70164 := JR_Caught( jvcN70164 )
                IF JR_InstanceOf( jvcN70164, "Exception" )
                l_e := jvcN70164
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN70164 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



