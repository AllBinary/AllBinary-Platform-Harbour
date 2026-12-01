// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS SpecialItemsHelperFactory INHERIT JObject
   METHOD initFields_SpecialItemsHelperFactory()
   METHOD jifaces()
   METHOD jinit_SpecialItemsHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS SpecialItemsHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.SpecialItemsHelper"
   VAR f_FACTORYNAME INIT e"SpecialItemsHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialItemsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialItemsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialItemsHelperFactory_jstatics
   RETURN Self

METHOD initFields_SpecialItemsHelperFactory() CLASS SpecialItemsHelperFactory
   SpecialItemsHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS SpecialItemsHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_SpecialItemsHelperFactory_0() CLASS SpecialItemsHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SpecialItemsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS SpecialItemsHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( SpecialItemsHelperFactory_jcls():f_FACTORYNAME, SpecialItemsHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



