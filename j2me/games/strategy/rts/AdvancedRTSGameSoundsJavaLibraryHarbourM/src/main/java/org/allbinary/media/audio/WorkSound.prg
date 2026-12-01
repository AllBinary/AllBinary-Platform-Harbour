// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS WorkSound INHERIT CompositeSound
   METHOD initFields_WorkSound()
   METHOD jinit_WorkSound_0()
ENDCLASS

CREATE CLASS WorkSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION WorkSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkSound_jstatics
    ::f_soundInterface := WorkSound():jinit_WorkSound_0()
   RETURN Self

METHOD initFields_WorkSound() CLASS WorkSound
   WorkSound_jcls()
   RETURN Self

    
METHOD jinit_WorkSound_0() CLASS WorkSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/work.wav" )
        ::initFields_WorkSound()
   RETURN Self

    
METHOD getInstance_0() CLASS WorkSound_jstatics
        RETURN WorkSound_jcls():f_soundInterface



