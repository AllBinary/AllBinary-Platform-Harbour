// Generated Code Do Not Modify
// package tags
#include "hbclass.ch"

CREATE CLASS PropertiesTag INHERIT CommandTag
   VAR f_logUtil
   VAR f_propertiesHashMap
   METHOD initFields_PropertiesTag()
   METHOD jinit_PropertiesTag_0()
   METHOD getPropertiesHashMap_0()
   METHOD doEndTag_0()
ENDCLASS

CREATE CLASS PropertiesTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PropertiesTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PropertiesTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PropertiesTag_jstatics
   RETURN Self

METHOD initFields_PropertiesTag() CLASS PropertiesTag
   PropertiesTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PropertiesTag_0() CLASS PropertiesTag
   ::CommandTag:jinit_CommandTag_0()
   ::initFields_PropertiesTag()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        Self:f_propertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
   RETURN Self

    
METHOD getPropertiesHashMap_0() CLASS PropertiesTag
        RETURN Self:f_propertiesHashMap

    
METHOD doEndTag_0() CLASS PropertiesTag
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( e"Tag Ended", Self, e"doEndTag" )
        ENDIF
        Self:f_propertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        RETURN JR_GetStatic( "PropertiesTag", "f_EVAL_PAGE" )



