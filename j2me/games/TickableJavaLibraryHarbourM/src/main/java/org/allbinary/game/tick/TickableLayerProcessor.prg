// Generated Code Do Not Modify
// package org.allbinary.game.tick
#include "hbclass.ch"

CREATE CLASS TickableLayerProcessor INHERIT LayerProcessor
   METHOD initFields_TickableLayerProcessor()
   METHOD jinit_TickableLayerProcessor_0()
   METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index)
   METHOD isProcessorLayer_1(l_layerInterface)
ENDCLASS

CREATE CLASS TickableLayerProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TickableLayerProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TickableLayerProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TickableLayerProcessor_jstatics
   RETURN Self

METHOD initFields_TickableLayerProcessor() CLASS TickableLayerProcessor
   TickableLayerProcessor_jcls()
   RETURN Self

    
METHOD jinit_TickableLayerProcessor_0() CLASS TickableLayerProcessor
        ::LayerProcessor:jinit_LayerProcessor_1( TickableLayerManager():jinit_TickableLayerManager_0() )
        ::initFields_TickableLayerProcessor()
   RETURN Self

    
METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) CLASS TickableLayerProcessor
   LOCAL l_tickableInterface
        l_tickableInterface := l_layerInterface
        l_tickableInterface:processTick_1( l_allBinaryLayerManager )
    RETURN NIL

    
METHOD isProcessorLayer_1(l_layerInterface) CLASS TickableLayerProcessor
        IF l_layerInterface:implmentsTickableInterface_0()
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



