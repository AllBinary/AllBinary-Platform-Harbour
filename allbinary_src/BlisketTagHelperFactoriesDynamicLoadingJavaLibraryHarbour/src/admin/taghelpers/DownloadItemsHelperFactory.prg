// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS DownloadItemsHelperFactory INHERIT JObject
   MESSAGE initFields_DownloadItemsHelperFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_DownloadItemsHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS DownloadItemsHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.DownloadItemsHelper"
   VAR f_FACTORYNAME INIT e"DownloadItemsHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadItemsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadItemsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadItemsHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS DownloadItemsHelperFactory
   DownloadItemsHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS DownloadItemsHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_DownloadItemsHelperFactory_0() CLASS DownloadItemsHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DownloadItemsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS DownloadItemsHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( DownloadItemsHelperFactory_jcls():f_FACTORYNAME, DownloadItemsHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



