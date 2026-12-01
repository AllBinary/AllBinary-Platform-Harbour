// Generated Code Do Not Modify
// package org.allbinary.ag.weapon.media.audio
#include "hbclass.ch"

CREATE CLASS ExplosionBasicSound INHERIT CompositeSound
   METHOD initFields_ExplosionBasicSound()
   METHOD jinit_ExplosionBasicSound_0()
ENDCLASS

CREATE CLASS ExplosionBasicSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ExplosionBasicSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ExplosionBasicSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ExplosionBasicSound_jstatics
    ::f_soundInterface := ExplosionBasicSound():jinit_ExplosionBasicSound_0()
   RETURN Self

METHOD initFields_ExplosionBasicSound() CLASS ExplosionBasicSound
   ExplosionBasicSound_jcls()
   RETURN Self

    
METHOD jinit_ExplosionBasicSound_0() CLASS ExplosionBasicSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/explosion.wav" )
        ::initFields_ExplosionBasicSound()
   RETURN Self

    
METHOD getInstance_0() CLASS ExplosionBasicSound_jstatics
        RETURN ExplosionBasicSound_jcls():f_soundInterface



