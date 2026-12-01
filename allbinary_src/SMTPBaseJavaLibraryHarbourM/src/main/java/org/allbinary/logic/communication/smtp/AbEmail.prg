// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp
#include "hbclass.ch"

CREATE CLASS AbEmail INHERIT JObject
   VAR f_email
   METHOD initFields_AbEmail()
   METHOD jifaces()
   METHOD jinit_AbEmail_7(l_server, l_from, l_to, l_subject, l_textBody, l_htmlAttachment, l_contentBase)
   METHOD getMimeMessage_0()
   METHOD getDebugInfo_0()
   METHOD log_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD getEmail_0()
   METHOD toXmlDoc_0()
ENDCLASS

CREATE CLASS AbEmail_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbEmail_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbEmail_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbEmail_jstatics
   RETURN Self

METHOD initFields_AbEmail() CLASS AbEmail
   AbEmail_jcls()
   RETURN Self

METHOD jifaces() CLASS AbEmail
   RETURN " EmailInterface " + ::JObject:jifaces()

    
METHOD jinit_AbEmail_7(l_server, l_from, l_to, l_subject, l_textBody, l_htmlAttachment, l_contentBase) CLASS AbEmail
   ::JObject:jinit_JObject_0()
   ::initFields_AbEmail()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGINGERROR )
            Self:f_email := Email():jinit_Email_8( l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase, .T. )
        ELSE
            Self:f_email := Email():jinit_Email_7( l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase )
        ENDIF
   RETURN Self

    
METHOD getMimeMessage_0() CLASS AbEmail
        RETURN Self:f_email:getMimeMessage_0()

    
METHOD getDebugInfo_0() CLASS AbEmail
        RETURN Self:f_email:getDebugInfo_0()

    
METHOD log_0() CLASS AbEmail
        RETURN Self:f_email:log_0()

    
METHOD toHashMap_0() CLASS AbEmail
        RETURN Self:f_email:toHashMap_0()

    
METHOD toXmlNode_1(l_document) CLASS AbEmail
        RETURN Self:f_email:toXmlNode_1( l_document )

    
METHOD getEmail_0() CLASS AbEmail
        RETURN Self:f_email

    
METHOD toXmlDoc_0() CLASS AbEmail
        RETURN Self:f_email:toXmlDoc_0()



