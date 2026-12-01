// Generated Code Do Not Modify
// package org.allbinary.ai
#include "hbclass.ch"

CREATE CLASS OptimizedArtificialIntelligenceLayerManager INHERIT LayerManager
   MESSAGE initFields_OptimizedArtificialIn_2d3a342a0b METHOD jm1()
   MESSAGE jinit_OptimizedArtificialIntelli_10bfac90e3 METHOD jm2()
ENDCLASS

CREATE CLASS OptimizedArtificialIntelligenceLayerManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OptimizedArtificialIntelligenceLayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OptimizedArtificialIntelligenceLayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OptimizedArtificialIntelligenceLayerManager_jstatics
   RETURN Self

METHOD jm1() CLASS OptimizedArtificialIntelligenceLayerManager
   OptimizedArtificialIntelligenceLayerManager_jcls()
   RETURN Self

    
METHOD jm2() CLASS OptimizedArtificialIntelligenceLayerManager
        ::LayerManager:jinit_LayerManager_1( LayerManagerNoDebug_jcls():getInstance_0() )
        ::initFields_OptimizedArtificialIn_2d3a342a0b()
   RETURN Self



