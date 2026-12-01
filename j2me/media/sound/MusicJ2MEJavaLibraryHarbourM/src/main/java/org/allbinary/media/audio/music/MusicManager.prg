// Generated Code Do Not Modify
// package org.allbinary.media.audio.music
#include "hbclass.ch"

CREATE CLASS MusicManager INHERIT JObject
   VAR f_commonStrings
   VAR f_commonSeps
   VAR f_basicArrayListUtil
   VAR f_gameTickTimeDelayHelper
   VAR f_playerStateUtil
   VAR f_timeDelayHelper
   VAR f_playerListener
   VAR f_PLAY
   VAR f_SONG
   VAR f_NEXT_SONG
   VAR f_STOPPING
   VAR f_ENDING
   VAR f_WAITING_FOR_MEDIA_TO_END
   VAR f_ALREADY_PLAYING
   VAR f_ALREADY_ENDED
   VAR f_songList
   VAR f_currentSongSound
   VAR f_nextSongSound
   VAR f_reset INIT .F.
   VAR f_noDuration INIT .F.
   VAR f_stopped INIT .F.
   METHOD initFields_MusicManager()
   METHOD jinit_MusicManager_2(l_musicServiceClass, l_songList)
   METHOD startNewSong_0()
   METHOD nextSong_3(l_nextSongSound, l_leftVolume, l_rightVolume)
   METHOD reset_0()
   METHOD process_0()
   METHOD waitForStateChange_2(l_endingCurrentSongSound, l_startingCurrentSongSound)
   METHOD stop_0()
ENDCLASS

CREATE CLASS MusicManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MusicManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MusicManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MusicManager_jstatics
   RETURN Self

METHOD initFields_MusicManager() CLASS MusicManager
   MusicManager_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
    ::f_playerStateUtil := PlayerStateUtil_jcls():getInstance_0()
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 0 )
    ::f_playerListener := MusicManager_MusicManagerPlayerListener():jinit_MusicManager_MusicManagerP_c2a93a7a1c( Self )
    ::f_PLAY := e"Play "
    ::f_SONG := e" for: "
    ::f_NEXT_SONG := ( CommonLabels_jcls():getInstance_0():f_NEXT + e" Song: " )
    ::f_STOPPING := e"Stopping Current Song: "
    ::f_ENDING := e"Ending Current Song: "
    ::f_WAITING_FOR_MEDIA_TO_END := e"Waiting for media to end"
    ::f_ALREADY_PLAYING := e"Already Playing: "
    ::f_ALREADY_ENDED := e"Last Song already ended: "
    ::f_currentSongSound := NoSound_jcls():getInstance_0()
    ::f_nextSongSound := NoSound_jcls():getInstance_0()
    ::f_stopped := .T.
   RETURN Self

    
METHOD jinit_MusicManager_2(l_musicServiceClass, l_songList) CLASS MusicManager
   ::JObject:jinit_JObject_0()
   ::initFields_MusicManager()
        Self:f_songList := l_songList
   RETURN Self

    
METHOD startNewSong_0() CLASS MusicManager
   LOCAL l_randomSongSound
        IF ( JR_Eq( Self:f_nextSongSound, NoSound_jcls():getInstance_0() ) )
            l_randomSongSound := Self:f_basicArrayListUtil:getRandom_1( Self:f_songList )
            ::nextSong_3( l_randomSongSound, 0, 0 )
        ENDIF
        ::process_0()
    RETURN NIL

    
METHOD nextSong_3(l_nextSongSound, l_leftVolume, l_rightVolume) CLASS MusicManager
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( ::f_NEXT_SONG ):append_1( l_nextSongSound:getResource_0() ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
        Self:f_nextSongSound := l_nextSongSound
        ::reset_0()
        Self:f_stopped := .F.
    RETURN NIL

    
METHOD reset_0() CLASS MusicManager
        Self:f_reset := .T.
    RETURN NIL

    
METHOD process_0() CLASS MusicManager
   LOCAL jvrv, jvx := "", l_endingCurrentSongSound, l_nextSongSound, l_startingCurrentSongSound, l_duration, l_NO_DURATION_FOR, jvcN75625, l_e, l_resource
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF Self:f_stopped
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( Self:f_songList:size_0() == 0 )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( (( Self:f_timeDelayHelper:isTime_1( Self:f_gameTickTimeDelayHelper:f_startTime ) .AND. ( ! Self:f_noDuration ) )) .OR. Self:f_reset )
                Self:f_reset := .F.
                Self:f_noDuration := .F.
                l_endingCurrentSongSound := Self:f_currentSongSound
                l_nextSongSound := Self:f_nextSongSound
                Self:f_nextSongSound := NoSound_jcls():getInstance_0()
                IF ( JR_Eq( l_nextSongSound, NoSound_jcls():getInstance_0() ) )
                    Self:f_currentSongSound := BasicArrayListUtil_jcls():getInstance_0():getRandom_1( Self:f_songList )
                ELSE
                    Self:f_currentSongSound := l_nextSongSound
                ENDIF
                l_startingCurrentSongSound := Self:f_currentSongSound
                l_duration := JR_D2L( Self:f_currentSongSound:getDuration_0() )
                Self:f_timeDelayHelper:f_delay := JR_I32( l_duration )
                IF ( l_duration <= 0 )
                    l_NO_DURATION_FOR := e"No Duration for: "
                    PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( l_NO_DURATION_FOR ):append_1( Self:f_currentSongSound:getResource_0() ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
                    Self:f_currentSongSound:getPlayerP_0():addPlayerListener_1( ::f_playerListener )
                    Self:f_noDuration := .T.
                ENDIF
                IF ( ! JR_Eq( l_endingCurrentSongSound, NoSound_jcls():getInstance_0() ) )
                    IF ( ( JR_Eq( l_endingCurrentSongSound, l_startingCurrentSongSound ) ) .AND. ( JR_Eq( l_endingCurrentSongSound:getPlayerP_0():getState_0(), Player_jcls():f_STARTED ) ) )
                        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_ALREADY_PLAYING ):append_1( l_endingCurrentSongSound:getResource_0() ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
                        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_STOPPING ):append_1( l_endingCurrentSongSound:getResource_0() ):append_1( Self:f_SONG ):appendlong_1( l_duration ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
                        l_endingCurrentSongSound:getPlayerP_0():stop_0()
                        ::waitForStateChange_2( l_endingCurrentSongSound, l_startingCurrentSongSound )
                    ELSE
                        IF ( JR_Eq( l_endingCurrentSongSound:getPlayerP_0():getState_0(), Player_jcls():f_STARTED ) )
                            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_STOPPING ):append_1( l_endingCurrentSongSound:getResource_0() ):append_1( Self:f_SONG ):appendlong_1( l_duration ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
                            l_endingCurrentSongSound:getPlayerP_0():stop_0()
                            ::waitForStateChange_2( l_endingCurrentSongSound, l_startingCurrentSongSound )
                        ELSE
                            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_ALREADY_ENDED ):append_1( Self:f_PLAY ):append_1( l_startingCurrentSongSound:getResource_0() ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
                            IF AvianUtil_jcls():isAvian_0()
                                l_endingCurrentSongSound:getPlayerP_0():stop_0()
                                l_startingCurrentSongSound:getPlayerP_0():stop_0()
                            ENDIF
                            l_startingCurrentSongSound:getPlayerP_0():start_0()
                        ENDIF
                    ENDIF
                ELSE
                    PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_PLAY ):append_1( Self:f_currentSongSound:getResource_0() ):append_1( Self:f_SONG ):appendlong_1( l_duration ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
                    Self:f_currentSongSound:getPlayerP_0():start_0()
                ENDIF
            ENDIF
        RECOVER USING jvcN75625
            IF ValType( jvcN75625 ) != "C"
                jvcN75625 := JR_Caught( jvcN75625 )
                IF JR_InstanceOf( jvcN75625, "Exception" )
                l_e := jvcN75625
            l_resource := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            IF ( ! JR_Eq( Self:f_currentSongSound, NoSound_jcls():getInstance_0() ) )
                l_resource := Self:f_currentSongSound:getResource_0()
            ENDIF
            PreLogUtil_jcls():putOE_4( ( Self:f_commonStrings:f_EXCEPTION_LABEL + l_resource ), Self, Self:f_commonStrings:f_PROCESS, l_e )
                ELSE
                    Break( jvcN75625 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD waitForStateChange_2(l_endingCurrentSongSound, l_startingCurrentSongSound) CLASS MusicManager
        DO WHILE ( JR_Eq( l_endingCurrentSongSound:getPlayerP_0():getState_0(), Player_jcls():f_STARTED ) )
            PreLogUtil_jcls():put_3( Self:f_WAITING_FOR_MEDIA_TO_END, Self, Self:f_commonStrings:f_PROCESS )
            JThread_jcls():sleep_1( 100 )
        ENDDO
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_playerStateUtil:convert_1( l_endingCurrentSongSound:getPlayerP_0():getState_0() ) ):append_1( Self:f_commonSeps:f_SPACE ):append_1( Self:f_PLAY ):append_1( l_startingCurrentSongSound:getResource_0() ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
        l_startingCurrentSongSound:getPlayerP_0():start_0()
    RETURN NIL

    
METHOD stop_0() CLASS MusicManager
   LOCAL l_currentSongSound, jvcN78454, l_e, l_resource
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_currentSongSound := Self:f_currentSongSound
            IF ( ! JR_Eq( l_currentSongSound, NoSound_jcls():getInstance_0() ) )
                Self:f_stopped := .T.
                PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_ENDING ):append_1( l_currentSongSound:getResource_0() ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
                l_currentSongSound:getPlayerP_0():stop_0()
            ENDIF
            Self:f_timeDelayHelper:setStartTime_1( 0 )
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_END ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_currentSongSound ) ):toString_0(), Self, Self:f_commonStrings:f_END )
        RECOVER USING jvcN78454
            IF ValType( jvcN78454 ) != "C"
                jvcN78454 := JR_Caught( jvcN78454 )
                IF JR_InstanceOf( jvcN78454, "Exception" )
                l_e := jvcN78454
            l_resource := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            IF ( ! JR_Eq( l_currentSongSound, NoSound_jcls():getInstance_0() ) )
                l_resource := l_currentSongSound:getResource_0()
            ENDIF
            PreLogUtil_jcls():putOE_4( ( Self:f_commonStrings:f_EXCEPTION_LABEL + l_resource ), Self, Self:f_commonStrings:f_END, l_e )
                ELSE
                    Break( jvcN78454 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL


CREATE CLASS MusicManager_MusicManagerPlayerListener INHERIT JObject
   VAR f_musicManager
   MESSAGE initFields_MusicManager_MusicMan_c76a5315c3 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MusicManager_MusicManagerP_c2a93a7a1c METHOD jm2(l_musicManager)
   METHOD playerUpdate_3(l_player, l_event, l_eventData)
ENDCLASS

CREATE CLASS MusicManager_MusicManagerPlayerListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MusicManager_MusicManagerPlayerListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MusicManager_MusicManagerPlayerListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MusicManager_MusicManagerPlayerListener_jstatics
   RETURN Self

METHOD jm1() CLASS MusicManager_MusicManagerPlayerListener
   MusicManager_MusicManagerPlayerListener_jcls()
   RETURN Self

METHOD jifaces() CLASS MusicManager_MusicManagerPlayerListener
   RETURN " PlayerListener " + ::JObject:jifaces()

        
METHOD jm2(l_musicManager) CLASS MusicManager_MusicManagerPlayerListener
   ::JObject:jinit_JObject_0()
   ::initFields_MusicManager_MusicMan_c76a5315c3()
            Self:f_musicManager := l_musicManager
   RETURN Self

        
METHOD playerUpdate_3(l_player, l_event, l_eventData) CLASS MusicManager_MusicManagerPlayerListener
            PreLogUtil_jcls():put_3( l_event, Self, Self:f_musicManager:f_commonStrings:f_PROCESS )
            IF ( ( ( JR_Eq( l_event, PlayerListener_jcls():f_END_OF_MEDIA ) ) .OR. ( JR_Eq( l_event, PlayerListener_jcls():f_STOPPED ) ) ) .OR. ( JR_Eq( l_event, PlayerListener_jcls():f_CLOSED ) ) )
                Self:f_musicManager:reset_0()
            ENDIF
        RETURN NIL



