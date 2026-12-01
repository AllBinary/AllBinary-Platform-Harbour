// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollidableHelperFactory INHERIT JObject
   METHOD initFields_CollidableHelperFactory()
   METHOD jinit_CollidableHelperFactory_0()
ENDCLASS

CREATE CLASS CollidableHelperFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CollidableHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableHelperFactory_jstatics
   RETURN Self

METHOD initFields_CollidableHelperFactory() CLASS CollidableHelperFactory
   CollidableHelperFactory_jcls()
   RETURN Self

METHOD jinit_CollidableHelperFactory_0() CLASS CollidableHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CollidableHelperFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS CollidableHelperFactory_jstatics
        IF Features_jcls():getInstance_0():isFeature_1( GameFeatureFactory_jcls():getInstance_0():f_COLLISIONS_WITH_SOURCE )
            RETURN CollisionHelper():jinit_CollisionHelper_1( AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER )
        ELSE
            RETURN SourceCollisionHelper():jinit_SourceCollisionHelper_1( AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER )
        ENDIF
    RETURN NIL



