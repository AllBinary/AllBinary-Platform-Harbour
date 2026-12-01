// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS PlayerStateUtil INHERIT JObject
   VAR f_commonStrings
   VAR f_UNREALIZED
   VAR f_REALIZED
   VAR f_PREFETCHED
   VAR f_STARTED
   VAR f_CLOSED
   METHOD initFields_PlayerStateUtil()
   METHOD jinit_PlayerStateUtil_0()
   METHOD convert_1(l_state)
ENDCLASS

CREATE CLASS PlayerStateUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PlayerStateUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlayerStateUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlayerStateUtil_jstatics
    ::f_instance := PlayerStateUtil():jinit_PlayerStateUtil_0()
   RETURN Self

METHOD initFields_PlayerStateUtil() CLASS PlayerStateUtil
   PlayerStateUtil_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_UNREALIZED := e"UNREALIZED"
    ::f_REALIZED := e"REALIZED"
    ::f_PREFETCHED := e"PREFETCHED"
    ::f_STARTED := e"STARTED"
    ::f_CLOSED := e"CLOSED"
   RETURN Self

METHOD jinit_PlayerStateUtil_0() CLASS PlayerStateUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PlayerStateUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS PlayerStateUtil_jstatics
        RETURN PlayerStateUtil_jcls():f_instance

    
METHOD convert_1(l_state) CLASS PlayerStateUtil
        IF ( JR_Eq( l_state, Player_jcls():f_UNREALIZED ) )
            RETURN Self:f_UNREALIZED
        ELSEIF ( JR_Eq( l_state, Player_jcls():f_REALIZED ) )
            RETURN Self:f_REALIZED
        ELSEIF ( JR_Eq( l_state, Player_jcls():f_PREFETCHED ) )
            RETURN Self:f_PREFETCHED
        ELSEIF ( JR_Eq( l_state, Player_jcls():f_STARTED ) )
            RETURN Self:f_STARTED
        ELSEIF ( JR_Eq( l_state, Player_jcls():f_CLOSED ) )
            RETURN Self:f_CLOSED
        ENDIF
        RETURN Self:f_commonStrings:f_UNKNOWN



