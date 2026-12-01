// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS DowngradeSound INHERIT CompositeSound
   METHOD initFields_DowngradeSound()
   METHOD jinit_DowngradeSound_0()
ENDCLASS

CREATE CLASS DowngradeSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DowngradeSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DowngradeSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DowngradeSound_jstatics
    ::f_soundInterface := DowngradeSound():jinit_DowngradeSound_0()
   RETURN Self

METHOD initFields_DowngradeSound() CLASS DowngradeSound
   DowngradeSound_jcls()
   RETURN Self

    
METHOD jinit_DowngradeSound_0() CLASS DowngradeSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/downgrade.wav" )
        ::initFields_DowngradeSound()
   RETURN Self

    
METHOD getInstance_0() CLASS DowngradeSound_jstatics
        RETURN DowngradeSound_jcls():f_soundInterface



