// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS SelectBuildingSound INHERIT CompositeSound
   METHOD initFields_SelectBuildingSound()
   METHOD jinit_SelectBuildingSound_0()
ENDCLASS

CREATE CLASS SelectBuildingSound_jstatics
   VAR f_soundInterface
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SelectBuildingSound_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectBuildingSound_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectBuildingSound_jstatics
    ::f_soundInterface := SelectBuildingSound():jinit_SelectBuildingSound_0()
   RETURN Self

METHOD initFields_SelectBuildingSound() CLASS SelectBuildingSound
   SelectBuildingSound_jcls()
   RETURN Self

    
METHOD jinit_SelectBuildingSound_0() CLASS SelectBuildingSound
        ::CompositeSound:jinit_CompositeSound_1( e"resource:/wav/select_building.wav" )
        ::initFields_SelectBuildingSound()
   RETURN Self

    
METHOD getInstance_0() CLASS SelectBuildingSound_jstatics
        RETURN SelectBuildingSound_jcls():f_soundInterface



