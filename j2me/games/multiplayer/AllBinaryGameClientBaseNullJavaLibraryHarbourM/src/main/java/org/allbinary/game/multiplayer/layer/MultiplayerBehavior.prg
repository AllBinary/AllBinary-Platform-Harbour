// Generated Code Do Not Modify
// package org.allbinary.game.multiplayer.layer
#include "hbclass.ch"

CREATE CLASS MultiplayerBehavior INHERIT JObject
   METHOD initFields_MultiplayerBehavior()
   METHOD jinit_MultiplayerBehavior_1(l_username)
   METHOD startTick_0()
   METHOD endTick_0()
   METHOD getApproximateElapsed_0()
ENDCLASS

CREATE CLASS MultiplayerBehavior_jstatics
   VAR f_NULL_MULTIPLAYER_BEHAVIOR
   METHOD jclinit()
ENDCLASS

FUNCTION MultiplayerBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultiplayerBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultiplayerBehavior_jstatics
    ::f_NULL_MULTIPLAYER_BEHAVIOR := MultiplayerBehavior():jinit_MultiplayerBehavior_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
   RETURN Self

METHOD initFields_MultiplayerBehavior() CLASS MultiplayerBehavior
   MultiplayerBehavior_jcls()
   RETURN Self

    
METHOD jinit_MultiplayerBehavior_1(l_username) CLASS MultiplayerBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_MultiplayerBehavior()
   RETURN Self

    
METHOD startTick_0() CLASS MultiplayerBehavior
    RETURN NIL

    
METHOD endTick_0() CLASS MultiplayerBehavior
    RETURN NIL

    
METHOD getApproximateElapsed_0() CLASS MultiplayerBehavior
        RETURN 0



