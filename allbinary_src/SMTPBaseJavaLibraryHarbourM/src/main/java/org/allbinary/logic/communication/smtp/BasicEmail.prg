// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp
#include "hbclass.ch"

CREATE CLASS BasicEmail INHERIT JObject
   VAR f_email
   METHOD initFields_BasicEmail()
   METHOD jifaces()
   METHOD jinit_BasicEmail_2(l_emailInfo, l_to)
   METHOD getEmail_0()
   METHOD getMimeMessage_0()
   METHOD getDebugInfo_0()
   METHOD log_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD toXmlDoc_0()
ENDCLASS

CREATE CLASS BasicEmail_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicEmail_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicEmail_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicEmail_jstatics
   RETURN Self

METHOD initFields_BasicEmail() CLASS BasicEmail
   BasicEmail_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicEmail
   RETURN " EmailInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicEmail_2(l_emailInfo, l_to) CLASS BasicEmail
   LOCAL l_basicEmailInfo
   ::JObject:jinit_JObject_0()
   ::initFields_BasicEmail()
        l_basicEmailInfo := l_emailInfo:getBasicEmailInfo_0()
        Self:f_email := AbEmail():jinit_AbEmail_7( l_basicEmailInfo:getEmailServerConfigurationInterface_0():getSmtpServer_0(), l_basicEmailInfo:getEmailServerConfigurationInterface_0():getAccountName_0(), l_to, l_basicEmailInfo:getSubject_0(), l_basicEmailInfo:getTextBody_0(), l_emailInfo:getHtmlAttachment_0(), l_emailInfo:getContentBase_0() )
   RETURN Self

    
METHOD getEmail_0() CLASS BasicEmail
        RETURN Self:f_email:getEmail_0()

    
METHOD getMimeMessage_0() CLASS BasicEmail
        RETURN Self:f_email:getMimeMessage_0()

    
METHOD getDebugInfo_0() CLASS BasicEmail
        RETURN Self:f_email:getDebugInfo_0()

    
METHOD log_0() CLASS BasicEmail
        RETURN Self:f_email:log_0()

    
METHOD toHashMap_0() CLASS BasicEmail
        RETURN Self:f_email:toHashMap_0()

    
METHOD toXmlNode_1(l_document) CLASS BasicEmail
        RETURN Self:f_email:toXmlNode_1( l_document )

    
METHOD toXmlDoc_0() CLASS BasicEmail
        RETURN Self:f_email:toXmlDoc_0()



