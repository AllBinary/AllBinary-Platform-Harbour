// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS AndroidMediaPlayerWrapper INHERIT BasicPlayer
   VAR f_logUtil
   VAR f_mediaPlayer
   METHOD initFields_AndroidMediaPlayerWrapper()
   METHOD jinit_AndroidMediaPlayerWrapper_1(l_resource)
   METHOD setLoopCount_1(l_count)
   METHOD addPlayerListener_1(l_playerListener)
   METHOD removePlayerListener_1(l_playerListener)
   METHOD getState_0()
   METHOD close_0()
   METHOD start_0()
   METHOD stop_0()
   METHOD update_1(l_event)
   METHOD setVolume_2(l_leftVolume, l_rightVolume)
   METHOD getDuration_0()
   METHOD setMediaPlayer_1(l_mediaPlayer)
   METHOD getMediaPlayer_0()
ENDCLASS

CREATE CLASS AndroidMediaPlayerWrapper_jstatics
   VAR f_NULL_ANDROID_MEDIA_PLAYER_WRAPPER
   METHOD jclinit()
   METHOD createPlayerWrapper_0()
ENDCLASS

FUNCTION AndroidMediaPlayerWrapper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidMediaPlayerWrapper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidMediaPlayerWrapper_jstatics
    ::f_NULL_ANDROID_MEDIA_PLAYER_WRAPPER := AndroidMediaPlayerWrapper_jcls():createPlayerWrapper_0()
   RETURN Self

METHOD initFields_AndroidMediaPlayerWrapper() CLASS AndroidMediaPlayerWrapper
   AndroidMediaPlayerWrapper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_mediaPlayer := NullAndroidCanvas_jcls():f_NULL_MEDIA_PLAYER
   RETURN Self

    
METHOD createPlayerWrapper_0() CLASS AndroidMediaPlayerWrapper_jstatics
   LOCAL jvrv, jvx := "", jvcN73205, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := AndroidMediaPlayerWrapper():jinit_AndroidMediaPlayerWrapper_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73205
            IF ValType( jvcN73205 ) != "C"
                jvcN73205 := JR_Caught( jvcN73205 )
                IF JR_InstanceOf( jvcN73205, "Exception" )
                l_e := jvcN73205
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
                ELSE
                    Break( jvcN73205 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jinit_AndroidMediaPlayerWrapper_1(l_resource) CLASS AndroidMediaPlayerWrapper
   LOCAL l_resourceUtil, l_mediaPlayer, jvcN73495, l_e
   ::BasicPlayer:jinit_BasicPlayer_0()
   ::initFields_AndroidMediaPlayerWrapper()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( JR_Eq( l_resource, StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) )
            ELSE
                l_resourceUtil := ResourceUtil_jcls():getInstance_0()
                l_mediaPlayer := MediaPlayer_jcls():create_2( l_resourceUtil:getContext_0(), l_resourceUtil:getResourceId_1( l_resource ):intValue_0() )
                IF ( l_mediaPlayer == NIL )
                    Break( JR_Throwable( Exception():jinit_Exception_1( StringMaker():jinit_StringMaker_0():append_1( e"Failed to create media player for: " ):append_1( l_resource ):append_1( e" with id: " ):append_1( l_resourceUtil:getResourceId_1( l_resource ):toString_0() ):toString_0() ) ) )
                ENDIF
                ::setMediaPlayer_1( l_mediaPlayer )
                Self:f_mediaPlayer:setLooping_1( .F. )
            ENDIF
        RECOVER USING jvcN73495
            IF ValType( jvcN73495 ) != "C"
                jvcN73495 := JR_Caught( jvcN73495 )
                IF JR_InstanceOf( jvcN73495, "Exception" )
                l_e := jvcN73495
            Self:f_logUtil:put_4( ( Self:f_commonStrings:f_EXCEPTION_LABEL + l_resource ), Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN73495 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD setLoopCount_1(l_count) CLASS AndroidMediaPlayerWrapper
        ::BasicPlayer:setLoopCount_1( l_count )
        IF ( ( ! JR_Eq( Self:f_mediaPlayer, NullAndroidCanvas_jcls():f_NULL_MEDIA_PLAYER ) ) .AND. ( Self:f_mediaPlayer != NIL ) )
            IF ( l_count == 0 )
                Self:f_mediaPlayer:setLooping_1( .F. )
            ELSE
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD addPlayerListener_1(l_playerListener) CLASS AndroidMediaPlayerWrapper
        ::BasicPlayer:addPlayerListener_1( l_playerListener )
    RETURN NIL

    
METHOD removePlayerListener_1(l_playerListener) CLASS AndroidMediaPlayerWrapper
        ::BasicPlayer:removePlayerListener_1( l_playerListener )
    RETURN NIL

    
METHOD getState_0() CLASS AndroidMediaPlayerWrapper
        IF Self:f_mediaPlayer:isPlaying_0()
            RETURN Player_jcls():f_STARTED
        ELSE
            RETURN Player_jcls():f_PREFETCHED
        ENDIF
    RETURN NIL

    
METHOD close_0() CLASS AndroidMediaPlayerWrapper
   LOCAL jvcN74617, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_mediaPlayer:release_0()
            Self:f_mediaPlayer := NullAndroidCanvas_jcls():f_NULL_MEDIA_PLAYER
        RECOVER USING jvcN74617
            IF ValType( jvcN74617 ) != "C"
                jvcN74617 := JR_Caught( jvcN74617 )
                IF JR_InstanceOf( jvcN74617, "Exception" )
                l_e := jvcN74617
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CLOSE, l_e )
                ELSE
                    Break( jvcN74617 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD start_0() CLASS AndroidMediaPlayerWrapper
   LOCAL jvcN74830, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF Self:f_mediaPlayer:isPlaying_0()
                Self:f_mediaPlayer:pause_0()
                Self:f_mediaPlayer:seekTo_1( 0 )
            ENDIF
            Self:f_mediaPlayer:start_0()
            ::BasicPlayer:start_0()
        RECOVER USING jvcN74830
            IF ValType( jvcN74830 ) != "C"
                jvcN74830 := JR_Caught( jvcN74830 )
                IF JR_InstanceOf( jvcN74830, "Exception" )
                l_e := jvcN74830
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_START_METHOD_NAME, l_e )
                ELSE
                    Break( jvcN74830 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD stop_0() CLASS AndroidMediaPlayerWrapper
   LOCAL jvcN75128, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_mediaPlayer:stop_0()
            Self:f_mediaPlayer:prepare_0()
            ::BasicPlayer:stop_0()
        RECOVER USING jvcN75128
            IF ValType( jvcN75128 ) != "C"
                jvcN75128 := JR_Caught( jvcN75128 )
                IF JR_InstanceOf( jvcN75128, "Exception" )
                l_e := jvcN75128
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"stop", l_e )
                ELSE
                    Break( jvcN75128 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD update_1(l_event) CLASS AndroidMediaPlayerWrapper
   LOCAL l_size, l_index, jvforN75450, l_listener
        Self:f_logUtil:putF_3( ( e"LineEvent: " + l_event ), Self, Self:f_commonStrings:f_UPDATE )
        l_size := Self:f_listenersList:size_0()
        l_index := 0
        jvforN75450 := .T.
        DO WHILE IIF( jvforN75450, ( jvforN75450 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_listener := Self:f_listenersList:f_objectArray[ l_index + 1 ]
            l_listener:playerUpdate_3( Self, l_event, NullUtil_jcls():getInstance_0():f_NULL_OBJECT )
        ENDDO
    RETURN NIL

    
METHOD setVolume_2(l_leftVolume, l_rightVolume) CLASS AndroidMediaPlayerWrapper
        Self:f_mediaPlayer:setVolume_2( JR_F32( JR_FDiv( (JR_F32( l_leftVolume )), JR_F32( 100.0 ) ) ), JR_F32( JR_FDiv( (JR_F32( l_rightVolume )), JR_F32( 100.0 ) ) ) )
    RETURN NIL

    
METHOD getDuration_0() CLASS AndroidMediaPlayerWrapper
        RETURN JR_D2L( Self:f_mediaPlayer:getDuration_0() )

    
METHOD setMediaPlayer_1(l_mediaPlayer) CLASS AndroidMediaPlayerWrapper
        Self:f_mediaPlayer := l_mediaPlayer
    RETURN NIL

    
METHOD getMediaPlayer_0() CLASS AndroidMediaPlayerWrapper
        RETURN Self:f_mediaPlayer



