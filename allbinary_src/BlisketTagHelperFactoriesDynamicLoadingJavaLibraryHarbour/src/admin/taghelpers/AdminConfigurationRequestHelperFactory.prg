// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS AdminConfigurationRequestHelperFactory INHERIT JObject
   MESSAGE initFields_AdminConfigurationReq_8d14522ba5 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AdminConfigurationRequestH_ab3c4f5bcf METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS AdminConfigurationRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.AdminConfigurationRequestHelper"
   VAR f_FACTORYNAME INIT e"AdminConfigurationRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION AdminConfigurationRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminConfigurationRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminConfigurationRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AdminConfigurationRequestHelperFactory
   AdminConfigurationRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS AdminConfigurationRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS AdminConfigurationRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AdminConfigurationReq_8d14522ba5()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS AdminConfigurationRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( AdminConfigurationRequestHelperFactory_jcls():f_FACTORYNAME, AdminConfigurationRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



