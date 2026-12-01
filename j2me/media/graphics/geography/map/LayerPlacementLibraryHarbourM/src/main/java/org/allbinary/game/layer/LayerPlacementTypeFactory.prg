// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS LayerPlacementTypeFactory INHERIT JObject
   VAR f_MAP
   VAR f_LEFT
   VAR f_DOWN
   VAR f_UP
   VAR f_RIGHT
   METHOD initFields_LayerPlacementTypeFactory()
   METHOD jinit_LayerPlacementTypeFactory_0()
ENDCLASS

CREATE CLASS LayerPlacementTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LayerPlacementTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerPlacementTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerPlacementTypeFactory_jstatics
    ::f_instance := LayerPlacementTypeFactory():jinit_LayerPlacementTypeFactory_0()
   RETURN Self

METHOD initFields_LayerPlacementTypeFactory() CLASS LayerPlacementTypeFactory
   LayerPlacementTypeFactory_jcls()
    ::f_MAP := LayerPlacementType():jinit_LayerPlacementType_1( Integer_jcls():f_MAX_VALUE )
    ::f_LEFT := LayerPlacementType():jinit_LayerPlacementType_1( DirectionFactory_jcls():getInstance_0():f_LEFT:getValue_0() )
    ::f_DOWN := LayerPlacementType():jinit_LayerPlacementType_1( DirectionFactory_jcls():getInstance_0():f_DOWN:getValue_0() )
    ::f_UP := LayerPlacementType():jinit_LayerPlacementType_1( DirectionFactory_jcls():getInstance_0():f_UP:getValue_0() )
    ::f_RIGHT := LayerPlacementType():jinit_LayerPlacementType_1( DirectionFactory_jcls():getInstance_0():f_RIGHT:getValue_0() )
   RETURN Self

METHOD jinit_LayerPlacementTypeFactory_0() CLASS LayerPlacementTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LayerPlacementTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS LayerPlacementTypeFactory_jstatics
        RETURN LayerPlacementTypeFactory_jcls():f_instance



