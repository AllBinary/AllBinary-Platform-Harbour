// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AdminConfigurationHelperFactory INHERIT JObject
   MESSAGE initFields_AdminConfigurationHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AdminConfigurationHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS AdminConfigurationHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.AdminConfigurationHelper"
   VAR f_FACTORYNAME INIT e"AdminConfigurationHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION AdminConfigurationHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminConfigurationHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminConfigurationHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AdminConfigurationHelperFactory
   AdminConfigurationHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS AdminConfigurationHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS AdminConfigurationHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AdminConfigurationHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS AdminConfigurationHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( AdminConfigurationHelperFactory_jcls():f_FACTORYNAME, AdminConfigurationHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



