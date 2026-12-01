// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS NullRTSLayer INHERIT NullPathFindingLayer
   METHOD initFields_NullRTSLayer()
   METHOD jifaces()
   METHOD jinit_NullRTSLayer_0()
   METHOD getName_0()
   METHOD processInput_1(l_layerManager)
   METHOD initInputProcessors_0()
   METHOD getGameNotificationHud_0()
   METHOD getCurrentScrollSelectionForm_0()
   METHOD setCurrentScrollSelectionForm_1(l_currentScrollSelectionForm)
   METHOD getBuildingScrollSelectionForm_0()
   METHOD getPlayerGameInput_0()
   METHOD onEvent_1(l_eventObject)
   METHOD onDestroyed_1(l_destroyedEvent)
   METHOD processTick_1(l_allBinaryLayerManager)
   METHOD getCapital_0()
   METHOD getRTSFormInput_0()
   METHOD add_1(l_sound)
   METHOD getPlayerOwnedRTSLayers_0()
   METHOD implmentsArtificialIntelligenceC_16872615ec()
ENDCLASS

CREATE CLASS NullRTSLayer_jstatics
   VAR f_NULL_RTS_LAYER
   METHOD jclinit()
ENDCLASS

FUNCTION NullRTSLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullRTSLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullRTSLayer_jstatics
    ::f_NULL_RTS_LAYER := NullRTSLayer():jinit_NullRTSLayer_0()
   RETURN Self

METHOD initFields_NullRTSLayer() CLASS NullRTSLayer
   NullRTSLayer_jcls()
   RETURN Self

METHOD jifaces() CLASS NullRTSLayer
   RETURN " RTSPlayerLayerInterface " + ::NullPathFindingLayer:jifaces()

METHOD jinit_NullRTSLayer_0() CLASS NullRTSLayer
   ::NullPathFindingLayer:jinit_NullPathFindingLayer_0()
   ::initFields_NullRTSLayer()
   RETURN Self

    
METHOD getName_0() CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD processInput_1(l_layerManager) CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD initInputProcessors_0() CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getGameNotificationHud_0() CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getCurrentScrollSelectionForm_0() CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD setCurrentScrollSelectionForm_1(l_currentScrollSelectionForm) CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getBuildingScrollSelectionForm_0() CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getPlayerGameInput_0() CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD onEvent_1(l_eventObject) CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD onDestroyed_1(l_destroyedEvent) CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getCapital_0() CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getRTSFormInput_0() CLASS NullRTSLayer
        RETURN NullRTSFormInputFactory_jcls():getInstance_0()

    
METHOD add_1(l_sound) CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getPlayerOwnedRTSLayers_0() CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD implmentsArtificialIntelligenceC_16872615ec() CLASS NullRTSLayer
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



