// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS GameYouWinSound INHERIT CompositeSound
   METHOD initFields_GameYouWinSound()
   METHOD jinit_GameYouWinSound_0()
ENDCLASS

CREATE CLASS GameYouWinSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameYouWinSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameYouWinSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameYouWinSound_jstatics
    ::f_soundInterface := GameYouWinSound():jinit_GameYouWinSound_0()
   RETURN Self

METHOD initFields_GameYouWinSound() CLASS GameYouWinSound
   GameYouWinSound_jcls()
   RETURN Self

    
METHOD jinit_GameYouWinSound_0() CLASS GameYouWinSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/youwin.wav" )
        ::initFields_GameYouWinSound()
   RETURN Self

    
METHOD getInstance_0() CLASS GameYouWinSound_jstatics
        RETURN GameYouWinSound_jcls():f_soundInterface



