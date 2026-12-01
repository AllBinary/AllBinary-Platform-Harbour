// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS InventoryRequestHelperFactory INHERIT JObject
   MESSAGE initFields_InventoryRequestHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InventoryRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS InventoryRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.InventoryRequestHelper"
   VAR f_FACTORYNAME INIT e"InventoryRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS InventoryRequestHelperFactory
   InventoryRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS InventoryRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS InventoryRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InventoryRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS InventoryRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( InventoryRequestHelperFactory_jcls():f_FACTORYNAME, InventoryRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



