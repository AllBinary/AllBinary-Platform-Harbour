// Generated Code Do Not Modify
// package org.allbinary.game.layer.resources
#include "hbclass.ch"

CREATE CLASS OnDemandResourcesFactory INHERIT JObject
   METHOD initFields_OnDemandResourcesFactory()
   METHOD jinit_OnDemandResourcesFactory_0()
   METHOD size_0()
   METHOD remove_1(l_layerId)
ENDCLASS

CREATE CLASS OnDemandResourcesFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OnDemandResourcesFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OnDemandResourcesFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OnDemandResourcesFactory_jstatics
   RETURN Self

METHOD initFields_OnDemandResourcesFactory() CLASS OnDemandResourcesFactory
   OnDemandResourcesFactory_jcls()
   RETURN Self

METHOD jinit_OnDemandResourcesFactory_0() CLASS OnDemandResourcesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OnDemandResourcesFactory()
   RETURN Self

    
METHOD size_0() CLASS OnDemandResourcesFactory
        RETURN 0

    
METHOD remove_1(l_layerId) CLASS OnDemandResourcesFactory
        RETURN OnDemandResources_jcls():f_NULL_ON_DEMAND_RESOURCES



