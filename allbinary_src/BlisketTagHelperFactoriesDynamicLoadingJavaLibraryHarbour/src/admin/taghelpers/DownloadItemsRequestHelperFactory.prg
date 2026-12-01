// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS DownloadItemsRequestHelperFactory INHERIT JObject
   MESSAGE initFields_DownloadItemsRequestHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_DownloadItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS DownloadItemsRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.DownloadItemsRequestHelper"
   VAR f_FACTORYNAME INIT e"DownloadItemsRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS DownloadItemsRequestHelperFactory
   DownloadItemsRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS DownloadItemsRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS DownloadItemsRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DownloadItemsRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS DownloadItemsRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( DownloadItemsRequestHelperFactory_jcls():f_FACTORYNAME, DownloadItemsRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



