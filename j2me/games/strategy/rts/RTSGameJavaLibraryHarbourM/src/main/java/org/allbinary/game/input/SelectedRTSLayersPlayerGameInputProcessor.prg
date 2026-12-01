// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS SelectedRTSLayersPlayerGameInputProcessor INHERIT GameInputProcessor
   VAR f_selectedRTSLayersPlayerGameInput
   MESSAGE initFields_SelectedRTSLayersPlay_6b006c3682 METHOD jm1()
   MESSAGE jinit_SelectedRTSLayersPlayerGam_d49f14a95b METHOD jm2(l_selectedRTSLayersPlayerGameInput)
ENDCLASS

CREATE CLASS SelectedRTSLayersPlayerGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectedRTSLayersPlayerGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectedRTSLayersPlayerGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectedRTSLayersPlayerGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SelectedRTSLayersPlayerGameInputProcessor
   SelectedRTSLayersPlayerGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_selectedRTSLayersPlayerGameInput) CLASS SelectedRTSLayersPlayerGameInputProcessor
   ::GameInputProcessor:jinit_GameInputProcessor_0()
   ::initFields_SelectedRTSLayersPlay_6b006c3682()
        Self:f_selectedRTSLayersPlayerGameInput := l_selectedRTSLayersPlayerGameInput
   RETURN Self



