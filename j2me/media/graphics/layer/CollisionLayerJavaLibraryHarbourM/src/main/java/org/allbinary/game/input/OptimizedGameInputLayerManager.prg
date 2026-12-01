// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS OptimizedGameInputLayerManager INHERIT LayerManager
   MESSAGE initFields_OptimizedGameInputLayerManager METHOD jm1()
   MESSAGE jinit_OptimizedGameInputLayerManager_0 METHOD jm2()
ENDCLASS

CREATE CLASS OptimizedGameInputLayerManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OptimizedGameInputLayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OptimizedGameInputLayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OptimizedGameInputLayerManager_jstatics
   RETURN Self

METHOD jm1() CLASS OptimizedGameInputLayerManager
   OptimizedGameInputLayerManager_jcls()
   RETURN Self

    
METHOD jm2() CLASS OptimizedGameInputLayerManager
        ::LayerManager:jinit_LayerManager_1( LayerManagerNoDebug_jcls():getInstance_0() )
        ::initFields_OptimizedGameInputLayerManager()
   RETURN Self



