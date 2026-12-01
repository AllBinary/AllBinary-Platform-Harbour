// Generated Code Do Not Modify
// package org.allbinary.game.collision.layer
#include "hbclass.ch"

CREATE CLASS CollidableInterfaceLayerProcessor INHERIT LayerProcessor
   MESSAGE initFields_CollidableInterfaceLayerProcessor METHOD jm1()
   MESSAGE jinit_CollidableInterfaceLayerProcessor_0 METHOD jm2()
   METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index)
   METHOD isProcessorLayer_1(l_layerInterface)
ENDCLASS

CREATE CLASS CollidableInterfaceLayerProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableInterfaceLayerProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableInterfaceLayerProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableInterfaceLayerProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableInterfaceLayerProcessor
   CollidableInterfaceLayerProcessor_jcls()
   RETURN Self

    
METHOD jm2() CLASS CollidableInterfaceLayerProcessor
        ::LayerProcessor:jinit_LayerProcessor_1( CollidableInterfaceLayerManager():jinit_CollidableInterfaceLayerManager_0() )
        ::initFields_CollidableInterfaceLayerProcessor()
   RETURN Self

    
METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) CLASS CollidableInterfaceLayerProcessor
   LOCAL l_collidableInterfaceCompositeInterface
        l_collidableInterfaceCompositeInterface := l_layerInterface
        IF l_collidableInterfaceCompositeInterface:getCollidableInferface_0():isCollidable_1( l_collidableInterfaceCompositeInterface )
            AllBinaryCollisionManager_jcls():getInstance_0():process_3( ::getLayerManager_0(), l_collidableInterfaceCompositeInterface, l_index )
        ENDIF
    RETURN NIL

    
METHOD isProcessorLayer_1(l_layerInterface) CLASS CollidableInterfaceLayerProcessor
        IF l_layerInterface:implmentsCollidableInterface_0()
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



