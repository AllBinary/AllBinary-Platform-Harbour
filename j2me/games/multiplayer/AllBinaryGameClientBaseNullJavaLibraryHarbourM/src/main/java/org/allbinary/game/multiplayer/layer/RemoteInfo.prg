// Generated Code Do Not Modify
// package org.allbinary.game.multiplayer.layer
#include "hbclass.ch"

CREATE CLASS RemoteInfo INHERIT JObject
   METHOD initFields_RemoteInfo()
   METHOD jinit_RemoteInfo_4(l_username, l_actorSessionId, l_playerInputId, l_id)
ENDCLASS

CREATE CLASS RemoteInfo_jstatics
   VAR f_NEW_PLAYER_ID INIT 0
   VAR f_REMOTE_INFO
   METHOD jclinit()
ENDCLASS

FUNCTION RemoteInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoteInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoteInfo_jstatics
    ::f_REMOTE_INFO := RemoteInfo():jinit_RemoteInfo_4( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ), RemoteInfo_jcls():f_NEW_PLAYER_ID )
   RETURN Self

METHOD initFields_RemoteInfo() CLASS RemoteInfo
   RemoteInfo_jcls()
   RETURN Self

    
METHOD jinit_RemoteInfo_4(l_username, l_actorSessionId, l_playerInputId, l_id) CLASS RemoteInfo
   ::JObject:jinit_JObject_0()
   ::initFields_RemoteInfo()
   RETURN Self



