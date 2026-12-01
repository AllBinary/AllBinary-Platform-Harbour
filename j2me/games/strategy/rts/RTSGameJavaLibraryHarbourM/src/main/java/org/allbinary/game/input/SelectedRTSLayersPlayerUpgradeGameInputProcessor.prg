// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS SelectedRTSLayersPlayerUpgradeGa_c98ccc3802 INHERIT SelectedRTSLayersPlayerGameInputProcessor
   MESSAGE initFields_SelectedRTSLayersPlay_fa142bf8ae METHOD jm1()
   MESSAGE jinit_SelectedRTSLayersPlayerUpg_4d236bf759 METHOD jm2(l_selectedRTSLayersPlayerGameInput)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SelectedRTSLayersPlayerUpgradeGa_c98ccc3802_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectedRTSLayersPlayerUpgradeGa_c98ccc3802_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectedRTSLayersPlayerUpgradeGa_c98ccc3802_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectedRTSLayersPlayerUpgradeGa_c98ccc3802_jstatics
   RETURN Self

METHOD jm1() CLASS SelectedRTSLayersPlayerUpgradeGa_c98ccc3802
   SelectedRTSLayersPlayerUpgradeGa_c98ccc3802_jcls()
   RETURN Self

    
METHOD jm2(l_selectedRTSLayersPlayerGameInput) CLASS SelectedRTSLayersPlayerUpgradeGa_c98ccc3802
        ::SelectedRTSLayersPlayerGameInputProcessor:jinit_SelectedRTSLayersPlayerGam_d49f14a95b( l_selectedRTSLayersPlayerGameInput )
        ::initFields_SelectedRTSLayersPlay_fa142bf8ae()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SelectedRTSLayersPlayerUpgradeGa_c98ccc3802
        Self:f_selectedRTSLayersPlayerGameInput:upgrade_0()
    RETURN NIL



