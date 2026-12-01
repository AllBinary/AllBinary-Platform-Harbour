// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS OptimizedGameInputLayerProcessor_30c71ddd7e INHERIT LayerProcessor
   MESSAGE initFields_OptimizedGameInputLay_5cf590232a METHOD jm1()
   MESSAGE jinit_OptimizedGameInputLayerPro_4c132fb894 METHOD jm2()
   METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index)
   METHOD isProcessorLayer_1(l_layerInterface)
ENDCLASS

CREATE CLASS OptimizedGameInputLayerProcessor_30c71ddd7e_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OptimizedGameInputLayerProcessor_30c71ddd7e_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OptimizedGameInputLayerProcessor_30c71ddd7e_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OptimizedGameInputLayerProcessor_30c71ddd7e_jstatics
   RETURN Self

METHOD jm1() CLASS OptimizedGameInputLayerProcessor_30c71ddd7e
   OptimizedGameInputLayerProcessor_30c71ddd7e_jcls()
   RETURN Self

    
METHOD jm2() CLASS OptimizedGameInputLayerProcessor_30c71ddd7e
        ::LayerProcessor:jinit_LayerProcessor_1( OptimizedGameInputLayerManager():jinit_OptimizedGameInputLayerManager_0() )
        ::initFields_OptimizedGameInputLay_5cf590232a()
   RETURN Self

    
METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) CLASS OptimizedGameInputLayerProcessor_30c71ddd7e
   LOCAL l_gameInputInterface
        l_gameInputInterface := l_layerInterface
        l_gameInputInterface:processInput_1( l_allBinaryLayerManager )
    RETURN NIL

    
METHOD isProcessorLayer_1(l_layerInterface) CLASS OptimizedGameInputLayerProcessor_30c71ddd7e
        IF l_layerInterface:implmentsGameInputInterface_0()
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



