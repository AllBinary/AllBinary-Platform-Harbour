// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.info
#include "hbclass.ch"

CREATE CLASS EmailInfo INHERIT JObject
   VAR f_logUtil
   VAR f_basicEmailInfo
   VAR f_htmlAttachment
   VAR f_contentBase
   METHOD initFields_EmailInfo()
   METHOD jinit_EmailInfo_1(l_basicEmailInfo)
   METHOD jinit_EmailInfo_3(l_basicEmailInfo, l_htmlAttachment, l_contentBase)
   METHOD init_3(l_basicEmailInfo, l_htmlAttachment, l_contentBase)
   METHOD getBasicEmailInfo_0()
   METHOD getHtmlAttachment_0()
   METHOD getContentBase_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS EmailInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EmailInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailInfo_jstatics
   RETURN Self

METHOD initFields_EmailInfo() CLASS EmailInfo
   EmailInfo_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_EmailInfo_1(l_basicEmailInfo) CLASS EmailInfo
   LOCAL l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_EmailInfo()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, l_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::init_3( l_basicEmailInfo, NIL, NIL )
   RETURN Self

    
METHOD jinit_EmailInfo_3(l_basicEmailInfo, l_htmlAttachment, l_contentBase) CLASS EmailInfo
   LOCAL l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_EmailInfo()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, l_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::init_3( l_basicEmailInfo, NIL, NIL )
   RETURN Self

    
METHOD init_3(l_basicEmailInfo, l_htmlAttachment, l_contentBase) CLASS EmailInfo
        Self:f_basicEmailInfo := l_basicEmailInfo
        Self:f_htmlAttachment := l_htmlAttachment
        Self:f_contentBase := l_contentBase
    RETURN NIL

    
METHOD getBasicEmailInfo_0() CLASS EmailInfo
        RETURN Self:f_basicEmailInfo

    
METHOD getHtmlAttachment_0() CLASS EmailInfo
        RETURN Self:f_htmlAttachment

    
METHOD getContentBase_0() CLASS EmailInfo
        RETURN Self:f_contentBase

    
METHOD toString_0() CLASS EmailInfo
        RETURN ( e"Email Info: \n " + ::getBasicEmailInfo_0():toString_0() )



