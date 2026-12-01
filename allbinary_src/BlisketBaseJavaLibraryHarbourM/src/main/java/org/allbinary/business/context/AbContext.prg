// Generated Code Do Not Modify
// package org.allbinary.business.context
#include "hbclass.ch"

CREATE CLASS AbContext INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_propertiesHashMap
   VAR f_pageContext
   METHOD initFields_AbContext()
   METHOD jinit_AbContext_2(l_propertiesHashMap, l_pageContext)
   METHOD getWeblisketSession_0()
   METHOD getPageContext_0()
   METHOD getPropertiesHashMap_0()
ENDCLASS

CREATE CLASS AbContext_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbContext_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbContext_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbContext_jstatics
   RETURN Self

METHOD initFields_AbContext() CLASS AbContext
   AbContext_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AbContext_2(l_propertiesHashMap, l_pageContext) CLASS AbContext
   ::JObject:jinit_JObject_0()
   ::initFields_AbContext()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Properties HashMap: " + l_propertiesHashMap:toString_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        Self:f_propertiesHashMap := l_propertiesHashMap
        Self:f_pageContext := l_pageContext
   RETURN Self

    
METHOD getWeblisketSession_0() CLASS AbContext
        RETURN WeblisketSession():jinit_WeblisketSession_2( Self:f_propertiesHashMap, ::f_pageContext )

    
METHOD getPageContext_0() CLASS AbContext
        RETURN Self:f_pageContext

    
METHOD getPropertiesHashMap_0() CLASS AbContext
        RETURN Self:f_propertiesHashMap



