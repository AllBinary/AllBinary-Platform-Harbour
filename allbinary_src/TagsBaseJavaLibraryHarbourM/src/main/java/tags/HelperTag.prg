// Generated Code Do Not Modify
// package tags
#include "hbclass.ch"

CREATE CLASS HelperTag INHERIT PropertiesTag
   VAR f_logUtil
   VAR f_tagHelperFactoryInterface
   VAR f_anyType
   METHOD initFields_HelperTag()
   METHOD jinit_HelperTag_1(l_tagHelperFactoryInterface)
   METHOD setHelper_0()
   METHOD getHelper_0()
   METHOD doEndTag_0()
ENDCLASS

CREATE CLASS HelperTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HelperTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HelperTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HelperTag_jstatics
   RETURN Self

METHOD initFields_HelperTag() CLASS HelperTag
   HelperTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_HelperTag_1(l_tagHelperFactoryInterface) CLASS HelperTag
   ::PropertiesTag:jinit_PropertiesTag_0()
   ::initFields_HelperTag()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        Self:f_tagHelperFactoryInterface := l_tagHelperFactoryInterface
   RETURN Self

    
METHOD setHelper_0() CLASS HelperTag
        IF ( Self:f_anyType == NIL )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                Self:f_logUtil:putF_3( ( e"Creating TagHelper with: \n" + ::getPropertiesHashMap_0():toString_0() ), Self, e"doStartTag" )
            ENDIF
            Self:f_anyType := Self:f_tagHelperFactoryInterface:getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
        ENDIF
    RETURN NIL

    
METHOD getHelper_0() CLASS HelperTag
        RETURN Self:f_anyType

    
METHOD doEndTag_0() CLASS HelperTag
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( e"Tag Ended", Self, e"doEndTag" )
        ENDIF
        Self:f_anyType := NIL
        RETURN ::PropertiesTag:doEndTag_0()



