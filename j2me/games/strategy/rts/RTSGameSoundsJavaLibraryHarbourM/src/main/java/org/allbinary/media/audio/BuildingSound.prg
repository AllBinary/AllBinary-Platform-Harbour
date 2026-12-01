// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS BuildingSound INHERIT CompositeSound
   METHOD initFields_BuildingSound()
   METHOD jinit_BuildingSound_0()
ENDCLASS

CREATE CLASS BuildingSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BuildingSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BuildingSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BuildingSound_jstatics
    ::f_soundInterface := BuildingSound():jinit_BuildingSound_0()
   RETURN Self

METHOD initFields_BuildingSound() CLASS BuildingSound
   BuildingSound_jcls()
   RETURN Self

    
METHOD jinit_BuildingSound_0() CLASS BuildingSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/building.wav" )
        ::initFields_BuildingSound()
   RETURN Self

    
METHOD getInstance_0() CLASS BuildingSound_jstatics
        RETURN BuildingSound_jcls():f_soundInterface



