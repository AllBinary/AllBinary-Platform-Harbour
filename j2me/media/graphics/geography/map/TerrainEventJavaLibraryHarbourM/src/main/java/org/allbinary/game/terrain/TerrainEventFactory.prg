// Generated Code Do Not Modify
// package org.allbinary.game.terrain
#include "hbclass.ch"

CREATE CLASS TerrainEventFactory INHERIT JObject
   METHOD initFields_TerrainEventFactory()
   METHOD jifaces()
   METHOD jinit_TerrainEventFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS TerrainEventFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TerrainEventFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TerrainEventFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TerrainEventFactory_jstatics
   RETURN Self

METHOD initFields_TerrainEventFactory() CLASS TerrainEventFactory
   TerrainEventFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS TerrainEventFactory
   RETURN " AllBinaryEventObjectFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_TerrainEventFactory_0() CLASS TerrainEventFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TerrainEventFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS TerrainEventFactory
        RETURN TerrainEvent():jinit_TerrainEvent_1( NullUtil_jcls():getInstance_0():f_NULL_OBJECT )



