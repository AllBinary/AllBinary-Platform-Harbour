// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS FireworksSound INHERIT CompositeSound
   METHOD initFields_FireworksSound()
   METHOD jinit_FireworksSound_0()
ENDCLASS

CREATE CLASS FireworksSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FireworksSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FireworksSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FireworksSound_jstatics
    ::f_soundInterface := FireworksSound():jinit_FireworksSound_0()
   RETURN Self

METHOD initFields_FireworksSound() CLASS FireworksSound
   FireworksSound_jcls()
   RETURN Self

    
METHOD jinit_FireworksSound_0() CLASS FireworksSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/fireworks.wav" )
        ::initFields_FireworksSound()
   RETURN Self

    
METHOD getInstance_0() CLASS FireworksSound_jstatics
        RETURN FireworksSound_jcls():f_soundInterface



