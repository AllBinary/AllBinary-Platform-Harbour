// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS AllBinaryMediaManager INHERIT JObject
   METHOD initFields_AllBinaryMediaManager()
   METHOD jinit_AllBinaryMediaManager_0()
ENDCLASS

CREATE CLASS AllBinaryMediaManager_jstatics
   VAR f_THIS INIT e"AllBinaryMediaManagerPC"
   VAR f_CREATE_PLAYER INIT e"createPlayer"
   METHOD jclinit()
   METHOD isMuted_0()
   METHOD setMuted_1(l_aMuted)
   METHOD update_0()
   METHOD init_1(l_soundsFactoryInterface)
   METHOD shutdown_1(l_soundsFactoryInterface)
   METHOD createPlayer_1(l_resource)
   METHOD createPlayerFromInputStream_2(l_stream, l_type)
   METHOD playTone_3(l_frequency, l_time, l_volume)
   METHOD isInitialized_0()
ENDCLASS

FUNCTION AllBinaryMediaManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryMediaManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryMediaManager_jstatics
   RETURN Self

METHOD initFields_AllBinaryMediaManager() CLASS AllBinaryMediaManager
   AllBinaryMediaManager_jcls()
   RETURN Self

    
METHOD jinit_AllBinaryMediaManager_0() CLASS AllBinaryMediaManager
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryMediaManager()
   RETURN Self

    
METHOD isMuted_0() CLASS AllBinaryMediaManager_jstatics
        RETURN .F.

    
METHOD setMuted_1(l_aMuted) CLASS AllBinaryMediaManager_jstatics
    RETURN NIL

    
METHOD update_0() CLASS AllBinaryMediaManager_jstatics
        RETURN .T.

    
METHOD init_1(l_soundsFactoryInterface) CLASS AllBinaryMediaManager_jstatics
   LOCAL l_logUtil, l_commonString
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonString := CommonStrings_jcls():getInstance_0()
        l_logUtil:putF_3( l_commonString:f_START, AllBinaryMediaManager_jcls():f_THIS, l_commonString:f_INIT )
        ProgressCanvasFactory_jcls():getInstance_0():addNormalPortion_2( 50, e"Media Manager" )
        Sounds():jinit_Sounds_1( l_soundsFactoryInterface ):init_0()
    RETURN NIL

    
METHOD shutdown_1(l_soundsFactoryInterface) CLASS AllBinaryMediaManager_jstatics
        Sounds():jinit_Sounds_1( l_soundsFactoryInterface ):stopAll_0()
        Sounds():jinit_Sounds_1( l_soundsFactoryInterface ):closeAll_0()
        TsUtil_jcls():getInstance_0():gc_0()
    RETURN NIL

    
METHOD createPlayer_1(l_resource) CLASS AllBinaryMediaManager_jstatics
   LOCAL l_inputStream, l_bufferedInputStream, jvrv, jvx := "", jvcN76902, l_e, l_logUtil, l_commonString
        IF l_resource:startsWith_1( Manager_jcls():f_TONE_DEVICE_LOCATOR )
            RETURN AllBinaryMediaManager_jcls():createPlayerFromInputStream_2( ByteArrayInputStream():jinit_ByteArrayInputStream_1( NullUtil_jcls():getInstance_0():f_NULL_BYTE_ARRAY ), AudioContentTypeDataFactory_jcls():getInstance_0():f_MIME_AUDIO_TONE:getName_0() )
        ELSEIF Features_jcls():getInstance_0():isFeature_1( GameFeatureFactory_jcls():getInstance_0():f_SOUND )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_inputStream := ResourceUtil_jcls():getInstance_0():getResourceAsStream_1( l_resource )
                l_bufferedInputStream := BufferedInputStream():jinit_BufferedInputStream_1( l_inputStream )
                jvrv := PCClipWavPlayer():jinit_PCClipWavPlayer_1( l_bufferedInputStream )
                jvx := "r"
                Break( JR_Esc() )
            RECOVER USING jvcN76902
                IF ValType( jvcN76902 ) != "C"
                    jvcN76902 := JR_Caught( jvcN76902 )
                    IF JR_InstanceOf( jvcN76902, "Exception" )
                    l_e := jvcN76902
                l_logUtil := LogUtil_jcls():getInstance_0()
                l_commonString := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonString:f_EXCEPTION, AllBinaryMediaManager_jcls():f_THIS, AllBinaryMediaManager_jcls():f_CREATE_PLAYER, l_e )
                RETURN NoPlayer_jcls():f_NO_PLAYER
                    ELSE
                        Break( jvcN76902 )
                    ENDIF
                ENDIF
            END SEQUENCE
            IF jvx == "r"
                RETURN jvrv
            ENDIF
        ELSE
            RETURN NoPlayer_jcls():f_NO_PLAYER
        ENDIF
    RETURN NIL

    
METHOD createPlayerFromInputStream_2(l_stream, l_type) CLASS AllBinaryMediaManager_jstatics
        Break( JR_Throwable( MediaException():jinit_MediaException_1( e"No Impl" ) ) )

    
METHOD playTone_3(l_frequency, l_time, l_volume) CLASS AllBinaryMediaManager_jstatics
        Break( JR_Throwable( MediaException():jinit_MediaException_1( e"No Impl" ) ) )

    
METHOD isInitialized_0() CLASS AllBinaryMediaManager_jstatics
        RETURN .T.



