// Generated Code Do Not Modify
// package org.allbinary.game.tick
#include "hbclass.ch"

CREATE CLASS OptimizedTickableLayerProcessor INHERIT LayerProcessor
   MESSAGE initFields_OptimizedTickableLayerProcessor METHOD jm1()
   MESSAGE jinit_OptimizedTickableLayerProcessor_0 METHOD jm2()
   METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index)
   METHOD isProcessorLayer_1(l_layerInterface)
ENDCLASS

CREATE CLASS OptimizedTickableLayerProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OptimizedTickableLayerProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OptimizedTickableLayerProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OptimizedTickableLayerProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS OptimizedTickableLayerProcessor
   OptimizedTickableLayerProcessor_jcls()
   RETURN Self

    
METHOD jm2() CLASS OptimizedTickableLayerProcessor
        ::LayerProcessor:jinit_LayerProcessor_1( OptimizedTickableLayerManager():jinit_OptimizedTickableLayerManager_0() )
        ::initFields_OptimizedTickableLayerProcessor()
   RETURN Self

    
METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) CLASS OptimizedTickableLayerProcessor
   LOCAL l_tickableInterface
        l_tickableInterface := l_layerInterface
        l_tickableInterface:processTick_1( l_allBinaryLayerManager )
    RETURN NIL

    
METHOD isProcessorLayer_1(l_layerInterface) CLASS OptimizedTickableLayerProcessor
        IF l_layerInterface:implmentsTickableInterface_0()
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



