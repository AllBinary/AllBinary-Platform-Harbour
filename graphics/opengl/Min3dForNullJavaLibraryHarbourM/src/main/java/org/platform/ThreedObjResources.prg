// Generated Code Do Not Modify
// package org.platform
#include "hbclass.ch"

CREATE CLASS ThreedObjResources INHERIT JObject
   VAR f_hashtable
   METHOD initFields_ThreedObjResources()
   METHOD jinit_ThreedObjResources_0()
   METHOD get_1(l_resourceName)
ENDCLASS

CREATE CLASS ThreedObjResources_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ThreedObjResources_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThreedObjResources_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThreedObjResources_jstatics
    ::f_instance := ThreedObjResources():jinit_ThreedObjResources_0()
   RETURN Self

METHOD initFields_ThreedObjResources() CLASS ThreedObjResources
   ThreedObjResources_jcls()
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

METHOD jinit_ThreedObjResources_0() CLASS ThreedObjResources
   ::JObject:jinit_JObject_0()
   ::initFields_ThreedObjResources()
   RETURN Self

    
METHOD getInstance_0() CLASS ThreedObjResources_jstatics
        RETURN ThreedObjResources_jcls():f_instance

    
METHOD get_1(l_resourceName) CLASS ThreedObjResources
   LOCAL l_resourceName2
        l_resourceName2 := Self:f_hashtable:get_1( l_resourceName )
        IF ( l_resourceName2 != NIL )
            RETURN l_resourceName2
        ENDIF
        RETURN l_resourceName



