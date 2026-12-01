// Generated Code Do Not Modify
// package org.allbinary.ai
#include "hbclass.ch"

CREATE CLASS ArtificialIntelligenceLayerManager INHERIT LayerManager
   MESSAGE initFields_ArtificialIntelligenc_5a8dde8046 METHOD jm1()
   MESSAGE jinit_ArtificialIntelligenceLayerManager_0 METHOD jm2()
ENDCLASS

CREATE CLASS ArtificialIntelligenceLayerManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ArtificialIntelligenceLayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ArtificialIntelligenceLayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ArtificialIntelligenceLayerManager_jstatics
   RETURN Self

METHOD jm1() CLASS ArtificialIntelligenceLayerManager
   ArtificialIntelligenceLayerManager_jcls()
   RETURN Self

    
METHOD jm2() CLASS ArtificialIntelligenceLayerManager
        ::LayerManager:jinit_LayerManager_1( LayerManagerNoDebug_jcls():getInstance_0() )
        ::initFields_ArtificialIntelligenc_5a8dde8046()
   RETURN Self



