// Generated Code Do Not Modify
// package org.allbinary.configuration
#include "hbclass.ch"

CREATE CLASS ApplicationConfiguration INHERIT JObject
   VAR f_logUtil
   VAR f_fullscreen INIT .F.
   VAR f_showTitleBar INIT .F.
   VAR f_progressBarView INIT .F.
   VAR f_FILE
   METHOD initFields_ApplicationConfiguration()
   METHOD jinit_ApplicationConfiguration_0()
   METHOD read_0()
   METHOD write_0()
   METHOD update_1(l_gameFeature)
   METHOD setFullscreen_1(l_fullscreen)
   METHOD isFullscreen_0()
   METHOD setShowTitleBar_1(l_showTitleBar)
   METHOD isShowTitleBar_0()
   METHOD setProgressBarView_1(l_progressBarView)
   METHOD isProgressBarView_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS ApplicationConfiguration_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ApplicationConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ApplicationConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ApplicationConfiguration_jstatics
    ::f_instance := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_ApplicationConfiguration() CLASS ApplicationConfiguration
   ApplicationConfiguration_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_fullscreen := .T.
    ::f_showTitleBar := .F.
    ::f_progressBarView := .F.
    ::f_FILE := e"ReloadConfiguration.dat"
   RETURN Self

    
METHOD getInstance_0() CLASS ApplicationConfiguration_jstatics
        IF ( JR_Eq( ApplicationConfiguration_jcls():f_instance, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            ApplicationConfiguration_jcls():f_instance := ApplicationConfiguration():jinit_ApplicationConfiguration_0()
        ENDIF
        RETURN ApplicationConfiguration_jcls():f_instance

    
METHOD jinit_ApplicationConfiguration_0() CLASS ApplicationConfiguration
   LOCAL jvcN71960, l_e, l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_ApplicationConfiguration()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF FileFactory_jcls():getInstance_0():isFile_1( Self:f_FILE )
                ::read_0()
            ELSE
                ::write_0()
            ENDIF
        RECOVER USING jvcN71960
            IF ValType( jvcN71960 ) != "C"
                jvcN71960 := JR_Caught( jvcN71960 )
                IF JR_InstanceOf( jvcN71960, "Exception" )
                l_e := jvcN71960
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN71960 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD read_0() CLASS ApplicationConfiguration
   LOCAL l_fileInputStreamFactory, l_fileInputStream, l_dataInputStream, l_fullScreen, l_progressBarView, l_showTitleBar
        l_fileInputStreamFactory := FileStreamFactory_jcls():getInstance_0()
        l_fileInputStream := l_fileInputStreamFactory:getFileInputStreamInstance_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Self:f_FILE )
        l_dataInputStream := AbDataInputStream():jinit_AbDataInputStream_1( l_fileInputStream )
        l_fullScreen := l_dataInputStream:readInt_0()
        IF ( l_fullScreen == 0 )
            ::setFullscreen_1( .F. )
        ELSEIF ( l_fullScreen == 1 )
            ::setFullscreen_1( .T. )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Invalid FullScreen ActivityConfiguration" ) ) )
        ENDIF
        l_progressBarView := l_dataInputStream:readInt_0()
        IF ( l_progressBarView == 0 )
            ::setProgressBarView_1( .F. )
        ELSEIF ( l_progressBarView == 1 )
            ::setProgressBarView_1( .T. )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Invalid ProgressBarView ActivityConfiguration" ) ) )
        ENDIF
        l_showTitleBar := l_dataInputStream:readInt_0()
        IF ( l_showTitleBar == 0 )
            ::setShowTitleBar_1( .F. )
        ELSEIF ( l_showTitleBar == 1 )
            ::setShowTitleBar_1( .T. )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Invalid ShowTitleBar ActivityConfiguration" ) ) )
        ENDIF
        Self:f_logUtil:putF_3( ( e"Read Configuration: " + ::toString_0() ), Self, e"read" )
    RETURN NIL

    
METHOD write_0() CLASS ApplicationConfiguration
   LOCAL l_closeable, l_fileInputStreamFactory, l_fileOutputStream, l_dataOutputStream, jvcN73083, l_e
        l_closeable := NullCloseable_jcls():f_NULL_CLOSEABLE
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( ( e"Write Configuration: " + ::toString_0() ), Self, e"write" )
            l_fileInputStreamFactory := FileStreamFactory_jcls():getInstance_0()
            l_fileOutputStream := l_fileInputStreamFactory:getFileOutputStreamInstance_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Self:f_FILE )
            l_dataOutputStream := AbDataOutputStream():jinit_AbDataOutputStream_1( l_fileOutputStream )
            l_closeable := l_dataOutputStream
            IF ::isFullscreen_0()
                l_dataOutputStream:writeInt_1( 1 )
            ELSE
                l_dataOutputStream:writeInt_1( 0 )
            ENDIF
            IF ::isProgressBarView_0()
                l_dataOutputStream:writeInt_1( 1 )
            ELSE
                l_dataOutputStream:writeInt_1( 0 )
            ENDIF
            IF ::isShowTitleBar_0()
                l_dataOutputStream:writeInt_1( 1 )
            ELSE
                l_dataOutputStream:writeInt_1( 0 )
            ENDIF
            l_dataOutputStream:flush_0()
        RECOVER USING jvcN73083
            IF ValType( jvcN73083 ) != "C"
                jvcN73083 := JR_Caught( jvcN73083 )
                IF JR_InstanceOf( jvcN73083, "Exception" )
                l_e := jvcN73083
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN73083 )
                ENDIF
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_closeable )
        END SEQUENCE
    RETURN NIL

    
METHOD update_1(l_gameFeature) CLASS ApplicationConfiguration
   LOCAL l_features
        IF ( JR_Eq( l_gameFeature, MainFeatureFactory_jcls():getInstance_0():f_FULL_SCREEN ) )
            l_features := Features_jcls():getInstance_0()
            IF l_features:isFeature_1( l_gameFeature )
                IF ( ! ::isFullscreen_0() )
                    ::setFullscreen_1( .T. )
                    ::write_0()
                ENDIF
            ELSE
                IF ::isFullscreen_0()
                    ::setFullscreen_1( .F. )
                    ::write_0()
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD setFullscreen_1(l_fullscreen) CLASS ApplicationConfiguration
        Self:f_fullscreen := l_fullscreen
    RETURN NIL

    
METHOD isFullscreen_0() CLASS ApplicationConfiguration
        RETURN Self:f_fullscreen

    
METHOD setShowTitleBar_1(l_showTitleBar) CLASS ApplicationConfiguration
        Self:f_showTitleBar := l_showTitleBar
    RETURN NIL

    
METHOD isShowTitleBar_0() CLASS ApplicationConfiguration
        RETURN Self:f_showTitleBar

    
METHOD setProgressBarView_1(l_progressBarView) CLASS ApplicationConfiguration
        Self:f_progressBarView := l_progressBarView
    RETURN NIL

    
METHOD isProgressBarView_0() CLASS ApplicationConfiguration
        RETURN Self:f_progressBarView

    
METHOD toString_0() CLASS ApplicationConfiguration
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"isFullscreen: " )
        l_stringBuffer:appendboolean_1( ::isFullscreen_0() )
        l_stringBuffer:append_1( e" isProgressBarView: " )
        l_stringBuffer:appendboolean_1( ::isProgressBarView_0() )
        l_stringBuffer:append_1( e" isShowTitleBar: " )
        l_stringBuffer:appendboolean_1( ::isShowTitleBar_0() )
        RETURN l_stringBuffer:toString_0()



