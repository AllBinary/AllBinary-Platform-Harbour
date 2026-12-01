// Generated Code Do Not Modify
// package org.allbinary.media.audio.music
#include "hbclass.ch"

CREATE CLASS MusicManager INHERIT JObject
   VAR f_PLAY
   VAR f_FOR
   VAR f_commonStrings
   VAR f_musicStrings
   VAR f_commonStateStrings
   VAR f_basicArrayListUtil
   VAR f_resourceUtil
   VAR f_androidServicesUtil
   VAR f_gameTickTimeDelayHelper
   VAR f_timeDelayHelper
   VAR f_timeDelayHelper2
   VAR f_songList
   VAR f_currentSongSound
   VAR f_nextSongSound
   VAR f_leftVolume INIT 0
   VAR f_rightVolume INIT 0
   VAR f_musicServiceClass
   VAR f_currentIntent
   METHOD initFields_MusicManager()
   METHOD jinit_MusicManager_2(l_musicServiceClass, l_songList)
   METHOD nextSong_3(l_nextSongSound, l_leftVolume, l_rightVolume)
   METHOD reset_0()
   METHOD process_0()
   METHOD show_0()
   METHOD startNewSong_0()
   METHOD stop_0()
ENDCLASS

CREATE CLASS MusicManager_jstatics
   METHOD jclinit()
   METHOD pause_2(l_activity, l_musicServiceClass)
   METHOD resume_2(l_activity, l_musicServiceClass)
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
    ::f_PLAY := e"Play "
    ::f_FOR := e" for: "
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_musicStrings := MusicStrings_jcls():getInstance_0()
    ::f_commonStateStrings := CommonStateStrings_jcls():getInstance_0()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
    ::f_resourceUtil := ResourceUtil_jcls():getInstance_0()
    ::f_androidServicesUtil := AndroidServicesUtil_jcls():getInstance_0()
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 0 )
    ::f_timeDelayHelper2 := TimeDelayHelper():jinit_TimeDelayHelper_1( 1200 )
    ::f_currentSongSound := NoSound_jcls():getInstance_0()
    ::f_nextSongSound := NoSound_jcls():getInstance_0()
    ::f_leftVolume := 100
    ::f_rightVolume := 100
   RETURN Self

    
METHOD jinit_MusicManager_2(l_musicServiceClass, l_songList) CLASS MusicManager
   ::JObject:jinit_JObject_0()
   ::initFields_MusicManager()
        PreLogUtil_jcls():put_3( ( Self:f_commonStateStrings:f_CONTEXT + JR_Str( Self:f_resourceUtil:getContext_0() ) ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_musicServiceClass := l_musicServiceClass
        Self:f_currentIntent := Intent():jinit_Intent_2( Self:f_resourceUtil:getContext_0(), l_musicServiceClass )
        Self:f_songList := l_songList
   RETURN Self

    
METHOD nextSong_3(l_nextSongSound, l_leftVolume, l_rightVolume) CLASS MusicManager
        IF ( l_nextSongSound == NIL )
            l_nextSongSound := NoSound_jcls():getInstance_0()
        ENDIF
        Self:f_nextSongSound := l_nextSongSound
        Self:f_leftVolume := l_leftVolume
        Self:f_rightVolume := l_rightVolume
        ::reset_0()
    RETURN NIL

    
METHOD reset_0() CLASS MusicManager
        Self:f_timeDelayHelper:f_delay := 0
    RETURN NIL

    
METHOD process_0() CLASS MusicManager
        IF ( Self:f_songList:size_0() == 0 )
            RETURN NIL
        ENDIF
        IF Self:f_timeDelayHelper:isTime_1( Self:f_gameTickTimeDelayHelper:f_startTime )
            ::startNewSong_0()
            RETURN NIL
        ENDIF
        IF Self:f_timeDelayHelper2:isTime_1( Self:f_gameTickTimeDelayHelper:f_startTime )
            IF Self:f_androidServicesUtil:isServiceRunning_1( Self:f_musicServiceClass:getName_0() )
            ELSE
                ::startNewSong_0()
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD show_0() CLASS MusicManager
   LOCAL l_index, l_sound, l_duration
        l_index := Self:f_songList:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_sound := Self:f_songList:get_1( l_index )
            l_duration := l_sound:getDuration_0()
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_PLAY ):append_1( l_sound:getResource_0() ):append_1( Self:f_FOR ):appendlong_1( l_duration ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
        ENDDO
    RETURN NIL

    
METHOD startNewSong_0() CLASS MusicManager
   LOCAL l_duration, jvcN71700, l_e, l_resource
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_resourceUtil:getContext_0():stopService_1( Self:f_currentIntent )
            IF ( JR_Eq( Self:f_nextSongSound, NoSound_jcls():getInstance_0() ) )
                Self:f_currentSongSound := Self:f_basicArrayListUtil:getRandom_1( Self:f_songList )
            ELSE
                Self:f_currentSongSound := Self:f_nextSongSound
                Self:f_nextSongSound := NoSound_jcls():getInstance_0()
            ENDIF
            l_duration := JR_D2L( Self:f_currentSongSound:getDuration_0() )
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_PLAY ):append_1( Self:f_currentSongSound:getResource_0() ):append_1( Self:f_FOR ):appendlong_1( l_duration ):toString_0(), Self, Self:f_commonStrings:f_PROCESS )
            Self:f_timeDelayHelper:f_delay := JR_I32( l_duration )
            Self:f_currentIntent:putExtra_2( Self:f_musicStrings:f_SONG_EXTRA, Self:f_resourceUtil:getResourceId_1( Self:f_currentSongSound:getResource_0() ):intValue_0() )
            Self:f_currentIntent:putExtra_2( Self:f_musicStrings:f_LEFT_VOLUME, Self:f_leftVolume )
            Self:f_currentIntent:putExtra_2( Self:f_musicStrings:f_RIGHT_VOLUME, Self:f_rightVolume )
            Self:f_resourceUtil:getContext_0():startService_1( Self:f_currentIntent )
        RECOVER USING jvcN71700
            IF ValType( jvcN71700 ) != "C"
                jvcN71700 := JR_Caught( jvcN71700 )
                IF JR_InstanceOf( jvcN71700, "Exception" )
                l_e := jvcN71700
            l_resource := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            IF ( Self:f_currentSongSound != NIL )
                l_resource := Self:f_currentSongSound:getResource_0()
            ENDIF
            PreLogUtil_jcls():putOE_4( ( Self:f_commonStrings:f_EXCEPTION_LABEL + l_resource ), Self, Self:f_commonStrings:f_PROCESS, l_e )
                ELSE
                    Break( jvcN71700 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD stop_0() CLASS MusicManager
        Self:f_resourceUtil:getContext_0():stopService_1( Self:f_currentIntent )
    RETURN NIL

    
METHOD pause_2(l_activity, l_musicServiceClass) CLASS MusicManager_jstatics
   LOCAL l_commonStateStrings, l_musicPauseIntent
        l_commonStateStrings := CommonStateStrings_jcls():getInstance_0()
        l_musicPauseIntent := Intent():jinit_Intent_2( l_activity, l_musicServiceClass )
        l_musicPauseIntent:putExtra_2( l_commonStateStrings:f_ON_START_COMMAND, 1 )
        l_activity:startService_1( l_musicPauseIntent )
    RETURN NIL

    
METHOD resume_2(l_activity, l_musicServiceClass) CLASS MusicManager_jstatics
   LOCAL l_commonStateStrings, l_musicResumeIntent
        IF AndroidServicesUtil_jcls():getInstance_0():isServiceRunning_1( l_musicServiceClass:getName_0() )
            l_commonStateStrings := CommonStateStrings_jcls():getInstance_0()
            l_musicResumeIntent := Intent():jinit_Intent_2( l_activity, l_musicServiceClass )
            l_musicResumeIntent:putExtra_2( l_commonStateStrings:f_ON_START_COMMAND, 2 )
            l_activity:startService_1( l_musicResumeIntent )
        ENDIF
    RETURN NIL



