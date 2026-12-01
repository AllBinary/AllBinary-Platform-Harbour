// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS SelectSound INHERIT CompositeSound
   METHOD initFields_SelectSound()
   METHOD jinit_SelectSound_0()
ENDCLASS

CREATE CLASS SelectSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SelectSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectSound_jstatics
    ::f_soundInterface := SelectSound():jinit_SelectSound_0()
   RETURN Self

METHOD initFields_SelectSound() CLASS SelectSound
   SelectSound_jcls()
   RETURN Self

    
METHOD jinit_SelectSound_0() CLASS SelectSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/select.wav" )
        ::initFields_SelectSound()
   RETURN Self

    
METHOD getInstance_0() CLASS SelectSound_jstatics
        RETURN SelectSound_jcls():f_soundInterface



