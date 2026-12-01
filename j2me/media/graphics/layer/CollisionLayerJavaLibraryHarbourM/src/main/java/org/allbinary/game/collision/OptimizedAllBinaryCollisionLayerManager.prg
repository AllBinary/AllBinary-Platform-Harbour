// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS OptimizedAllBinaryCollisionLayerManager INHERIT LayerManager
   MESSAGE initFields_OptimizedAllBinaryCol_120e2f4ac2 METHOD jm1()
   MESSAGE jinit_OptimizedAllBinaryCollisio_f3c6dd6b5a METHOD jm2()
ENDCLASS

CREATE CLASS OptimizedAllBinaryCollisionLayerManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OptimizedAllBinaryCollisionLayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OptimizedAllBinaryCollisionLayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OptimizedAllBinaryCollisionLayerManager_jstatics
   RETURN Self

METHOD jm1() CLASS OptimizedAllBinaryCollisionLayerManager
   OptimizedAllBinaryCollisionLayerManager_jcls()
   RETURN Self

    
METHOD jm2() CLASS OptimizedAllBinaryCollisionLayerManager
        ::LayerManager:jinit_LayerManager_1( LayerManagerNoDebug_jcls():getInstance_0() )
        ::initFields_OptimizedAllBinaryCol_120e2f4ac2()
   RETURN Self



