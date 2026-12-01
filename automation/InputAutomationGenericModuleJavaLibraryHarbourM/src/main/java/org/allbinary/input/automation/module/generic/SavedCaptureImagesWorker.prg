// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic
#include "hbclass.ch"

CREATE CLASS SavedCaptureImagesWorker INHERIT BasicEventHandler
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_running INIT .F.
   VAR f_screenScavangerRobot
   VAR f_savedCaptureGenericProfileDataWorkerType
   METHOD initFields_SavedCaptureImagesWorker()
   METHOD jifaces()
   METHOD jinit_SavedCaptureImagesWorker_1(l_savedCaptureGenericProfileDataWorkerType)
   METHOD setThread_1(l_thread)
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD run_0()
ENDCLASS

CREATE CLASS SavedCaptureImagesWorker_jstatics
   VAR f_index INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION SavedCaptureImagesWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SavedCaptureImagesWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SavedCaptureImagesWorker_jstatics
   RETURN Self

METHOD initFields_SavedCaptureImagesWorker() CLASS SavedCaptureImagesWorker
   SavedCaptureImagesWorker_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS SavedCaptureImagesWorker
   RETURN " CaptureWorkerInterface " + ::BasicEventHandler:jifaces()

    
METHOD jinit_SavedCaptureImagesWorker_1(l_savedCaptureGenericProfileDataWorkerType) CLASS SavedCaptureImagesWorker
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_SavedCaptureImagesWorker()
        Self:f_savedCaptureGenericProfileDataWorkerType := l_savedCaptureGenericProfileDataWorkerType
        Self:f_screenScavangerRobot := ScreenScavangerRobot():jinit_ScreenScavangerRobot_0()
        SavedCaptureImagesWorker_jcls():f_index := ProcessingFrameIndexFactory_jcls():next_0()
   RETURN Self

    
METHOD setThread_1(l_thread) CLASS SavedCaptureImagesWorker
    RETURN NIL

    
METHOD isRunning_0() CLASS SavedCaptureImagesWorker
        RETURN Self:f_running

    
METHOD setRunning_1(l_running) CLASS SavedCaptureImagesWorker
        Self:f_running := l_running
    RETURN NIL

    
METHOD run_0() CLASS SavedCaptureImagesWorker
   LOCAL l_timeHelper, l_frame, l_filePathStringBuffer, l_filePath, l_file, l_bufferedImage, l_capturedImageEvent, jvcN71973, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_RUN )
            ::setRunning_1( .T. )
            l_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 1000 )
            DO WHILE ::isRunning_0()
                l_timeHelper:setStartTimeTNT_0()
                l_frame := SavedCaptureImagesWorker_jcls():f_index
                l_filePathStringBuffer := StringMaker():jinit_StringMaker_0()
                l_filePathStringBuffer:append_1( Self:f_savedCaptureGenericProfileDataWorkerType:getPath_0() )
                l_filePathStringBuffer:append_1( LongUtil_jcls():fillIn_1( l_frame:toString_0() ) )
                l_filePathStringBuffer:append_1( MediaDataFactory_jcls():getInstance_0():f_JPG:getExtension_0() )
                l_filePath := l_filePathStringBuffer:toString_0()
                Self:f_logUtil:putF_3( ( e"Loading Image File Path: " + l_filePath ), Self, Self:f_commonStrings:f_RUN )
                l_file := JFile():jinit_JFile_1( l_filePath )
                IF l_file:isFile_0()
                    l_bufferedImage := ImageIO_jcls():read_1( l_file )
                    SavedCaptureImagesWorker_jcls():f_index++
                    CapturedBufferedImagesCacheSingleton_jcls():getInstance_0():add_1( BufferedImageFrameCacheable():jinit_BufferedImageFrameCacheable_2( l_bufferedImage, l_frame ) )
                    l_capturedImageEvent := CapturedImageWorkerResultsEvent():jinit_CapturedImageWorkerResultsEvent_3( Self, l_frame, l_bufferedImage )
                    ::fireEvent_1( l_capturedImageEvent )
                ELSE
                    Self:f_logUtil:putF_3( ( e"Could Not Load File: " + l_filePath ), Self, Self:f_commonStrings:f_RUN )
                ENDIF
                Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_ELAPSED + JR_Str( l_timeHelper:getElapsedTNT_0() ) ), Self, Self:f_commonStrings:f_RUN )
                ::setRunning_1( .F. )
            ENDDO
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, Self:f_commonStrings:f_RUN )
        RECOVER USING jvcN71973
            IF ValType( jvcN71973 ) != "C"
                jvcN71973 := JR_Caught( jvcN71973 )
                IF JR_InstanceOf( jvcN71973, "Exception" )
                l_e := jvcN71973
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_RUN, l_e )
                ELSE
                    Break( jvcN71973 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



