// Generated Code Do Not Modify
// package org.allbinary.game.tick
#include "hbclass.ch"

CREATE CLASS TickableLayerManager INHERIT LayerManager
   METHOD initFields_TickableLayerManager()
   METHOD jinit_TickableLayerManager_0()
ENDCLASS

CREATE CLASS TickableLayerManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TickableLayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TickableLayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TickableLayerManager_jstatics
   RETURN Self

METHOD initFields_TickableLayerManager() CLASS TickableLayerManager
   TickableLayerManager_jcls()
   RETURN Self

    
METHOD jinit_TickableLayerManager_0() CLASS TickableLayerManager
        ::LayerManager:jinit_LayerManager_1( LayerManagerNoDebug_jcls():getInstance_0() )
        ::initFields_TickableLayerManager()
   RETURN Self



