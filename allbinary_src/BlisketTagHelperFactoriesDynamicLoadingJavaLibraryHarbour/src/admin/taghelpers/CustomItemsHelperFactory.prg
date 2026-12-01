// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS CustomItemsHelperFactory INHERIT JObject
   METHOD initFields_CustomItemsHelperFactory()
   METHOD jifaces()
   METHOD jinit_CustomItemsHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS CustomItemsHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.CustomItemsHelper"
   VAR f_FACTORYNAME INIT e"CustomItemselperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION CustomItemsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomItemsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomItemsHelperFactory_jstatics
   RETURN Self

METHOD initFields_CustomItemsHelperFactory() CLASS CustomItemsHelperFactory
   CustomItemsHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS CustomItemsHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_CustomItemsHelperFactory_0() CLASS CustomItemsHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CustomItemsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS CustomItemsHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( CustomItemsHelperFactory_jcls():f_FACTORYNAME, CustomItemsHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



