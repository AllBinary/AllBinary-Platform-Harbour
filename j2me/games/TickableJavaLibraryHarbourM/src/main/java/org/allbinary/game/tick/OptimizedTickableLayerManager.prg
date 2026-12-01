// Generated Code Do Not Modify
// package org.allbinary.game.tick
#include "hbclass.ch"

CREATE CLASS OptimizedTickableLayerManager INHERIT LayerManager
   MESSAGE initFields_OptimizedTickableLayerManager METHOD jm1()
   MESSAGE jinit_OptimizedTickableLayerManager_0 METHOD jm2()
ENDCLASS

CREATE CLASS OptimizedTickableLayerManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OptimizedTickableLayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OptimizedTickableLayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OptimizedTickableLayerManager_jstatics
   RETURN Self

METHOD jm1() CLASS OptimizedTickableLayerManager
   OptimizedTickableLayerManager_jcls()
   RETURN Self

    
METHOD jm2() CLASS OptimizedTickableLayerManager
        ::LayerManager:jinit_LayerManager_1( LayerManagerNoDebug_jcls():getInstance_0() )
        ::initFields_OptimizedTickableLayerManager()
   RETURN Self



