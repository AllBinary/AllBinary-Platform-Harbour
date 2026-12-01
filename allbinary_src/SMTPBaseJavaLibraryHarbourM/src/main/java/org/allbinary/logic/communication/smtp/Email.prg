// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp
#include "hbclass.ch"

CREATE CLASS Email INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_msg
   VAR f_properties
   VAR f_bs
   VAR f_isDebug INIT .F.
   METHOD initFields_Email()
   METHOD jifaces()
   METHOD jinit_Email_7(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase)
   METHOD jinit_Email_8(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase, l_isDebug)
   METHOD init_7(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase)
   METHOD init_8(l_server, l_authenticator, l_addresses_from, l_addresses_to, l_addresses_cc, l_addresses_bcc, l_subject, l_mimeBodyParts)
   METHOD getMimeMessage_0()
   METHOD getDebugInfo_0()
   METHOD log_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD toXmlDoc_0()
ENDCLASS

CREATE CLASS Email_jstatics
   VAR f_DEBUG INIT e"mail.debug"
   VAR f_SMTP_HOST INIT e"mail.smtp.host"
   VAR f_SMTP_PORT INIT e"mail.smtp.port"
   VAR f_SMTP_USER INIT e"mail.smtp.user"
   VAR f_SMTP_RETURN_ADDRESS INIT e"mail.from"
   VAR f_SMTP_LOCAL_HOST INIT e"mail.smtp.localhost"
   METHOD jclinit()
ENDCLASS

FUNCTION Email_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Email_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Email_jstatics
   RETURN Self

METHOD initFields_Email() CLASS Email
   Email_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS Email
   RETURN " EmailInterface " + ::JObject:jifaces()

    
METHOD jinit_Email_7(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase) CLASS Email
   ::JObject:jinit_JObject_0()
   ::initFields_Email()
        Self:f_isDebug := .F.
        ::init_7( l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase )
   RETURN Self

    
METHOD jinit_Email_8(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase, l_isDebug) CLASS Email
   ::JObject:jinit_JObject_0()
   ::initFields_Email()
        Self:f_isDebug := l_isDebug
        ::init_7( l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase )
   RETURN Self

    
METHOD init_7(l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase) CLASS Email
   LOCAL l_stringValidationUtil, l_mimeBodyParts, l_internetHeaders, jvcN73853, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            l_mimeBodyParts := JR_NewArray( IIF( ( ! l_stringValidationUtil:isEmpty_1( l_htmlAttachment ) ), 2, 1 ), NIL )
            l_mimeBodyParts[ 1 ] := MimeBodyPart():jinit_MimeBodyPart_0()
            l_mimeBodyParts[ 1 ]:setText_1( l_textBody )
            IF ( ! l_stringValidationUtil:isEmpty_1( l_htmlAttachment ) )
                l_internetHeaders := InternetHeaders():jinit_InternetHeaders_0()
                l_internetHeaders:addHeader_2( e"Content-Type", e"text/html" )
                IF ( ! l_stringValidationUtil:isEmpty_1( l_contentBase ) )
                    l_internetHeaders:addHeader_2( e"Content-Base", l_contentBase )
                ENDIF
                l_mimeBodyParts[ 2 ] := MimeBodyPart():jinit_MimeBodyPart_2( l_internetHeaders, l_htmlAttachment:getBytes_0() )
            ENDIF
            ::init_8( l_server, NIL, { InternetAddress():jinit_InternetAddress_1( l_from ) }, { InternetAddress():jinit_InternetAddress_1( l_to ) }, NIL, NIL, l_subject, l_mimeBodyParts )
        RECOVER USING jvcN73853
            IF ValType( jvcN73853 ) != "C"
                jvcN73853 := JR_Caught( jvcN73853 )
                IF JR_InstanceOf( jvcN73853, "Exception" )
                l_e := jvcN73853
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGINGERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"emailConstructor", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN73853 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD init_8(l_server, l_authenticator, l_addresses_from, l_addresses_to, l_addresses_cc, l_addresses_bcc, l_subject, l_mimeBodyParts) CLASS Email
   LOCAL l_hostName, jvcN74979, l_e, l_session, l_printStream, l_mimeMultipart, l_i, jvforN76042
        Self:f_properties := Properties():jinit_Properties_0()
        Self:f_properties:put_2( Email_jcls():f_SMTP_HOST, l_server )
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_hostName := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_hostName )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGINGERROR )
                    Self:f_logUtil:putF_3( e"Unable to get HostName so using fake", Self, e"init()" )
                ENDIF
                Self:f_properties:put_2( Email_jcls():f_SMTP_LOCAL_HOST, e"FakeHostName" )
            ENDIF
        RECOVER USING jvcN74979
            IF ValType( jvcN74979 ) != "C"
                jvcN74979 := JR_Caught( jvcN74979 )
                IF JR_InstanceOf( jvcN74979, "Exception" )
                l_e := jvcN74979
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGINGERROR )
                Self:f_logUtil:put_4( e"Continuing on Exception: Unable to get HostName", Self, e"init()", l_e )
            ENDIF
            Self:f_properties:put_2( Email_jcls():f_SMTP_LOCAL_HOST, e"FakeHostName" )
                ELSE
                    Break( jvcN74979 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF Self:f_isDebug
            Self:f_properties:put_2( Email_jcls():f_DEBUG, e"true" )
        ENDIF
        l_session := Session_jcls():getInstance_2( Self:f_properties, l_authenticator )
        IF Self:f_isDebug
            l_session:setDebug_1( .T. )
            Self:f_bs := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            l_printStream := PrintStream():jinit_PrintStream_1( Self:f_bs )
            l_session:setDebugOut_1( l_printStream )
        ENDIF
        Self:f_msg := MimeMessage():jinit_MimeMessage_1( l_session )
        Self:f_msg:addFrom_1( l_addresses_from )
        Self:f_msg:setRecipients_2( Message_jcls():f_RecipientType:f_TO, l_addresses_to )
        Self:f_msg:setRecipients_2( Message_jcls():f_RecipientType:f_CC, l_addresses_cc )
        Self:f_msg:setRecipients_2( Message_jcls():f_RecipientType:f_BCC, l_addresses_bcc )
        Self:f_msg:setSubject_1( l_subject )
        l_mimeMultipart := MimeMultipart():jinit_MimeMultipart_0()
        l_i := 0
        jvforN76042 := .T.
        DO WHILE IIF( jvforN76042, ( jvforN76042 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < Len( l_mimeBodyParts ) ) )
            l_mimeMultipart:addBodyPart_1( l_mimeBodyParts[ l_i + 1 ] )
        ENDDO
        Self:f_msg:setContent_1( l_mimeMultipart )
    RETURN NIL

    
METHOD getMimeMessage_0() CLASS Email
        RETURN Self:f_msg

    
METHOD getDebugInfo_0() CLASS Email
        IF Self:f_isDebug
            RETURN ( e"More Logging Before This To Standard Out: " + JR_Str( String_jcls():newString_1( Self:f_bs:toString_0() ) ) )
        ELSE
            RETURN e"Debugging Is Off"
        ENDIF
    RETURN NIL

    
METHOD log_0() CLASS Email
        RETURN ( e"\nHashMap: " + ::toHashMap_0():toString_0() )

    
METHOD toHashMap_0() CLASS Email
   LOCAL l_hashMap, l_addresses, l_index, jvforN76864, jvforN77103, jvforN77342, jvforN77581, l_mimeMultipart, jvforN77870, l_content, jvrv, jvx := "", jvcN76641, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_hashMap:put_2( EmailData_jcls():f_SERVER, Self:f_properties:get_1( Email_jcls():f_SMTP_HOST ) )
            l_addresses := Self:f_msg:getFrom_0()
            IF ( l_addresses != NIL )
                l_index := 0
                jvforN76864 := .T.
                DO WHILE IIF( jvforN76864, ( jvforN76864 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_addresses ) ) )
                    l_hashMap:put_2( EmailData_jcls():f_FROM, l_addresses[ l_index + 1 ]:toString_0() )
                ENDDO
            ENDIF
            l_addresses := Self:f_msg:getRecipients_1( Message_jcls():f_RecipientType:f_TO )
            IF ( l_addresses != NIL )
                l_index := 0
                jvforN77103 := .T.
                DO WHILE IIF( jvforN77103, ( jvforN77103 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_addresses ) ) )
                    l_hashMap:put_2( EmailData_jcls():f_TO, l_addresses[ l_index + 1 ]:toString_0() )
                ENDDO
            ENDIF
            l_addresses := Self:f_msg:getRecipients_1( Message_jcls():f_RecipientType:f_CC )
            IF ( l_addresses != NIL )
                l_index := 0
                jvforN77342 := .T.
                DO WHILE IIF( jvforN77342, ( jvforN77342 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_addresses ) ) )
                    l_hashMap:put_2( EmailData_jcls():f_CC, l_addresses[ l_index + 1 ]:toString_0() )
                ENDDO
            ENDIF
            l_addresses := Self:f_msg:getRecipients_1( Message_jcls():f_RecipientType:f_BCC )
            IF ( l_addresses != NIL )
                l_index := 0
                jvforN77581 := .T.
                DO WHILE IIF( jvforN77581, ( jvforN77581 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_addresses ) ) )
                    l_hashMap:put_2( EmailData_jcls():f_BCC, l_addresses[ l_index + 1 ]:toString_0() )
                ENDDO
            ENDIF
            l_hashMap:put_2( EmailData_jcls():f_SUBJECT, Self:f_msg:getSubject_0() )
            l_mimeMultipart := ::f_msg:getContent_0()
            IF ( l_mimeMultipart != NIL )
                l_index := 0
                jvforN77870 := .T.
                DO WHILE IIF( jvforN77870, ( jvforN77870 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_mimeMultipart:getCount_0() ) )
                    l_content := l_mimeMultipart:getBodyPart_1( l_index ):getContent_0()
                    l_hashMap:put_2( EmailData_jcls():f_CONTENT, l_content )
                ENDDO
            ENDIF
            jvrv := l_hashMap
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76641
            IF ValType( jvcN76641 ) != "C"
                jvcN76641 := JR_Caught( jvcN76641 )
                IF JR_InstanceOf( jvcN76641, "Exception" )
                l_e := jvcN76641
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toHashMap()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN76641 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS Email
   LOCAL l_node
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, EmailData_jcls():f_NAME, ::toHashMap_0() )
        RETURN l_node

    
METHOD toXmlDoc_0() CLASS Email
        Break( JR_Throwable( Exception():jinit_Exception_1( CommonStrings_jcls():getInstance_0():f_NOT_IMPLEMENTED ) ) )



