// Generated Code Do Not Modify
// package workflows.template.data
#include "hbclass.ch"

CREATE CLASS Properties INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_propertiesHashMap
   METHOD initFields_Properties()
   METHOD jinit_Properties_0()
   METHOD getPropertiesHashMap_0()
   METHOD doEndTag_0()
ENDCLASS

CREATE CLASS Properties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Properties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Properties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Properties_jstatics
   RETURN Self

METHOD initFields_Properties() CLASS Properties
   Properties_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_Properties_0() CLASS Properties
   ::JObject:jinit_JObject_0()
   ::initFields_Properties()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( e"Start/Tag", Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        Self:f_propertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
   RETURN Self

    
METHOD getPropertiesHashMap_0() CLASS Properties
        RETURN Self:f_propertiesHashMap

    
METHOD doEndTag_0() CLASS Properties
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( e"Tag Ended", Self, e"doEndTag" )
        ENDIF
        Self:f_propertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        RETURN TagSupport_jcls():f_EVAL_PAGE



