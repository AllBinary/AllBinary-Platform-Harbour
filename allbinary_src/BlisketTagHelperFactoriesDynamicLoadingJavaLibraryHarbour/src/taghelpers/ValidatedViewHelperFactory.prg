// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS ValidatedViewHelperFactory INHERIT JObject
   MESSAGE initFields_ValidatedViewHelperFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_ValidatedViewHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS ValidatedViewHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"taghelpers.ValidationViewHelper"
   VAR f_FACTORYNAME INIT e"taghelpers.ValidationViewHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION ValidatedViewHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidatedViewHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidatedViewHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ValidatedViewHelperFactory
   ValidatedViewHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS ValidatedViewHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_ValidatedViewHelperFactory_0() CLASS ValidatedViewHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ValidatedViewHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS ValidatedViewHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( ValidatedViewHelperFactory_jcls():f_FACTORYNAME, ValidatedViewHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



