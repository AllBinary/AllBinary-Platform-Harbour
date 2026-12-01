// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollidableInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_CollidableInterface_0()
   METHOD isCollidable_1(l_ownerLayer)
   METHOD isCollision_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD getCollisionTypeWith_1(l_layerInterface)
ENDCLASS

CREATE CLASS CollidableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS CollidableInterface
   RETURN " NamedInterface " + ::JObject:jifaces()

METHOD jinit_CollidableInterface_0() CLASS CollidableInterface
   RETURN Self

    
METHOD isCollidable_1(l_ownerLayer) CLASS CollidableInterface
   Break( JR_AbstractMethod( "isCollidable" ) )
   RETURN NIL

    
METHOD isCollision_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableInterface
   Break( JR_AbstractMethod( "isCollision" ) )
   RETURN NIL

    
METHOD collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableInterface
   Break( JR_AbstractMethod( "collide" ) )
   RETURN NIL

    
METHOD getCollisionTypeWith_1(l_layerInterface) CLASS CollidableInterface
   Break( JR_AbstractMethod( "getCollisionTypeWith" ) )
   RETURN NIL



