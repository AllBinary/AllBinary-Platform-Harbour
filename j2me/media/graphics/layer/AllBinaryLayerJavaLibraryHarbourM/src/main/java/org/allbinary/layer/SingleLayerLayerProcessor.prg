// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS SingleLayerLayerProcessor INHERIT LayerProcessor
   METHOD initFields_SingleLayerLayerProcessor()
   METHOD jinit_SingleLayerLayerProcessor_0()
   METHOD process_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS SingleLayerLayerProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SingleLayerLayerProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SingleLayerLayerProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SingleLayerLayerProcessor_jstatics
   RETURN Self

METHOD initFields_SingleLayerLayerProcessor() CLASS SingleLayerLayerProcessor
   SingleLayerLayerProcessor_jcls()
   RETURN Self

    
METHOD jinit_SingleLayerLayerProcessor_0() CLASS SingleLayerLayerProcessor
        ::LayerProcessor:jinit_LayerProcessor_1( SingleLayerLayerManager():jinit_SingleLayerLayerManager_0() )
        ::initFields_SingleLayerLayerProcessor()
   RETURN Self

    
METHOD process_1(l_allBinaryLayerManager) CLASS SingleLayerLayerProcessor
   LOCAL l_layerManager
        l_layerManager := ::getLayerManager_0()
        ::processAt_3( l_allBinaryLayerManager, l_layerManager:getLayerAt_1( 0 ), 0 )
    RETURN NIL



