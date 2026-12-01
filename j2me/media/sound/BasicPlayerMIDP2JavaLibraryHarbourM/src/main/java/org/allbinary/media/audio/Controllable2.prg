// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS Controllable2 INHERIT JObject
   METHOD jinit_Controllable2_0()
   METHOD setVolume_2(l_leftVolume, l_rightVolume)
ENDCLASS

CREATE CLASS Controllable2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Controllable2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Controllable2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Controllable2_jstatics
   RETURN Self

METHOD jinit_Controllable2_0() CLASS Controllable2
   RETURN Self

    
METHOD setVolume_2(l_leftVolume, l_rightVolume) CLASS Controllable2
   Break( JR_AbstractMethod( "setVolume" ) )
   RETURN NIL



