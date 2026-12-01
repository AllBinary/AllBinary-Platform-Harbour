// Generated Code Do Not Modify
// package org.allbinary.ai
#include "hbclass.ch"

CREATE CLASS OptimizedArtificialIntelligenceL_7ae8d0b4a3 INHERIT LayerProcessor
   MESSAGE initFields_OptimizedArtificialIn_95cbfa0677 METHOD jm1()
   MESSAGE jinit_OptimizedArtificialIntelli_61a63008cf METHOD jm2()
   METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index)
   METHOD isProcessorLayer_1(l_layerInterface)
ENDCLASS

CREATE CLASS OptimizedArtificialIntelligenceL_7ae8d0b4a3_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OptimizedArtificialIntelligenceL_7ae8d0b4a3_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OptimizedArtificialIntelligenceL_7ae8d0b4a3_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OptimizedArtificialIntelligenceL_7ae8d0b4a3_jstatics
   RETURN Self

METHOD jm1() CLASS OptimizedArtificialIntelligenceL_7ae8d0b4a3
   OptimizedArtificialIntelligenceL_7ae8d0b4a3_jcls()
   RETURN Self

    
METHOD jm2() CLASS OptimizedArtificialIntelligenceL_7ae8d0b4a3
        ::LayerProcessor:jinit_LayerProcessor_1( OptimizedArtificialIntelligenceLayerManager():jinit_OptimizedArtificialIntelli_10bfac90e3() )
        ::initFields_OptimizedArtificialIn_95cbfa0677()
   RETURN Self

    
METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) CLASS OptimizedArtificialIntelligenceL_7ae8d0b4a3
   LOCAL l_artificialIntelligenceCompositeInterface
        l_artificialIntelligenceCompositeInterface := l_layerInterface
        l_artificialIntelligenceCompositeInterface:getArtificialIntelligenceInterface_0():processAI_1( l_allBinaryLayerManager )
    RETURN NIL

    
METHOD isProcessorLayer_1(l_layerInterface) CLASS OptimizedArtificialIntelligenceL_7ae8d0b4a3
        IF l_layerInterface:implmentsArtificialIntelligenceC_16872615ec()
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



