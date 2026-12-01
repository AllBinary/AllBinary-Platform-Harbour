// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS ErrorSound INHERIT CompositeSound
   METHOD initFields_ErrorSound()
   METHOD jinit_ErrorSound_0()
ENDCLASS

CREATE CLASS ErrorSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ErrorSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ErrorSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ErrorSound_jstatics
    ::f_soundInterface := ErrorSound():jinit_ErrorSound_0()
   RETURN Self

METHOD initFields_ErrorSound() CLASS ErrorSound
   ErrorSound_jcls()
   RETURN Self

    
METHOD jinit_ErrorSound_0() CLASS ErrorSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/error.wav" )
        ::initFields_ErrorSound()
   RETURN Self

    
METHOD getInstance_0() CLASS ErrorSound_jstatics
        RETURN ErrorSound_jcls():f_soundInterface



