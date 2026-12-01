// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS GameBeginSound INHERIT CompositeSound
   METHOD initFields_GameBeginSound()
   METHOD jinit_GameBeginSound_0()
ENDCLASS

CREATE CLASS GameBeginSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameBeginSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameBeginSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameBeginSound_jstatics
    ::f_soundInterface := GameBeginSound():jinit_GameBeginSound_0()
   RETURN Self

METHOD initFields_GameBeginSound() CLASS GameBeginSound
   GameBeginSound_jcls()
   RETURN Self

    
METHOD jinit_GameBeginSound_0() CLASS GameBeginSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/begin.wav" )
        ::initFields_GameBeginSound()
   RETURN Self

    
METHOD getInstance_0() CLASS GameBeginSound_jstatics
        RETURN GameBeginSound_jcls():f_soundInterface



