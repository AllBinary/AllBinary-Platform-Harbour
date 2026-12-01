// Generated Code Do Not Modify
// package org.allbinary.ai
#include "hbclass.ch"

CREATE CLASS ArtificialIntelligenceLayerProcessor INHERIT LayerProcessor
   MESSAGE initFields_ArtificialIntelligenc_af6b3afaeb METHOD jm1()
   MESSAGE jinit_ArtificialIntelligenceLayerProcessor_0 METHOD jm2()
   METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index)
   METHOD isProcessorLayer_1(l_layerInterface)
ENDCLASS

CREATE CLASS ArtificialIntelligenceLayerProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ArtificialIntelligenceLayerProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArtificialIntelligenceLayerProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArtificialIntelligenceLayerProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS ArtificialIntelligenceLayerProcessor
   ArtificialIntelligenceLayerProcessor_jcls()
   RETURN Self

    
METHOD jm2() CLASS ArtificialIntelligenceLayerProcessor
        ::LayerProcessor:jinit_LayerProcessor_1( ArtificialIntelligenceLayerManager():jinit_ArtificialIntelligenceLayerManager_0() )
        ::initFields_ArtificialIntelligenc_af6b3afaeb()
   RETURN Self

    
METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) CLASS ArtificialIntelligenceLayerProcessor
   LOCAL l_artificialIntelligenceCompositeInterface
        l_artificialIntelligenceCompositeInterface := l_layerInterface
        l_artificialIntelligenceCompositeInterface:getArtificialIntelligenceInterface_0():processAI_1( l_allBinaryLayerManager )
    RETURN NIL

    
METHOD isProcessorLayer_1(l_layerInterface) CLASS ArtificialIntelligenceLayerProcessor
        IF l_layerInterface:implmentsArtificialIntelligenceC_16872615ec()
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



