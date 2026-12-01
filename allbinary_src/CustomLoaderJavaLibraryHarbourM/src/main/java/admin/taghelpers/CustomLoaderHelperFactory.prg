// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS CustomLoaderHelperFactory INHERIT JObject
   METHOD initFields_CustomLoaderHelperFactory()
   METHOD jifaces()
   METHOD jinit_CustomLoaderHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
   METHOD getInstance_1(l_abeClientInformation)
ENDCLASS

CREATE CLASS CustomLoaderHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.CustomLoaderHelper"
   VAR f_FACTORYNAME INIT e"CustomLoaderHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION CustomLoaderHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomLoaderHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomLoaderHelperFactory_jstatics
   RETURN Self

METHOD initFields_CustomLoaderHelperFactory() CLASS CustomLoaderHelperFactory
   CustomLoaderHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS CustomLoaderHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_CustomLoaderHelperFactory_0() CLASS CustomLoaderHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CustomLoaderHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS CustomLoaderHelperFactory
   LOCAL l_abeClientInformation
        l_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
        RETURN HelperFactory_jcls():getInstance_5( l_abeClientInformation, CustomLoaderHelperFactory_jcls():f_FACTORYNAME, CustomLoaderHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )

    
METHOD getInstance_1(l_abeClientInformation) CLASS CustomLoaderHelperFactory
        RETURN HelperFactory_jcls():getInstance_3( l_abeClientInformation, CustomLoaderHelperFactory_jcls():f_FACTORYNAME, CustomLoaderHelperFactory_jcls():f_CLASSNAME )



