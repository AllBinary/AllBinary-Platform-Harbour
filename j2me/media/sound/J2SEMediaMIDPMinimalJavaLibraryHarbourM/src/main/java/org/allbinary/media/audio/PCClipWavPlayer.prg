// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS PCClipWavPlayer INHERIT BasicPlayer
   VAR f_logUtil
   VAR f_audioInputStream
   VAR f_clip
   METHOD initFields_PCClipWavPlayer()
   METHOD jifaces()
   METHOD jinit_PCClipWavPlayer_1(l_inputStream)
   METHOD close_0()
   METHOD close2_0()
   METHOD getContentType_0()
   METHOD start_0()
   METHOD start2_0()
   METHOD create_1(l_audioInputStream)
   METHOD stop_0()
   METHOD stop2_0()
   METHOD getControl_1(l_controlType)
   METHOD getControls_0()
   METHOD setVolume_2(l_leftVolume, l_rightVolume)
   METHOD getVolume_0()
   METHOD setVolumeF_1(l_volume)
   METHOD getDuration_0()
   METHOD update_1(l_event)
ENDCLASS

CREATE CLASS PCClipWavPlayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PCClipWavPlayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PCClipWavPlayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PCClipWavPlayer_jstatics
   RETURN Self

METHOD initFields_PCClipWavPlayer() CLASS PCClipWavPlayer
   PCClipWavPlayer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PCClipWavPlayer
   RETURN " LineListener " + ::BasicPlayer:jifaces()

    
METHOD jinit_PCClipWavPlayer_1(l_inputStream) CLASS PCClipWavPlayer
   LOCAL l_audioInputStream, l_clip, jvcN83032, l_e
   ::BasicPlayer:jinit_BasicPlayer_0()
   ::initFields_PCClipWavPlayer()
        l_audioInputStream := AudioInputStream():jinit_AudioInputStream_3( ByteArrayInputStream():jinit_ByteArrayInputStream_1( NullUtil_jcls():getInstance_0():f_NULL_BYTE_ARRAY ), NullAudioFormat_jcls():f_NULL_AUDIO_FORMAT, 0 )
        l_clip := NullClip():jinit_NullClip_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_audioInputStream := AudioSystem_jcls():getAudioInputStream_1( l_inputStream )
            l_clip := ::create_1( l_audioInputStream )
            IF ( l_clip == NIL )
                Self:f_logUtil:put_4( e"Clip was null", Self, Self:f_commonStrings:f_CONSTRUCTOR, Exception():jinit_Exception_0() )
                Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
            ENDIF
        RECOVER USING jvcN83032
            IF ValType( jvcN83032 ) != "C"
                jvcN83032 := JR_Caught( jvcN83032 )
                IF JR_InstanceOf( jvcN83032, "Exception" )
                l_e := jvcN83032
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN83032 )
                ENDIF
            ENDIF
        END SEQUENCE
        Self:f_audioInputStream := l_audioInputStream
        Self:f_clip := l_clip
   RETURN Self

    
METHOD close_0() CLASS PCClipWavPlayer
        MusicThreadPool_jcls():getInstance_0():runTask_1( PCClipWavPlayer_PCClipWavPlayer_Anon_close_1():jinit_PCClipWavPlayer_PCClipWavP_950ccec43d( Self ) )
    RETURN NIL

    
METHOD close2_0() CLASS PCClipWavPlayer
        Self:f_clip:drain_0()
        Self:f_clip:flush_0()
        Self:f_clip:close_0()
    RETURN NIL

    
METHOD getContentType_0() CLASS PCClipWavPlayer
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD start_0() CLASS PCClipWavPlayer
        MusicThreadPool_jcls():getInstance_0():runTask_1( PCClipWavPlayer_PCClipWavPlayer_Anon_start_1():jinit_PCClipWavPlayer_PCClipWavP_2eaaa665a7( Self ) )
    RETURN NIL

    
METHOD start2_0() CLASS PCClipWavPlayer
        Self:f_clip:setFramePosition_1( 0 )
        Self:f_clip:loop_1( ::getLoopCount_0() )
        Self:f_clip:start_0()
        ::BasicPlayer:start_0()
    RETURN NIL

    
METHOD create_1(l_audioInputStream) CLASS PCClipWavPlayer
   LOCAL l_clip
        l_clip := AudioSystem_jcls():getClip_0()
        l_clip:addLineListener_1( Self )
        l_clip:open_1( l_audioInputStream )
        RETURN l_clip

    
METHOD stop_0() CLASS PCClipWavPlayer
        MusicThreadPool_jcls():getInstance_0():runTask_1( PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1():jinit_PCClipWavPlayer_PCClipWavP_bf88998a65( Self ) )
    RETURN NIL

    
METHOD stop2_0() CLASS PCClipWavPlayer
        Self:f_clip:stop_0()
        ::BasicPlayer:stop_0()
    RETURN NIL

    
METHOD getControl_1(l_controlType) CLASS PCClipWavPlayer
        RETURN NullControl():jinit_NullControl_0()

    
METHOD getControls_0() CLASS PCClipWavPlayer
        RETURN JR_NewArray( 0, NIL )

    
METHOD setVolume_2(l_leftVolume, l_rightVolume) CLASS PCClipWavPlayer
        ::setVolumeF_1( JR_F32( JR_FDiv( (JR_F32( l_leftVolume )), JR_F32( 100.0 ) ) ) )
    RETURN NIL

    
METHOD getVolume_0() CLASS PCClipWavPlayer
   LOCAL l_masterGainFloatControl
        l_masterGainFloatControl := ::f_clip:getControl_1( FloatControl_jcls():f_Type:f_MASTER_GAIN )
        RETURN JR_F32( Math_jcls():pow_2( JR_F32( 10.0 ), JR_FDiv( l_masterGainFloatControl:getValue_0(), JR_F32( 20.0 ) ) ) )

    
METHOD setVolumeF_1(l_volume) CLASS PCClipWavPlayer
   LOCAL l_masterGainFloatControl
        IF ( ( l_volume < JR_F32( 0.0 ) ) .OR. ( l_volume > JR_F32( 1.0 ) ) )
            Break( JR_Throwable( IllegalArgumentException():jinit_IllegalArgumentException_1( ( e"Volume: " + JR_FloatString( l_volume ) ) ) ) )
        ENDIF
        l_masterGainFloatControl := Self:f_clip:getControl_1( FloatControl_jcls():f_Type:f_MASTER_GAIN )
        l_masterGainFloatControl:setValue_1( JR_F32( JR_F32( 20.0 ) * JR_F32( Math_jcls():log10_1( l_volume ) ) ) )
    RETURN NIL

    
METHOD getDuration_0() CLASS PCClipWavPlayer
        RETURN JR_LDiv( Self:f_clip:getMicrosecondLength_0(), 1000 )

    
METHOD update_1(l_event) CLASS PCClipWavPlayer
   LOCAL l_size, l_index, jvforN85238, l_listener
        IF l_event:getType_0():equals_1( LineEvent_jcls():f_Type:f_STOP )
            l_size := Self:f_listenersList:size_0()
            l_index := 0
            jvforN85238 := .T.
            DO WHILE IIF( jvforN85238, ( jvforN85238 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_listener := Self:f_listenersList:get_1( l_size )
                l_listener:playerUpdate_3( Self, PlayerListener_jcls():f_END_OF_MEDIA, NIL )
            ENDDO
        ENDIF
    RETURN NIL


CREATE CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_close_1 INHERIT ARunnable
   VAR f_jouter
   MESSAGE initFields_PCClipWavPlayer_PCCli_29bf056a12 METHOD jm1()
   MESSAGE jinit_PCClipWavPlayer_PCClipWavP_950ccec43d METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_jstatics
   RETURN Self

METHOD jm1() CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_close_1
   PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_close_1
            ::ARunnable:jinit_ARunnable_0(  )
            ::initFields_PCClipWavPlayer_PCCli_29bf056a12()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_close_1
   LOCAL jvcN85588, l_e
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                ::f_jouter:close2_0()
            RECOVER USING jvcN85588
                IF ValType( jvcN85588 ) != "C"
                    jvcN85588 := JR_Caught( jvcN85588 )
                    IF JR_InstanceOf( jvcN85588, "Exception" )
                    l_e := jvcN85588
                PreLogUtil_jcls():putOE_4( ::f_commonStrings:f_EXCEPTION, Self, ::f_commonStrings:f_PROCESS, l_e )
                    ELSE
                        Break( jvcN85588 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_start_1 INHERIT ARunnable
   VAR f_jouter
   MESSAGE initFields_PCClipWavPlayer_PCCli_2d1a4a5dfc METHOD jm1()
   MESSAGE jinit_PCClipWavPlayer_PCClipWavP_2eaaa665a7 METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_jstatics
   RETURN Self

METHOD jm1() CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_start_1
   PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_start_1
            ::ARunnable:jinit_ARunnable_0(  )
            ::initFields_PCClipWavPlayer_PCCli_2d1a4a5dfc()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_start_1
   LOCAL jvcN85863, l_e
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                ::f_jouter:start2_0()
            RECOVER USING jvcN85863
                IF ValType( jvcN85863 ) != "C"
                    jvcN85863 := JR_Caught( jvcN85863 )
                    IF JR_InstanceOf( jvcN85863, "Exception" )
                    l_e := jvcN85863
                PreLogUtil_jcls():putOE_4( ::f_commonStrings:f_EXCEPTION, Self, ::f_commonStrings:f_PROCESS, l_e )
                    ELSE
                        Break( jvcN85863 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1 INHERIT ARunnable
   VAR f_jouter
   MESSAGE initFields_PCClipWavPlayer_PCCli_7511638fcc METHOD jm1()
   MESSAGE jinit_PCClipWavPlayer_PCClipWavP_bf88998a65 METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_jstatics
   RETURN Self

METHOD jm1() CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1
   PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1
            ::ARunnable:jinit_ARunnable_0(  )
            ::initFields_PCClipWavPlayer_PCCli_7511638fcc()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1
   LOCAL jvcN86138, l_e
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                ::f_jouter:stop2_0()
            RECOVER USING jvcN86138
                IF ValType( jvcN86138 ) != "C"
                    jvcN86138 := JR_Caught( jvcN86138 )
                    IF JR_InstanceOf( jvcN86138, "Exception" )
                    l_e := jvcN86138
                PreLogUtil_jcls():putOE_4( ::f_commonStrings:f_EXCEPTION, Self, ::f_commonStrings:f_PROCESS, l_e )
                    ELSE
                        Break( jvcN86138 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL



