// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS OptimizedAllBinaryCollisionLayer_ba15d949da INHERIT LayerProcessor
   MESSAGE initFields_OptimizedAllBinaryCol_f5f47ca5ae METHOD jm1()
   MESSAGE jinit_OptimizedAllBinaryCollisio_f7518a01c6 METHOD jm2()
   METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_startIndex)
   METHOD isProcessorLayer_1(l_layerInterface)
ENDCLASS

CREATE CLASS OptimizedAllBinaryCollisionLayer_ba15d949da_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OptimizedAllBinaryCollisionLayer_ba15d949da_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OptimizedAllBinaryCollisionLayer_ba15d949da_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OptimizedAllBinaryCollisionLayer_ba15d949da_jstatics
   RETURN Self

METHOD jm1() CLASS OptimizedAllBinaryCollisionLayer_ba15d949da
   OptimizedAllBinaryCollisionLayer_ba15d949da_jcls()
   RETURN Self

    
METHOD jm2() CLASS OptimizedAllBinaryCollisionLayer_ba15d949da
        ::LayerProcessor:jinit_LayerProcessor_1( OptimizedAllBinaryCollisionLayerManager():jinit_OptimizedAllBinaryCollisio_f3c6dd6b5a() )
        ::initFields_OptimizedAllBinaryCol_f5f47ca5ae()
   RETURN Self

    
METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_startIndex) CLASS OptimizedAllBinaryCollisionLayer_ba15d949da
   LOCAL l_collidableInterfaceCompositeInterface, l_collidableBase, l_layerManager, l_size, l_collidableInterfaceCompositeInterface2, l_collidableBase2, l_index, jvforN70574
        l_collidableInterfaceCompositeInterface := l_layerInterface
        l_collidableBase := l_collidableInterfaceCompositeInterface:getCollidableInferface_0()
        IF l_collidableBase:isCollidable_1( l_collidableInterfaceCompositeInterface )
            l_layerManager := ::getLayerManager_0()
            l_size := l_layerManager:getSize_0()
            l_collidableInterfaceCompositeInterface2 := NIL
            l_collidableBase2 := NIL
            l_index := JR_I32( l_startIndex + 1 )
            jvforN70574 := .T.
            DO WHILE IIF( jvforN70574, ( jvforN70574 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_collidableInterfaceCompositeInterface2 := l_layerManager:getLayerAt_1( l_index )
                l_collidableBase2 := l_collidableInterfaceCompositeInterface2:getCollidableInferface_0()
                IF ( l_collidableBase2:isCollidable_1( l_collidableInterfaceCompositeInterface ) .AND. l_collidableBase:isCollision_2( l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2 ) )
                    l_collidableBase:collide_2( l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2 )
                    l_collidableBase2:collide_2( l_collidableInterfaceCompositeInterface2, l_collidableInterfaceCompositeInterface )
                ENDIF
            ENDDO
        ENDIF
    RETURN NIL

    
METHOD isProcessorLayer_1(l_layerInterface) CLASS OptimizedAllBinaryCollisionLayer_ba15d949da
        IF l_layerInterface:implmentsCollidableInterface_0()
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



