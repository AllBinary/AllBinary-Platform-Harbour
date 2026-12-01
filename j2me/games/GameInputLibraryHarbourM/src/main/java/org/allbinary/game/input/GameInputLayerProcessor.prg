// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameInputLayerProcessor INHERIT LayerProcessor
   METHOD initFields_GameInputLayerProcessor()
   METHOD jinit_GameInputLayerProcessor_0()
   METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index)
   METHOD isProcessorLayer_1(l_layerInterface)
ENDCLASS

CREATE CLASS GameInputLayerProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameInputLayerProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputLayerProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputLayerProcessor_jstatics
   RETURN Self

METHOD initFields_GameInputLayerProcessor() CLASS GameInputLayerProcessor
   GameInputLayerProcessor_jcls()
   RETURN Self

    
METHOD jinit_GameInputLayerProcessor_0() CLASS GameInputLayerProcessor
        ::LayerProcessor:jinit_LayerProcessor_1( GameInputLayerManager():jinit_GameInputLayerManager_0() )
        ::initFields_GameInputLayerProcessor()
   RETURN Self

    
METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) CLASS GameInputLayerProcessor
   LOCAL l_gameInputInterface
        l_gameInputInterface := l_layerInterface
        l_gameInputInterface:processInput_1( l_allBinaryLayerManager )
    RETURN NIL

    
METHOD isProcessorLayer_1(l_layerInterface) CLASS GameInputLayerProcessor
        IF l_layerInterface:implmentsGameInputInterface_0()
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



