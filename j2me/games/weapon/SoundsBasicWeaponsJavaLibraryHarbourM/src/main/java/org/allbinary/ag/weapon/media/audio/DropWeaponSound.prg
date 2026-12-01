// Generated Code Do Not Modify
// package org.allbinary.ag.weapon.media.audio
#include "hbclass.ch"

CREATE CLASS DropWeaponSound INHERIT CompositeSound
   METHOD initFields_DropWeaponSound()
   METHOD jinit_DropWeaponSound_0()
ENDCLASS

CREATE CLASS DropWeaponSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DropWeaponSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DropWeaponSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DropWeaponSound_jstatics
    ::f_soundInterface := DropWeaponSound():jinit_DropWeaponSound_0()
   RETURN Self

METHOD initFields_DropWeaponSound() CLASS DropWeaponSound
   DropWeaponSound_jcls()
   RETURN Self

    
METHOD jinit_DropWeaponSound_0() CLASS DropWeaponSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/mine.wav" )
        ::initFields_DropWeaponSound()
   RETURN Self

    
METHOD getInstance_0() CLASS DropWeaponSound_jstatics
        RETURN DropWeaponSound_jcls():f_soundInterface



