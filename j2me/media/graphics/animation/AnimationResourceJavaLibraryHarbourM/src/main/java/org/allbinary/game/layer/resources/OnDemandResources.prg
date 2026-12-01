// Generated Code Do Not Modify
// package org.allbinary.game.layer.resources
#include "hbclass.ch"

CREATE CLASS OnDemandResources INHERIT JObject
   VAR f_logUtil
   METHOD initFields_OnDemandResources()
   METHOD jinit_OnDemandResources_0()
   METHOD waitFor_0()
   METHOD init_0()
   METHOD initAt_5(l_imageCache, l_resourceAnimationInterfaceFact_cee367b360, l_portion, l_loadingString, l_index)
ENDCLASS

CREATE CLASS OnDemandResources_jstatics
   VAR f_NULL_ON_DEMAND_RESOURCES
   METHOD jclinit()
ENDCLASS

FUNCTION OnDemandResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OnDemandResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OnDemandResources_jstatics
    ::f_NULL_ON_DEMAND_RESOURCES := OnDemandResources():jinit_OnDemandResources_0()
   RETURN Self

METHOD initFields_OnDemandResources() CLASS OnDemandResources
   OnDemandResources_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OnDemandResources_0() CLASS OnDemandResources
   ::JObject:jinit_JObject_0()
   ::initFields_OnDemandResources()
   RETURN Self

    
METHOD waitFor_0() CLASS OnDemandResources
    RETURN NIL

    
METHOD init_0() CLASS OnDemandResources
    RETURN NIL

    
METHOD initAt_5(l_imageCache, l_resourceAnimationInterfaceFact_cee367b360, l_portion, l_loadingString, l_index) CLASS OnDemandResources
        RETURN 0



