// Generated Code Do Not Modify
// package org.allbinary.game.collision.layer
#include "hbclass.ch"

CREATE CLASS CollidableInterfaceLayerManager INHERIT LayerManager
   MESSAGE initFields_CollidableInterfaceLayerManager METHOD jm1()
   MESSAGE jinit_CollidableInterfaceLayerManager_0 METHOD jm2()
ENDCLASS

CREATE CLASS CollidableInterfaceLayerManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableInterfaceLayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableInterfaceLayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableInterfaceLayerManager_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableInterfaceLayerManager
   CollidableInterfaceLayerManager_jcls()
   RETURN Self

    
METHOD jm2() CLASS CollidableInterfaceLayerManager
        ::LayerManager:jinit_LayerManager_1( LayerManagerNoDebug_jcls():getInstance_0() )
        ::initFields_CollidableInterfaceLayerManager()
   RETURN Self



