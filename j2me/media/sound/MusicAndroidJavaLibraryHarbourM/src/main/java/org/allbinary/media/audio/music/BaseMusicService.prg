// Generated Code Do Not Modify
// package org.allbinary.media.audio.music
#include "hbclass.ch"

CREATE CLASS BaseMusicService INHERIT Service
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_commonStateStrings
   VAR f_ALREADY_PLAYING
   VAR f_WAITING_FOR_MUSIC_TO_END
   VAR f_player
   VAR f_songId INIT 0
   VAR f_leftVolume INIT 0
   VAR f_rightVolume INIT 0
   METHOD initFields_BaseMusicService()
   METHOD jinit_BaseMusicService_0()
   METHOD onBind_1(l_intent)
   METHOD onCreate_0()
   METHOD onDestroy_0()
   METHOD pause_0()
   METHOD resume_0()
   METHOD start_0()
   METHOD onStart_2(l_intent, l_startid)
   METHOD onStartCommand_3(l_intent, l_flags, l_startId)
   METHOD onStartCommandIntent_1(l_intent)
ENDCLASS

CREATE CLASS BaseMusicService_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseMusicService_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseMusicService_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseMusicService_jstatics
   RETURN Self

METHOD initFields_BaseMusicService() CLASS BaseMusicService
   BaseMusicService_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_commonStateStrings := CommonStateStrings_jcls():getInstance_0()
    ::f_ALREADY_PLAYING := e"This is one song per music service"
    ::f_WAITING_FOR_MUSIC_TO_END := e"Waiting for music to end"
    ::f_player := NullAndroidCanvas_jcls():f_NULL_MEDIA_PLAYER
    ::f_songId := JR_I32( - ( 1 ) )
    ::f_leftVolume := JR_I32( - ( 1 ) )
    ::f_rightVolume := JR_I32( - ( 1 ) )
   RETURN Self

METHOD jinit_BaseMusicService_0() CLASS BaseMusicService
   ::Service:jinit_Service_0()
   ::initFields_BaseMusicService()
   RETURN Self

    
METHOD onBind_1(l_intent) CLASS BaseMusicService
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStateStrings:f_BIND )
        RETURN NIL

    
METHOD onCreate_0() CLASS BaseMusicService
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStateStrings:f_CREATE )
    RETURN NIL

    
METHOD onDestroy_0() CLASS BaseMusicService
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStateStrings:f_DESTROY )
        IF ( ! JR_Eq( Self:f_player, NullAndroidCanvas_jcls():f_NULL_MEDIA_PLAYER ) )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStateStrings:f_PAUSE )
            Self:f_player:stop_0()
            Self:f_player:reset_0()
            Self:f_player:release_0()
        ENDIF
    RETURN NIL

    
METHOD pause_0() CLASS BaseMusicService
        IF ( ! JR_Eq( Self:f_player, NullAndroidCanvas_jcls():f_NULL_MEDIA_PLAYER ) )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStateStrings:f_PAUSE )
            Self:f_player:pause_0()
        ENDIF
    RETURN NIL

    
METHOD resume_0() CLASS BaseMusicService
        IF ( ( ! JR_Eq( Self:f_player, NullAndroidCanvas_jcls():f_NULL_MEDIA_PLAYER ) ) .AND. ( ! Self:f_player:isPlaying_0() ) )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStateStrings:f_RESUME )
            Self:f_player:start_0()
        ENDIF
    RETURN NIL

    
METHOD start_0() CLASS BaseMusicService
        Self:f_player := MediaPlayer_jcls():create_2( Self, Self:f_songId )
        Self:f_player:setVolume_2( JR_F32( JR_FDiv( (JR_F32( Self:f_leftVolume )), JR_F32( 100.0 ) ) ), JR_F32( JR_FDiv( (JR_F32( Self:f_rightVolume )), JR_F32( 100.0 ) ) ) )
        Self:f_player:setLooping_1( .F. )
        Self:f_player:start_0()
    RETURN NIL

    
METHOD onStart_2(l_intent, l_startid) CLASS BaseMusicService
        ::onStartCommandIntent_1( l_intent )
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStateStrings:f_START )
    RETURN NIL

    
METHOD onStartCommand_3(l_intent, l_flags, l_startId) CLASS BaseMusicService
        ::onStartCommandIntent_1( l_intent )
        RETURN Service_jcls():f_START_STICKY

    
METHOD onStartCommandIntent_1(l_intent) CLASS BaseMusicService
   LOCAL l_musicStrings, l_command, l_player, l_runnable, l_thread
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStateStrings:f_ON_START_COMMAND )
        l_musicStrings := MusicStrings_jcls():getInstance_0()
        IF ( l_intent != NIL )
            l_command := l_intent:getIntExtra_2( Self:f_commonStateStrings:f_ON_START_COMMAND, JR_I32( - ( 1 ) ) )
            Self:f_logUtil:putF_3( ( CommonLabels_jcls():getInstance_0():f_COMMAND_LABEL + JR_Str( l_command ) ), Self, Self:f_commonStateStrings:f_ON_START_COMMAND )
            IF ( l_command == 1 )
                ::pause_0()
                RETURN NIL
            ELSEIF ( l_command == 2 )
                ::resume_0()
                RETURN NIL
            ELSE
                Self:f_songId := l_intent:getIntExtra_2( l_musicStrings:f_SONG_EXTRA, JR_I32( - ( 1 ) ) )
                Self:f_leftVolume := l_intent:getIntExtra_2( l_musicStrings:f_LEFT_VOLUME, JR_I32( - ( 1 ) ) )
                Self:f_rightVolume := l_intent:getIntExtra_2( l_musicStrings:f_RIGHT_VOLUME, JR_I32( - ( 1 ) ) )
            ENDIF
        ELSE
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_1( e"Started service without intent" ) ) )
        ENDIF
        IF ( Self:f_songId != JR_I32( - ( 1 ) ) )
            System_jcls():gc_0()
            IF ( ( ! JR_Eq( Self:f_player, NullAndroidCanvas_jcls():f_NULL_MEDIA_PLAYER ) ) .AND. Self:f_player:isPlaying_0() )
                l_player := Self:f_player
                Self:f_logUtil:putF_3( Self:f_ALREADY_PLAYING, Self, Self:f_commonStateStrings:f_ON_START_COMMAND )
                l_runnable := BaseMusicService_MusicRunnable():jinit_BaseMusicService_MusicRunnable_3( Self, l_player, l_intent )
                l_thread := JThread():jinit_JThread_1( l_runnable )
                l_thread:start_0()
                RETURN NIL
            ENDIF
            ::start_0()
        ENDIF
    RETURN NIL


CREATE CLASS BaseMusicService_MusicRunnable INHERIT ARunnable
   VAR f_baseMusicService
   VAR f_player
   VAR f_intent
   MESSAGE initFields_BaseMusicService_MusicRunnable METHOD jm1()
   MESSAGE jinit_BaseMusicService_MusicRunnable_3 METHOD jm2(l_baseMusicService, l_player, l_intent)
   METHOD run_0()
ENDCLASS

CREATE CLASS BaseMusicService_MusicRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseMusicService_MusicRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseMusicService_MusicRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseMusicService_MusicRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS BaseMusicService_MusicRunnable
   BaseMusicService_MusicRunnable_jcls()
   RETURN Self

        
METHOD jm2(l_baseMusicService, l_player, l_intent) CLASS BaseMusicService_MusicRunnable
   ::ARunnable:jinit_ARunnable_0()
   ::initFields_BaseMusicService_MusicRunnable()
            Self:f_baseMusicService := l_baseMusicService
            Self:f_player := l_player
            Self:f_intent := l_intent
   RETURN Self

        
METHOD run_0() CLASS BaseMusicService_MusicRunnable
   LOCAL l_logUtil, l_commonStrings, l_commonStateStrings, jvcN73572, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_commonStateStrings := CommonStateStrings_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                DO WHILE Self:f_player:isPlaying_0()
                    l_logUtil:putF_3( Self:f_baseMusicService:f_WAITING_FOR_MUSIC_TO_END, Self, l_commonStateStrings:f_ON_START_COMMAND )
                    JThread_jcls():sleep_1( 1200 )
                ENDDO
                Self:f_baseMusicService:onStartCommandIntent_1( Self:f_intent )
            RECOVER USING jvcN73572
                IF ValType( jvcN73572 ) != "C"
                    jvcN73572 := JR_Caught( jvcN73572 )
                    IF JR_InstanceOf( jvcN73572, "Exception" )
                    l_e := jvcN73572
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStateStrings:f_ON_START_COMMAND, l_e )
                    ELSE
                        Break( jvcN73572 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL



