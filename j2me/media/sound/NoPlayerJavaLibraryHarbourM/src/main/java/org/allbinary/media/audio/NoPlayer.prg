// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS NoPlayer INHERIT BasicPlayer
   METHOD initFields_NoPlayer()
   METHOD jinit_NoPlayer_0()
   METHOD close_0()
   METHOD getContentType_0()
   METHOD getControl_1(l_controlType)
   METHOD getControls_0()
ENDCLASS

CREATE CLASS NoPlayer_jstatics
   VAR f_NO_PLAYER
   METHOD jclinit()
ENDCLASS

FUNCTION NoPlayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoPlayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoPlayer_jstatics
    ::f_NO_PLAYER := NoPlayer():jinit_NoPlayer_0()
   RETURN Self

METHOD initFields_NoPlayer() CLASS NoPlayer
   NoPlayer_jcls()
   RETURN Self

    
METHOD jinit_NoPlayer_0() CLASS NoPlayer
   ::BasicPlayer:jinit_BasicPlayer_0()
   ::initFields_NoPlayer()
   RETURN Self

    
METHOD close_0() CLASS NoPlayer
    RETURN NIL

    
METHOD getContentType_0() CLASS NoPlayer
        RETURN StringUtil_jcls():getInstance_0():f_NULL_STRING

    
METHOD getControl_1(l_controlType) CLASS NoPlayer
        RETURN NullControl():jinit_NullControl_0()

    
METHOD getControls_0() CLASS NoPlayer
        RETURN JR_NewArray( 0, NIL )



