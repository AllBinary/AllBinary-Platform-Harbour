// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS AttackSound INHERIT CompositeSound
   METHOD initFields_AttackSound()
   METHOD jinit_AttackSound_0()
ENDCLASS

CREATE CLASS AttackSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AttackSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AttackSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AttackSound_jstatics
    ::f_soundInterface := AttackSound():jinit_AttackSound_0()
   RETURN Self

METHOD initFields_AttackSound() CLASS AttackSound
   AttackSound_jcls()
   RETURN Self

    
METHOD jinit_AttackSound_0() CLASS AttackSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/attack.wav" )
        ::initFields_AttackSound()
   RETURN Self

    
METHOD getInstance_0() CLASS AttackSound_jstatics
        RETURN AttackSound_jcls():f_soundInterface



