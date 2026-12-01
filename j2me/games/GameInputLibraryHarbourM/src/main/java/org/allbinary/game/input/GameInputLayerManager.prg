// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameInputLayerManager INHERIT LayerManager
   METHOD initFields_GameInputLayerManager()
   METHOD jinit_GameInputLayerManager_0()
ENDCLASS

CREATE CLASS GameInputLayerManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameInputLayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputLayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputLayerManager_jstatics
   RETURN Self

METHOD initFields_GameInputLayerManager() CLASS GameInputLayerManager
   GameInputLayerManager_jcls()
   RETURN Self

    
METHOD jinit_GameInputLayerManager_0() CLASS GameInputLayerManager
        ::LayerManager:jinit_LayerManager_1( LayerManagerNoDebug_jcls():getInstance_0() )
        ::initFields_GameInputLayerManager()
   RETURN Self



