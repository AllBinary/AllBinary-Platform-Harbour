// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.order.status
#include "hbclass.ch"

CREATE CLASS OrderStatusEmail INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_abeClientInformation
   VAR f_orderHistory
   VAR f_storeFrontInterface
   VAR f_user
   METHOD initFields_OrderStatusEmail()
   METHOD jinit_OrderStatusEmail_2(l_abeClientInformation, l_orderHistory)
   METHOD process_0()
   METHOD notifyStoreAdmin_0()
   METHOD notifyUser_0()
ENDCLASS

CREATE CLASS OrderStatusEmail_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderStatusEmail_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderStatusEmail_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderStatusEmail_jstatics
   RETURN Self

METHOD initFields_OrderStatusEmail() CLASS OrderStatusEmail
   OrderStatusEmail_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OrderStatusEmail_2(l_abeClientInformation, l_orderHistory) CLASS OrderStatusEmail
   LOCAL l_storeName
   ::JObject:jinit_JObject_0()
   ::initFields_OrderStatusEmail()
        Self:f_abeClientInformation := l_abeClientInformation
        Self:f_orderHistory := l_orderHistory
        l_storeName := l_orderHistory:getStoreName_0()
        Self:f_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
        Self:f_user := UserEntityFactory_jcls():getInstance_0():getUser_1( l_orderHistory:getUserName_0() )
   RETURN Self

    
METHOD process_0() CLASS OrderStatusEmail
        ::notifyStoreAdmin_0()
        ::notifyUser_0()
    RETURN NIL

    
METHOD notifyStoreAdmin_0() CLASS OrderStatusEmail
   LOCAL l_adminEmailSubject, l_adminEmailTextBody, l_adminBasicEmailInfo, l_storeAdminBasicEmailInfo, l_storeAdminEmailInfo, l_adminEmailInfo, l_userEmailEventNameData, l_adminUserEmailEventHandler, l_storeAdminUserEmailEventHandler, jvcN74663, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
                Self:f_logUtil:putF_3( e"Order Email", Self, e"emailStoreAdmin" )
            ENDIF
            l_adminEmailSubject := ( ( e"Order " + Self:f_orderHistory:getStatus_0() ) + e" Attempt" )
            l_adminEmailTextBody := ( ( ( e"Order attempt: " + Self:f_orderHistory:getId_0() ) + e" Preprocessing by: " ) + Self:f_user:getUserName_0() )
            l_adminBasicEmailInfo := AdminEmailInfo():jinit_AdminEmailInfo_2( l_adminEmailSubject, l_adminEmailTextBody )
            l_storeAdminBasicEmailInfo := StoreEmailInfo():jinit_StoreEmailInfo_3( Self:f_storeFrontInterface, l_adminEmailSubject, l_adminEmailTextBody )
            l_storeAdminEmailInfo := EmailInfo():jinit_EmailInfo_1( l_storeAdminBasicEmailInfo )
            l_adminEmailInfo := EmailInfo():jinit_EmailInfo_1( l_adminBasicEmailInfo )
            l_userEmailEventNameData := UserEmailEventNameData_jcls():getInstance_1( Self:f_orderHistory:getStatus_0() )
            l_adminUserEmailEventHandler := AdminUserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_2( Self:f_abeClientInformation, l_userEmailEventNameData )
            l_storeAdminUserEmailEventHandler := StoreAdminUserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_3( l_userEmailEventNameData, Self:f_abeClientInformation, Self:f_storeFrontInterface )
            l_storeAdminUserEmailEventHandler:receiveEmailInfo_2( l_userEmailEventNameData, l_storeAdminEmailInfo )
            l_adminUserEmailEventHandler:receiveEmailInfo_2( l_userEmailEventNameData, l_adminEmailInfo )
        RECOVER USING jvcN74663
            IF ValType( jvcN74663 ) != "C"
                jvcN74663 := JR_Caught( jvcN74663 )
                IF JR_InstanceOf( jvcN74663, "Exception" )
                l_e := jvcN74663
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"emailAdmin", l_e )
            ENDIF
                ELSE
                    Break( jvcN74663 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD notifyUser_0() CLASS OrderStatusEmail
   LOCAL l_subject, l_textBody, l_basicEmailInfo, l_emailInfo, l_userEmailEventNameData, l_userEmailEventHandler, jvcN75670, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
                Self:f_logUtil:putF_3( e"Email User", Self, e"notifyUser()" )
            ENDIF
            l_subject := ( ( e"Order " + Self:f_orderHistory:getStatus_0() ) + e" Attempt" )
            l_textBody := ( ( ( e"Order attempt: " + Self:f_orderHistory:getId_0() ) + e" Preprocessing by: " ) + Self:f_user:getUserName_0() )
            l_basicEmailInfo := StoreEmailInfo():jinit_StoreEmailInfo_3( Self:f_storeFrontInterface, l_subject, l_textBody )
            l_emailInfo := EmailInfo():jinit_EmailInfo_1( l_basicEmailInfo )
            l_userEmailEventNameData := UserEmailEventNameData_jcls():getInstance_1( Self:f_orderHistory:getStatus_0() )
            l_userEmailEventHandler := UserEmailEventHandlerSingletons_jcls():getInstance_0():getInstance_3( Self:f_abeClientInformation, l_userEmailEventNameData, Self:f_user )
            l_userEmailEventHandler:receiveEmailInfo_2( l_userEmailEventNameData, l_emailInfo )
        RECOVER USING jvcN75670
            IF ValType( jvcN75670 ) != "C"
                jvcN75670 := JR_Caught( jvcN75670 )
                IF JR_InstanceOf( jvcN75670, "Exception" )
                l_e := jvcN75670
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGINGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"notifyUser", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN75670 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



