// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS InventoryHelperFactory INHERIT JObject
   METHOD initFields_InventoryHelperFactory()
   METHOD jinit_InventoryHelperFactory_0()
ENDCLASS

CREATE CLASS InventoryHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"taghelpers.InventoryHelper"
   VAR f_FACTORYNAME INIT e"taghelpers.InventoryHelperFactory"
   METHOD jclinit()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

FUNCTION InventoryHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryHelperFactory_jstatics
   RETURN Self

METHOD initFields_InventoryHelperFactory() CLASS InventoryHelperFactory
   InventoryHelperFactory_jcls()
   RETURN Self

    
METHOD jinit_InventoryHelperFactory_0() CLASS InventoryHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InventoryHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS InventoryHelperFactory_jstatics
        RETURN HelperFactory_jcls():getInstance_4( InventoryHelperFactory_jcls():f_FACTORYNAME, InventoryHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



