// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.info
#include "hbclass.ch"

CREATE CLASS BasicEmailInfo INHERIT JObject
   VAR f_logUtil
   VAR f_subject
   VAR f_textBody
   VAR f_emailServerConfigurationInterface
   METHOD initFields_BasicEmailInfo()
   METHOD jinit_BasicEmailInfo_2(l_subject, l_textBody)
   METHOD getSubject_0()
   METHOD getTextBody_0()
   METHOD getEmailServerConfigurationInterface_0()
   METHOD setEmailServerConfigurationInterface_1(l_emailServerConfigurationInterface)
   METHOD toString_0()
   METHOD init_0()
ENDCLASS

CREATE CLASS BasicEmailInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicEmailInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicEmailInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicEmailInfo_jstatics
   RETURN Self

METHOD initFields_BasicEmailInfo() CLASS BasicEmailInfo
   BasicEmailInfo_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicEmailInfo_2(l_subject, l_textBody) CLASS BasicEmailInfo
   LOCAL l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_BasicEmailInfo()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, l_commonStrings:f_CONSTRUCTOR )
        ENDIF
        Self:f_subject := l_subject
        Self:f_textBody := l_textBody
   RETURN Self

    
METHOD getSubject_0() CLASS BasicEmailInfo
        RETURN Self:f_subject

    
METHOD getTextBody_0() CLASS BasicEmailInfo
        RETURN Self:f_textBody

    
METHOD getEmailServerConfigurationInterface_0() CLASS BasicEmailInfo
        RETURN Self:f_emailServerConfigurationInterface

    
METHOD setEmailServerConfigurationInterface_1(l_emailServerConfigurationInterface) CLASS BasicEmailInfo
        Self:f_emailServerConfigurationInterface := l_emailServerConfigurationInterface
    RETURN NIL

    
METHOD toString_0() CLASS BasicEmailInfo
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::getEmailServerConfigurationInterface_0():toString_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        l_stringBuffer:append_1( e"Subject: \n" )
        l_stringBuffer:append_1( ::getSubject_0() )
        l_stringBuffer:append_1( e"\nText Body: \n" )
        l_stringBuffer:append_1( ::getTextBody_0() )
        RETURN l_stringBuffer:toString_0()

    
METHOD init_0() CLASS BasicEmailInfo
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



