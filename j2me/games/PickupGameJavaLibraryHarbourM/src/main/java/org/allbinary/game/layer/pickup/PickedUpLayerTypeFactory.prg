// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickedUpLayerTypeFactory INHERIT JObject
   VAR f_NONE
   VAR f_BEAM
   VAR f_MINE
   VAR f_PROJECTILE
   VAR f_ENHANCEMENT
   VAR f_MORPH
   VAR f_PART
   VAR f_HEAL
   VAR f_LIFE
   VAR f_POINTS
   METHOD initFields_PickedUpLayerTypeFactory()
   METHOD jinit_PickedUpLayerTypeFactory_0()
ENDCLASS

CREATE CLASS PickedUpLayerTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PickedUpLayerTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickedUpLayerTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickedUpLayerTypeFactory_jstatics
    ::f_instance := PickedUpLayerTypeFactory():jinit_PickedUpLayerTypeFactory_0()
   RETURN Self

METHOD initFields_PickedUpLayerTypeFactory() CLASS PickedUpLayerTypeFactory
   PickedUpLayerTypeFactory_jcls()
    ::f_NONE := PickedUpLayerType():jinit_PickedUpLayerType_1( StringUtil_jcls():getInstance_0():f_NULL_STRING )
    ::f_BEAM := PickedUpLayerType():jinit_PickedUpLayerType_1( e"BEAM" )
    ::f_MINE := PickedUpLayerType():jinit_PickedUpLayerType_1( e"MINE" )
    ::f_PROJECTILE := PickedUpLayerType():jinit_PickedUpLayerType_1( e"PROJECTILE" )
    ::f_ENHANCEMENT := PickedUpLayerType():jinit_PickedUpLayerType_1( e"Enhancement" )
    ::f_MORPH := PickedUpLayerType():jinit_PickedUpLayerType_1( e"Morph" )
    ::f_PART := PickedUpLayerType():jinit_PickedUpLayerType_1( e"Part" )
    ::f_HEAL := PickedUpLayerType():jinit_PickedUpLayerType_1( e"Heal" )
    ::f_LIFE := PickedUpLayerType():jinit_PickedUpLayerType_1( e"Life" )
    ::f_POINTS := PickedUpLayerType():jinit_PickedUpLayerType_1( e"Points" )
   RETURN Self

METHOD jinit_PickedUpLayerTypeFactory_0() CLASS PickedUpLayerTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PickedUpLayerTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PickedUpLayerTypeFactory_jstatics
        RETURN PickedUpLayerTypeFactory_jcls():f_instance



