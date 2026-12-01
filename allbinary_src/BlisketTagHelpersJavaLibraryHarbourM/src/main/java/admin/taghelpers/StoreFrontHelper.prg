// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StoreFrontHelper INHERIT TagHelper
   VAR f_storeFrontInterface
   VAR f_currentLocation
   VAR f_currentHomeLocation
   METHOD initFields_StoreFrontHelper()
   METHOD jinit_StoreFrontHelper_2(l_hashMap, l_pageContext)
   METHOD getCurrentLocation_0()
   METHOD getCurrentHomeLocation_0()
ENDCLASS

CREATE CLASS StoreFrontHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontHelper_jstatics
   RETURN Self

METHOD initFields_StoreFrontHelper() CLASS StoreFrontHelper
   StoreFrontHelper_jcls()
   RETURN Self

    
METHOD jinit_StoreFrontHelper_2(l_hashMap, l_pageContext) CLASS StoreFrontHelper
   LOCAL l_storeName, l_stringUtil
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_StoreFrontHelper()
        l_storeName := l_hashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        IF ( l_storeName != NIL )
            Self:f_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
            Self:f_currentLocation := Replace():jinit_Replace_2( CommonSeps_jcls():getInstance_0():f_SPACE, e"%20" ):all_1( ( Self:f_storeFrontInterface:getCurrentHostName_0() + Self:f_storeFrontInterface:getCurrentHostNamePath_0() ) )
            Self:f_currentHomeLocation := Replace():jinit_Replace_2( CommonSeps_jcls():getInstance_0():f_SPACE, e"%20" ):all_1( ( Self:f_storeFrontInterface:getCurrentHomeHostName_0() + Self:f_storeFrontInterface:getCurrentHomeHostNamePath_0() ) )
        ELSE
            l_stringUtil := StringUtil_jcls():getInstance_0()
            Self:f_storeFrontInterface := StoreFront():jinit_StoreFront_0()
            Self:f_currentLocation := l_stringUtil:f_EMPTY_STRING
            Self:f_currentHomeLocation := l_stringUtil:f_EMPTY_STRING
        ENDIF
   RETURN Self

    
METHOD getCurrentLocation_0() CLASS StoreFrontHelper
        RETURN Self:f_currentLocation

    
METHOD getCurrentHomeLocation_0() CLASS StoreFrontHelper
        RETURN Self:f_currentHomeLocation



