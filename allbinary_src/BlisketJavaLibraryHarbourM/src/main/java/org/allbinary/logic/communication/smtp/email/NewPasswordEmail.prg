// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.email
#include "hbclass.ch"

CREATE CLASS NewPasswordEmail INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_abeClientInformation
   VAR f_userInterface
   VAR f_newPassword
   METHOD initFields_NewPasswordEmail()
   METHOD jinit_NewPasswordEmail_3(l_abeClientInformation, l_userInterface, l_newPassword)
   METHOD process_0()
   METHOD notifyStoreAdmin_0()
   METHOD notifyUser_0()
ENDCLASS

CREATE CLASS NewPasswordEmail_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewPasswordEmail_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewPasswordEmail_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewPasswordEmail_jstatics
   RETURN Self

METHOD initFields_NewPasswordEmail() CLASS NewPasswordEmail
   NewPasswordEmail_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_NewPasswordEmail_3(l_abeClientInformation, l_userInterface, l_newPassword) CLASS NewPasswordEmail
   ::JObject:jinit_JObject_0()
   ::initFields_NewPasswordEmail()
        Self:f_abeClientInformation := l_abeClientInformation
        Self:f_userInterface := l_userInterface
        Self:f_newPassword := l_newPassword
   RETURN Self

    
METHOD process_0() CLASS NewPasswordEmail
        ::notifyStoreAdmin_0()
        ::notifyUser_0()
    RETURN NIL

    
METHOD notifyStoreAdmin_0() CLASS NewPasswordEmail
   LOCAL l_emailSubject, l_emailBody, l_basicEmailInfo, l_emailInfo, l_adminUserEmailEventHandler, jvcN70758, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
                Self:f_logUtil:putF_3( e"notifyStoreAdmin", Self, e"notifyStoreAdmin" )
            ENDIF
            l_emailSubject := ( e"New Password For User: " + Self:f_userInterface:getUserName_0() )
            l_emailBody := ( e"New Password: " + Self:f_newPassword )
            l_basicEmailInfo := AdminEmailInfo():jinit_AdminEmailInfo_2( l_emailSubject, l_emailBody )
            l_emailInfo := EmailInfo():jinit_EmailInfo_1( l_basicEmailInfo )
            l_adminUserEmailEventHandler := AdminUserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_2( Self:f_abeClientInformation, UserEmailEventNameData_jcls():f_NEWPASSWORD )
            l_adminUserEmailEventHandler:receiveEmailInfo_2( UserEmailEventNameData_jcls():f_NEWPASSWORD, l_emailInfo )
        RECOVER USING jvcN70758
            IF ValType( jvcN70758 ) != "C"
                jvcN70758 := JR_Caught( jvcN70758 )
                IF JR_InstanceOf( jvcN70758, "Exception" )
                l_e := jvcN70758
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"emailAdmin", l_e )
            ENDIF
                ELSE
                    Break( jvcN70758 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD notifyUser_0() CLASS NewPasswordEmail
   LOCAL l_subject, l_body, l_basicEmailInfo, l_emailInfo, l_userEmailEventHandler, jvcN71420, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
                Self:f_logUtil:putF_3( e"Email User", Self, e"notifyUser()" )
            ENDIF
            l_subject := e"New Password"
            l_body := ( e"New Password: " + Self:f_newPassword )
            l_basicEmailInfo := AdminEmailInfo():jinit_AdminEmailInfo_2( l_subject, l_body )
            l_emailInfo := EmailInfo():jinit_EmailInfo_1( l_basicEmailInfo )
            l_userEmailEventHandler := UserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, UserEmailEventNameData_jcls():f_NEWPASSWORD, Self:f_userInterface )
            l_userEmailEventHandler:receiveEmailInfo_2( UserEmailEventNameData_jcls():f_NEWPASSWORD, l_emailInfo )
        RECOVER USING jvcN71420
            IF ValType( jvcN71420 ) != "C"
                jvcN71420 := JR_Caught( jvcN71420 )
                IF JR_InstanceOf( jvcN71420, "Exception" )
                l_e := jvcN71420
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"notifyUser", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71420 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



