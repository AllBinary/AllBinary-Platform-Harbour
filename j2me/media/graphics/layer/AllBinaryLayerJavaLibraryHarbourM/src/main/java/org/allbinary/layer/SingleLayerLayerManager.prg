// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS SingleLayerLayerManager INHERIT LayerManager
   METHOD initFields_SingleLayerLayerManager()
   METHOD jinit_SingleLayerLayerManager_0()
ENDCLASS

CREATE CLASS SingleLayerLayerManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SingleLayerLayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SingleLayerLayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SingleLayerLayerManager_jstatics
   RETURN Self

METHOD initFields_SingleLayerLayerManager() CLASS SingleLayerLayerManager
   SingleLayerLayerManager_jcls()
   RETURN Self

    
METHOD jinit_SingleLayerLayerManager_0() CLASS SingleLayerLayerManager
        ::LayerManager:jinit_LayerManager_1( LayerManagerNoDebug_jcls():getInstance_0() )
        ::initFields_SingleLayerLayerManager()
   RETURN Self



