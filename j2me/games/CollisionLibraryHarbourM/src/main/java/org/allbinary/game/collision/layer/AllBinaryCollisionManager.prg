// Generated Code Do Not Modify
// package org.allbinary.game.collision.layer
#include "hbclass.ch"

CREATE CLASS AllBinaryCollisionManager INHERIT JObject
   METHOD initFields_AllBinaryCollisionManager()
   METHOD jinit_AllBinaryCollisionManager_0()
   METHOD process_3(l_layerManager, l_collidableInterfaceCompositeInterface, l_startIndex)
   METHOD collide_3(l_layerManager, l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2)
ENDCLASS

CREATE CLASS AllBinaryCollisionManager_jstatics
   VAR f_allBinaryCollisionManager
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AllBinaryCollisionManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryCollisionManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryCollisionManager_jstatics
    ::f_allBinaryCollisionManager := AllBinaryCollisionManager():jinit_AllBinaryCollisionManager_0()
   RETURN Self

METHOD initFields_AllBinaryCollisionManager() CLASS AllBinaryCollisionManager
   AllBinaryCollisionManager_jcls()
   RETURN Self

    
METHOD jinit_AllBinaryCollisionManager_0() CLASS AllBinaryCollisionManager
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryCollisionManager()
   RETURN Self

    
METHOD getInstance_0() CLASS AllBinaryCollisionManager_jstatics
        RETURN AllBinaryCollisionManager_jcls():f_allBinaryCollisionManager

    
METHOD process_3(l_layerManager, l_collidableInterfaceCompositeInterface, l_startIndex) CLASS AllBinaryCollisionManager
   LOCAL l_size, l_index, jvforN69969, l_collidableInterfaceCompositeInterface2
        l_size := l_layerManager:getSize_0()
        l_index := JR_I32( l_startIndex + 1 )
        jvforN69969 := .T.
        DO WHILE IIF( jvforN69969, ( jvforN69969 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_collidableInterfaceCompositeInterface2 := l_layerManager:getLayerAt_1( l_index )
            ::collide_3( l_layerManager, l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2 )
        ENDDO
    RETURN NIL

    
METHOD collide_3(l_layerManager, l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2) CLASS AllBinaryCollisionManager
   LOCAL l_collidableBase2, l_collidableBase
        l_collidableBase2 := l_collidableInterfaceCompositeInterface2:getCollidableInferface_0()
        l_collidableBase := l_collidableInterfaceCompositeInterface:getCollidableInferface_0()
        IF l_collidableBase2:isCollidable_1( l_collidableInterfaceCompositeInterface )
            IF l_collidableBase:isCollisionInterface_2( l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2 )
                l_collidableBase:collideInterface_2( l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface2 )
                l_collidableBase2:collideInterface_2( l_collidableInterfaceCompositeInterface, l_collidableInterfaceCompositeInterface )
            ENDIF
        ENDIF
    RETURN NIL



