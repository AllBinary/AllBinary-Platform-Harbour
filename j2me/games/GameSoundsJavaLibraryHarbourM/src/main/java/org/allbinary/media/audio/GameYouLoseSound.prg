// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS GameYouLoseSound INHERIT CompositeSound
   METHOD initFields_GameYouLoseSound()
   METHOD jinit_GameYouLoseSound_0()
ENDCLASS

CREATE CLASS GameYouLoseSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameYouLoseSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameYouLoseSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameYouLoseSound_jstatics
    ::f_soundInterface := GameYouLoseSound():jinit_GameYouLoseSound_0()
   RETURN Self

METHOD initFields_GameYouLoseSound() CLASS GameYouLoseSound
   GameYouLoseSound_jcls()
   RETURN Self

    
METHOD jinit_GameYouLoseSound_0() CLASS GameYouLoseSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/youlose.wav" )
        ::initFields_GameYouLoseSound()
   RETURN Self

    
METHOD getInstance_0() CLASS GameYouLoseSound_jstatics
        RETURN GameYouLoseSound_jcls():f_soundInterface



