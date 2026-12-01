// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS SelectedRTSLayersPlayerDowngrade_abfe44671b INHERIT SelectedRTSLayersPlayerGameInputProcessor
   MESSAGE initFields_SelectedRTSLayersPlay_d82cb6acc7 METHOD jm1()
   MESSAGE jinit_SelectedRTSLayersPlayerDow_d61ada4ef2 METHOD jm2(l_selectedRTSLayersPlayerGameInput)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SelectedRTSLayersPlayerDowngrade_abfe44671b_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectedRTSLayersPlayerDowngrade_abfe44671b_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectedRTSLayersPlayerDowngrade_abfe44671b_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectedRTSLayersPlayerDowngrade_abfe44671b_jstatics
   RETURN Self

METHOD jm1() CLASS SelectedRTSLayersPlayerDowngrade_abfe44671b
   SelectedRTSLayersPlayerDowngrade_abfe44671b_jcls()
   RETURN Self

    
METHOD jm2(l_selectedRTSLayersPlayerGameInput) CLASS SelectedRTSLayersPlayerDowngrade_abfe44671b
        ::SelectedRTSLayersPlayerGameInputProcessor:jinit_SelectedRTSLayersPlayerGam_d49f14a95b( l_selectedRTSLayersPlayerGameInput )
        ::initFields_SelectedRTSLayersPlay_d82cb6acc7()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SelectedRTSLayersPlayerDowngrade_abfe44671b
        Self:f_selectedRTSLayersPlayerGameInput:downgrade_0()
    RETURN NIL



