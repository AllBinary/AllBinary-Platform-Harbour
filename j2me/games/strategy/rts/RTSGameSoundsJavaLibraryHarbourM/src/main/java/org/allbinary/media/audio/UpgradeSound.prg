// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS UpgradeSound INHERIT CompositeSound
   METHOD initFields_UpgradeSound()
   METHOD jinit_UpgradeSound_0()
ENDCLASS

CREATE CLASS UpgradeSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UpgradeSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpgradeSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpgradeSound_jstatics
    ::f_soundInterface := UpgradeSound():jinit_UpgradeSound_0()
   RETURN Self

METHOD initFields_UpgradeSound() CLASS UpgradeSound
   UpgradeSound_jcls()
   RETURN Self

    
METHOD jinit_UpgradeSound_0() CLASS UpgradeSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/upgrade.wav" )
        ::initFields_UpgradeSound()
   RETURN Self

    
METHOD getInstance_0() CLASS UpgradeSound_jstatics
        RETURN UpgradeSound_jcls():f_soundInterface



