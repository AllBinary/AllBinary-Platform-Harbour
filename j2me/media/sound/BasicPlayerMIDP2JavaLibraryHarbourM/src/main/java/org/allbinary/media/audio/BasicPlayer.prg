// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS BasicPlayer INHERIT JObject
   VAR f_listenersList
   VAR f_timeBase
   VAR f_stateP INIT 0
   VAR f_loopCountP INIT 0
   METHOD initFields_BasicPlayer()
   METHOD jifaces()
   METHOD jinit_BasicPlayer_0()
   METHOD getContentType_0()
   METHOD getControl_1(l_controlType)
   METHOD getControls_0()
   METHOD close_0()
   METHOD addPlayerListener_1(l_playerListener)
   METHOD removePlayerListener_1(l_playerListener)
   METHOD getState_0()
   METHOD setState_1(l_state)
   METHOD getDuration_0()
   METHOD getMediaTime_0()
   METHOD getTimeBase_0()
   METHOD setTimeBase_1(l_timeBase)
   METHOD deallocate_0()
   METHOD prefetch_0()
   METHOD realize_0()
   METHOD setLoopCount_1(l_count)
   METHOD getLoopCount_0()
   METHOD setMediaTime_1(l_now)
   METHOD start_0()
   METHOD stop_0()
   METHOD setVolume_2(l_leftVolume, l_rightVolume)
ENDCLASS

CREATE CLASS BasicPlayer_jstatics
   VAR f_CONTROL_TYPE INIT e"ToneControl"
   METHOD jclinit()
ENDCLASS

FUNCTION BasicPlayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicPlayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicPlayer_jstatics
   RETURN Self

METHOD initFields_BasicPlayer() CLASS BasicPlayer
   BasicPlayer_jcls()
    ::f_listenersList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jifaces() CLASS BasicPlayer
   RETURN " Player TimeBaseInterface Controllable2 " + ::JObject:jifaces()

    
METHOD jinit_BasicPlayer_0() CLASS BasicPlayer
   ::JObject:jinit_JObject_0()
   ::initFields_BasicPlayer()
        ::setLoopCount_1( 0 )
        ::setState_1( Player_jcls():f_UNREALIZED )
   RETURN Self

    
METHOD getContentType_0() CLASS BasicPlayer
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD getControl_1(l_controlType) CLASS BasicPlayer
        RETURN NullControl():jinit_NullControl_0()

    
METHOD getControls_0() CLASS BasicPlayer
        RETURN JR_NewArray( 0, NIL )

    
METHOD close_0() CLASS BasicPlayer
    RETURN NIL

    
METHOD addPlayerListener_1(l_playerListener) CLASS BasicPlayer
        IF ( ! Self:f_listenersList:contains_1( l_playerListener ) )
            Self:f_listenersList:add_1( l_playerListener )
        ENDIF
    RETURN NIL

    
METHOD removePlayerListener_1(l_playerListener) CLASS BasicPlayer
        Self:f_listenersList:remove_1( l_playerListener )
    RETURN NIL

    
METHOD getState_0() CLASS BasicPlayer
        RETURN Self:f_stateP

    
METHOD setState_1(l_state) CLASS BasicPlayer
        Self:f_stateP := l_state
    RETURN NIL

    
METHOD getDuration_0() CLASS BasicPlayer
        RETURN 0

    
METHOD getMediaTime_0() CLASS BasicPlayer
        RETURN 0

    
METHOD getTimeBase_0() CLASS BasicPlayer
        RETURN Self:f_timeBase

    
METHOD setTimeBase_1(l_timeBase) CLASS BasicPlayer
        Self:f_timeBase := l_timeBase
    RETURN NIL

    
METHOD deallocate_0() CLASS BasicPlayer
    RETURN NIL

    
METHOD prefetch_0() CLASS BasicPlayer
    RETURN NIL

    
METHOD realize_0() CLASS BasicPlayer
    RETURN NIL

    
METHOD setLoopCount_1(l_count) CLASS BasicPlayer
        Self:f_loopCountP := l_count
    RETURN NIL

    
METHOD getLoopCount_0() CLASS BasicPlayer
        RETURN Self:f_loopCountP

    
METHOD setMediaTime_1(l_now) CLASS BasicPlayer
        RETURN 0

    
METHOD start_0() CLASS BasicPlayer
        ::setState_1( Player_jcls():f_STARTED )
    RETURN NIL

    
METHOD stop_0() CLASS BasicPlayer
        ::setState_1( Player_jcls():f_PREFETCHED )
    RETURN NIL

    
METHOD setVolume_2(l_leftVolume, l_rightVolume) CLASS BasicPlayer
    RETURN NIL



