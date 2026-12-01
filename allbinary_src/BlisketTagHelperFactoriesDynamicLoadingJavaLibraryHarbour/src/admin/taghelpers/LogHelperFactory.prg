// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS LogHelperFactory INHERIT JObject
   METHOD initFields_LogHelperFactory()
   METHOD jifaces()
   METHOD jinit_LogHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS LogHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.LogHelper"
   VAR f_FACTORYNAME INIT e"LogelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION LogHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogHelperFactory_jstatics
   RETURN Self

METHOD initFields_LogHelperFactory() CLASS LogHelperFactory
   LogHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS LogHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_LogHelperFactory_0() CLASS LogHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LogHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS LogHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( LogHelperFactory_jcls():f_FACTORYNAME, LogHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



