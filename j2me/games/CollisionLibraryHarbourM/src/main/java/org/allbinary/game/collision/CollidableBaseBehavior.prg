// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollidableBaseBehavior INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_layerCollisionUtil
   VAR f_collidable INIT .F.
   METHOD initFields_CollidableBaseBehavior()
   METHOD jifaces()
   METHOD jinit_CollidableBaseBehavior_1(l_collidable)
   METHOD update_0()
   METHOD getName_0()
   METHOD setCollidable_1(l_collidable)
   METHOD isCollidable_1(l_ownerLayer)
   METHOD collide_2(l_ownerLayer, l_allbinaryCollidableLayer)
   METHOD isCollision_2(l_ownerLayer, l_collisionLayer)
   METHOD isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD paint_2(l_ownerLayer, l_graphics)
   METHOD getCollisionTypeWith_1(l_layerInterface)
ENDCLASS

CREATE CLASS CollidableBaseBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableBaseBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableBaseBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableBaseBehavior_jstatics
   RETURN Self

METHOD initFields_CollidableBaseBehavior() CLASS CollidableBaseBehavior
   CollidableBaseBehavior_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_layerCollisionUtil := LayerCollisionUtil_jcls():getInstance_0()
    ::f_collidable := .T.
   RETURN Self

METHOD jifaces() CLASS CollidableBaseBehavior
   RETURN " CollidableInterface " + ::JObject:jifaces()

    
METHOD jinit_CollidableBaseBehavior_1(l_collidable) CLASS CollidableBaseBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_CollidableBaseBehavior()
        Self:f_collidable := l_collidable
   RETURN Self

    
METHOD update_0() CLASS CollidableBaseBehavior
    RETURN NIL

    
METHOD getName_0() CLASS CollidableBaseBehavior
        RETURN JR_GetClass( Self ):getName_0()

    
METHOD setCollidable_1(l_collidable) CLASS CollidableBaseBehavior
        Self:f_collidable := l_collidable
    RETURN NIL

    
METHOD isCollidable_1(l_ownerLayer) CLASS CollidableBaseBehavior
        RETURN Self:f_collidable

    
METHOD collide_2(l_ownerLayer, l_allbinaryCollidableLayer) CLASS CollidableBaseBehavior
        Break( JR_Throwable( Exception():jinit_Exception_1( StringMaker():jinit_StringMaker_0():append_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ):append_1( CommonLabels_jcls():getInstance_0():f_COLON_SEP ):append_1( JR_GetClass( Self ):getName_0() ):toString_0() ) ) )

    
METHOD isCollision_2(l_ownerLayer, l_collisionLayer) CLASS CollidableBaseBehavior
        RETURN Self:f_layerCollisionUtil:isCollision_2( l_ownerLayer, l_collisionLayer )

    
METHOD isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableBaseBehavior
        RETURN Self:f_layerCollisionUtil:isCollision_2( l_ownerLayer, l_collidableInterfaceCompositeInterface )

    
METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableBaseBehavior
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD paint_2(l_ownerLayer, l_graphics) CLASS CollidableBaseBehavior
    RETURN NIL

    
METHOD getCollisionTypeWith_1(l_layerInterface) CLASS CollidableBaseBehavior
        RETURN CollisionTypeFactory_jcls():getInstance_0():f_NONE



