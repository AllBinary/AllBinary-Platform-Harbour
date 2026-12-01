// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS AllBinaryMediaManager INHERIT JObject
   METHOD initFields_AllBinaryMediaManager()
   METHOD jinit_AllBinaryMediaManager_0()
ENDCLASS

CREATE CLASS AllBinaryMediaManager_jstatics
   VAR f_THIS INIT e"AllBinaryMediaManagerAndroid"
   VAR f_mostUsedTotal INIT 0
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
        AllBinaryMediaManager_jcls():shutdown_1( l_soundsFactoryInterface )
        ProgressCanvasFactory_jcls():getInstance_0():addNormalPortion_2( 50, e"Media Manager" )
        TsUtil_jcls():getInstance_0():gc_0()
        Sounds():jinit_Sounds_1( l_soundsFactoryInterface ):init_0()
        l_logUtil:putF_3( l_commonString:f_END, AllBinaryMediaManager_jcls():f_THIS, l_commonString:f_INIT )
    RETURN NIL

    
METHOD shutdown_1(l_soundsFactoryInterface) CLASS AllBinaryMediaManager_jstatics
   LOCAL l_logUtil, l_commonString, l_soundInterfaceArray, l_player, l_player2, l_androidMediaPlayerWrapper, l_i, jvforN76316
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonString := CommonStrings_jcls():getInstance_0()
        l_logUtil:putF_3( l_commonString:f_START, AllBinaryMediaManager_jcls():f_THIS, e"shutdown" )
        IF l_soundsFactoryInterface:isInitialized_0()
            Sounds():jinit_Sounds_1( l_soundsFactoryInterface ):stopAll_0()
            l_soundInterfaceArray := l_soundsFactoryInterface:getSoundInterfaceArray_0()
            l_player := NIL
            l_player2 := NIL
            l_androidMediaPlayerWrapper := NIL
            l_i := 0
            jvforN76316 := .T.
            DO WHILE IIF( jvforN76316, ( jvforN76316 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < Len( l_soundInterfaceArray ) ) )
                IF ( l_soundInterfaceArray[ l_i + 1 ] != NIL )
                    l_player := l_soundInterfaceArray[ l_i + 1 ]:getPlayerP_0()
                    IF ( l_player != NIL )
                        l_player2 := (l_player):getPlayerP_0()
                        IF JR_InstanceOf( l_player2, "AndroidMediaPlayerWrapper" )
                            l_androidMediaPlayerWrapper := l_player2
                            MediaPlayerUtil_jcls():getInstance_0():waitForMediaPlayer_1( l_androidMediaPlayerWrapper:getMediaPlayer_0() )
                        ELSE
                            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Unknown Property Player: " + JR_GetClass( l_player ):getName_0() ) ) ) )
                        ENDIF
                    ENDIF
                ENDIF
            ENDDO
            Sounds():jinit_Sounds_1( l_soundsFactoryInterface ):closeAll_0()
            TsUtil_jcls():getInstance_0():gc_0()
            l_soundsFactoryInterface:setInitialized_1( .F. )
            AllBinaryMediaManager_jcls():f_mostUsedTotal := 0
        ENDIF
        l_logUtil:putF_3( l_commonString:f_START, AllBinaryMediaManager_jcls():f_THIS, e"shutdown" )
    RETURN NIL

    
METHOD createPlayer_1(l_resource) CLASS AllBinaryMediaManager_jstatics
   LOCAL l_logUtil, jvrv, jvx := "", jvcN77142, l_e
        AllBinaryMediaManager_jcls():f_mostUsedTotal++
        l_logUtil := LogUtil_jcls():getInstance_0()
        IF Features_jcls():getInstance_0():isFeature_1( GameFeatureFactory_jcls():getInstance_0():f_SOUND )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                jvrv := AndroidMediaPlayerWrapper():jinit_AndroidMediaPlayerWrapper_1( l_resource )
                jvx := "r"
                Break( JR_Esc() )
            RECOVER USING jvcN77142
                IF ValType( jvcN77142 ) != "C"
                    jvcN77142 := JR_Caught( jvcN77142 )
                    IF JR_InstanceOf( jvcN77142, "Exception" )
                    l_e := jvcN77142
                l_logUtil:put_4( ( ( e"Could not create AndroidMediaPlayerWrapper using NoPlayer at " + CommonLabels_jcls():getInstance_0():f_TOTAL_LABEL ) + JR_Str( AllBinaryMediaManager_jcls():f_mostUsedTotal ) ), AllBinaryMediaManager_jcls():f_THIS, e"createPlayer", l_e )
                RETURN NoPlayer_jcls():f_NO_PLAYER
                    ELSE
                        Break( jvcN77142 )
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
        Break( JR_Throwable( MediaException():jinit_MediaException_1( e"No Input Stream Player" ) ) )

    
METHOD playTone_3(l_frequency, l_time, l_volume) CLASS AllBinaryMediaManager_jstatics
        Break( JR_Throwable( MediaException():jinit_MediaException_1( e"No Tone Player" ) ) )

    
METHOD isInitialized_0() CLASS AllBinaryMediaManager_jstatics
        RETURN .T.



