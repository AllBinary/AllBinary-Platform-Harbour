// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS PlayerComposite INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_player
   VAR f_timeElapsedHelper
   VAR f_gameTickTimeDelayHelper
   METHOD initFields_PlayerComposite()
   METHOD jifaces()
   METHOD jinit_PlayerComposite_2(l_player, l_repeatTime)
   METHOD addPlayerListener_1(l_playerListener)
   METHOD removePlayerListener_1(l_playerListener)
   METHOD close_0()
   METHOD deallocate_0()
   METHOD getContentType_0()
   METHOD getDuration_0()
   METHOD getMediaTime_0()
   METHOD getTimeBase_0()
   METHOD setTimeBase_1(l_timeBase)
   METHOD prefetch_0()
   METHOD realize_0()
   METHOD getState_0()
   METHOD setLoopCount_1(l_count)
   METHOD setMediaTime_1(l_now)
   METHOD start_0()
   METHOD stop_0()
   METHOD getControl_1(l_controlType)
   METHOD getControls_0()
   METHOD setVolume_2(l_leftVolume, l_rightVolume)
   METHOD getPlayerP_0()
ENDCLASS

CREATE CLASS PlayerComposite_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PlayerComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlayerComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlayerComposite_jstatics
   RETURN Self

METHOD initFields_PlayerComposite() CLASS PlayerComposite
   PlayerComposite_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_timeElapsedHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 0 )
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS PlayerComposite
   RETURN " Controllable Player " + ::JObject:jifaces()

    
METHOD jinit_PlayerComposite_2(l_player, l_repeatTime) CLASS PlayerComposite
   ::JObject:jinit_JObject_0()
   ::initFields_PlayerComposite()
        Self:f_player := l_player
        Self:f_timeElapsedHelper:f_delay := l_repeatTime
   RETURN Self

    
METHOD addPlayerListener_1(l_playerListener) CLASS PlayerComposite
        Self:f_player:addPlayerListener_1( l_playerListener )
    RETURN NIL

    
METHOD removePlayerListener_1(l_playerListener) CLASS PlayerComposite
        Self:f_player:removePlayerListener_1( l_playerListener )
    RETURN NIL

    
METHOD close_0() CLASS PlayerComposite
        Self:f_player:close_0()
    RETURN NIL

    
METHOD deallocate_0() CLASS PlayerComposite
        Self:f_player:deallocate_0()
    RETURN NIL

    
METHOD getContentType_0() CLASS PlayerComposite
        RETURN Self:f_player:getContentType_0()

    
METHOD getDuration_0() CLASS PlayerComposite
        RETURN Self:f_player:getDuration_0()

    
METHOD getMediaTime_0() CLASS PlayerComposite
        RETURN Self:f_player:getMediaTime_0()

    
METHOD getTimeBase_0() CLASS PlayerComposite
        RETURN (Self:f_player):getTimeBase_0()

    
METHOD setTimeBase_1(l_timeBase) CLASS PlayerComposite
        (Self:f_player):setTimeBase_1( l_timeBase )
    RETURN NIL

    
METHOD prefetch_0() CLASS PlayerComposite
   LOCAL jvcN80626, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_player:prefetch_0()
        RECOVER USING jvcN80626
            IF ValType( jvcN80626 ) != "C"
                jvcN80626 := JR_Caught( jvcN80626 )
                IF JR_InstanceOf( jvcN80626, "Exception" )
                l_e := jvcN80626
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"prefetch", l_e )
                ELSE
                    Break( jvcN80626 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD realize_0() CLASS PlayerComposite
   LOCAL jvcN80777, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_player:realize_0()
        RECOVER USING jvcN80777
            IF ValType( jvcN80777 ) != "C"
                jvcN80777 := JR_Caught( jvcN80777 )
                IF JR_InstanceOf( jvcN80777, "Exception" )
                l_e := jvcN80777
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"realize", l_e )
                ELSE
                    Break( jvcN80777 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getState_0() CLASS PlayerComposite
        RETURN Self:f_player:getState_0()

    
METHOD setLoopCount_1(l_count) CLASS PlayerComposite
        Self:f_player:setLoopCount_1( l_count )
    RETURN NIL

    
METHOD setMediaTime_1(l_now) CLASS PlayerComposite
   LOCAL jvrv, jvx := "", jvcN81054, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_player:setMediaTime_1( l_now )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN81054
            IF ValType( jvcN81054 ) != "C"
                jvcN81054 := JR_Caught( jvcN81054 )
                IF JR_InstanceOf( jvcN81054, "Exception" )
                l_e := jvcN81054
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setMediaTime", l_e )
            RETURN JR_I32( - ( 1 ) )
                ELSE
                    Break( jvcN81054 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD start_0() CLASS PlayerComposite
   LOCAL jvcN81300, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF Self:f_timeElapsedHelper:isTime_1( Self:f_gameTickTimeDelayHelper:f_startTime )
                Self:f_player:start_0()
            ENDIF
        RECOVER USING jvcN81300
            IF ValType( jvcN81300 ) != "C"
                jvcN81300 := JR_Caught( jvcN81300 )
                IF JR_InstanceOf( jvcN81300, "Exception" )
                l_e := jvcN81300
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_START_METHOD_NAME, l_e )
                ELSE
                    Break( jvcN81300 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD stop_0() CLASS PlayerComposite
   LOCAL jvcN81522, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_player:stop_0()
        RECOVER USING jvcN81522
            IF ValType( jvcN81522 ) != "C"
                jvcN81522 := JR_Caught( jvcN81522 )
                IF JR_InstanceOf( jvcN81522, "Exception" )
                l_e := jvcN81522
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"stop", l_e )
                ELSE
                    Break( jvcN81522 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getControl_1(l_controlType) CLASS PlayerComposite
        RETURN Self:f_player:getControl_1( l_controlType )

    
METHOD getControls_0() CLASS PlayerComposite
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD setVolume_2(l_leftVolume, l_rightVolume) CLASS PlayerComposite
   LOCAL l_controllable2
        l_controllable2 := (Self:f_player)
        l_controllable2:setVolume_2( l_leftVolume, l_rightVolume )
    RETURN NIL

    
METHOD getPlayerP_0() CLASS PlayerComposite
        RETURN Self:f_player



