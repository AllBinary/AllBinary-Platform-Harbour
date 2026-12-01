// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS LayerCollisionUtil INHERIT JObject
   VAR f_collisionProcessor
   METHOD initFields_LayerCollisionUtil()
   METHOD jinit_LayerCollisionUtil_0()
   METHOD isCollision_2(l_myLayer, l_myLayer2)
ENDCLASS

CREATE CLASS LayerCollisionUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LayerCollisionUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerCollisionUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerCollisionUtil_jstatics
    ::f_instance := LayerCollisionUtil():jinit_LayerCollisionUtil_0()
   RETURN Self

METHOD initFields_LayerCollisionUtil() CLASS LayerCollisionUtil
   LayerCollisionUtil_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS LayerCollisionUtil_jstatics
        RETURN LayerCollisionUtil_jcls():f_instance

    
METHOD jinit_LayerCollisionUtil_0() CLASS LayerCollisionUtil
   LOCAL l_features, l_gameFeatureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LayerCollisionUtil()
        l_features := Features_jcls():getInstance_0()
        l_gameFeatureFactory := GameFeatureFactory_jcls():getInstance_0()
        IF ( OpenGLFeatureUtil_jcls():getInstance_0():isAnyThreed_0() .AND. ( ! l_features:isFeature_1( l_gameFeatureFactory:f_COLLISIONS_FORCED_TWO_DIMENSIONAL ) ) )
            Self:f_collisionProcessor := CollisionThreedProcessor():jinit_CollisionThreedProcessor_0()
        ELSE
            Self:f_collisionProcessor := Collision2DProcessor():jinit_Collision2DProcessor_0()
        ENDIF
   RETURN Self

    
METHOD isCollision_2(l_myLayer, l_myLayer2) CLASS LayerCollisionUtil
        RETURN Self:f_collisionProcessor:isCollision_2( l_myLayer, l_myLayer2 )



