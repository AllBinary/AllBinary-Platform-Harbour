// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS NoSound INHERIT Sound
   METHOD initFields_NoSound()
   METHOD jinit_NoSound_0()
ENDCLASS

CREATE CLASS NoSound_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoSound_jstatics
    ::f_instance := NoSound():jinit_NoSound_0()
   RETURN Self

METHOD initFields_NoSound() CLASS NoSound
   NoSound_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS NoSound_jstatics
        RETURN NoSound_jcls():f_instance

    
METHOD jinit_NoSound_0() CLASS NoSound
        ::Sound:jinit_Sound_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ::initFields_NoSound()
        ::setPlayerP_1( NoPlayer_jcls():f_NO_PLAYER )
   RETURN Self



