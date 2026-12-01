// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGateway INHERIT JObject
   VAR f_storeName
   VAR f_name
   VAR f_enable
   VAR f_paymentMethod
   VAR f_mode
   VAR f_testProtocol
   VAR f_testServer
   VAR f_testPort
   VAR f_testPath
   VAR f_serverProtocol
   VAR f_server
   VAR f_serverPort
   VAR f_serverPath
   VAR f_timeout
   VAR f_userName
   VAR f_password
   VAR f_proxyProtocol
   VAR f_proxyServer
   VAR f_proxyPort
   VAR f_proxyPath
   VAR f_proxyUserName
   VAR f_proxyPassword
   VAR f_proxyTimeout
   VAR f_special1
   VAR f_special2
   VAR f_special3
   VAR f_special4
   VAR f_special5
   VAR f_special6
   VAR f_special7
   VAR f_special8
   VAR f_special9
   VAR f_lastModified
   VAR f_timeEntered
   METHOD initFields_PaymentGateway()
   METHOD jifaces()
   METHOD jinit_PaymentGateway_1(l_hashMap)
   METHOD getFormData_1(l_hashMap)
   METHOD getStoreName_0()
   METHOD getName_0()
   METHOD getEnable_0()
   METHOD getPaymentMethod_0()
   METHOD getMode_0()
   METHOD getTestProtocol_0()
   METHOD getTestServer_0()
   METHOD getTestPort_0()
   METHOD getTestPath_0()
   METHOD getServerProtocol_0()
   METHOD getServer_0()
   METHOD getServerPort_0()
   METHOD getServerPath_0()
   METHOD getUserName_0()
   METHOD getPassword_0()
   METHOD getProxyProtocol_0()
   METHOD getProxyServer_0()
   METHOD getProxyPath_0()
   METHOD getProxyPort_0()
   METHOD getProxyUserName_0()
   METHOD getProxyPassword_0()
   METHOD getTimeout_0()
   METHOD getProxyTimeout_0()
   METHOD getSpecial1_0()
   METHOD getSpecial2_0()
   METHOD getSpecial3_0()
   METHOD getSpecial4_0()
   METHOD getSpecial5_0()
   METHOD getSpecial6_0()
   METHOD getSpecial7_0()
   METHOD getSpecial8_0()
   METHOD getSpecial9_0()
   METHOD getLastModified_0()
   METHOD getTimeEntered_0()
   METHOD setEnable_1(l_value)
   METHOD setStoreName_1(l_value)
   METHOD setName_1(l_value)
   METHOD setPaymentMethod_1(l_value)
   METHOD setMode_1(l_value)
   METHOD setTestProtocol_1(l_value)
   METHOD setTestServer_1(l_value)
   METHOD setTestPort_1(l_value)
   METHOD setTestPath_1(l_value)
   METHOD setServerProtocol_1(l_value)
   METHOD setServer_1(l_value)
   METHOD setServerPort_1(l_value)
   METHOD setServerPath_1(l_value)
   METHOD setTimeout_1(l_value)
   METHOD setUserName_1(l_value)
   METHOD setPassword_1(l_value)
   METHOD setProxyProtocol_1(l_value)
   METHOD setProxyServer_1(l_value)
   METHOD setProxyPort_1(l_value)
   METHOD setProxyPath_1(l_value)
   METHOD setProxyUserName_1(l_value)
   METHOD setProxyPassword_1(l_value)
   METHOD setProxyTimeout_1(l_value)
   METHOD setSpecial1_1(l_value)
   METHOD setSpecial2_1(l_value)
   METHOD setSpecial3_1(l_value)
   METHOD setSpecial4_1(l_value)
   METHOD setSpecial5_1(l_value)
   METHOD setSpecial6_1(l_value)
   METHOD setSpecial7_1(l_value)
   METHOD setSpecial8_1(l_value)
   METHOD setSpecial9_1(l_value)
   METHOD setLastModified_1(l_value)
   METHOD setTimeEntered_1(l_value)
   METHOD toHashMap_0()
   METHOD toHashMap_1(l_isEncrypted)
   METHOD toVector_0()
   METHOD toVector_1(l_isEncrypted)
   METHOD getKey_0()
ENDCLASS

CREATE CLASS PaymentGateway_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGateway_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGateway_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGateway_jstatics
   RETURN Self

METHOD initFields_PaymentGateway() CLASS PaymentGateway
   PaymentGateway_jcls()
   RETURN Self

METHOD jifaces() CLASS PaymentGateway
   RETURN " PaymentGatewayInterface " + ::JObject:jifaces()

    
METHOD jinit_PaymentGateway_1(l_hashMap) CLASS PaymentGateway
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentGateway()
        ::getFormData_1( l_hashMap )
   RETURN Self

    
METHOD getFormData_1(l_hashMap) CLASS PaymentGateway
   LOCAL l_stringUtil, l_empty
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_empty := l_stringUtil:f_EMPTY_STRING
        Self:f_storeName := l_hashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME:toString_0() )
        Self:f_name := l_hashMap:get_1( PaymentGatewayData_jcls():f_NAME:toString_0() )
        Self:f_enable := l_stringUtil:getNonNull_1( l_hashMap:get_1( EntryData_jcls():getInstance_0():f_ENABLE:toString_0() ) )
        Self:f_paymentMethod := l_stringUtil:getNonNull_1( l_hashMap:get_1( PaymentData_jcls():f_METHOD:toString_0() ) )
        Self:f_mode := l_stringUtil:getNonNull_1( l_hashMap:get_1( PaymentGatewayData_jcls():f_MODE:toString_0() ) )
        Self:f_testProtocol := l_stringUtil:getNonNull_1( l_hashMap:get_1( PaymentGatewayData_jcls():f_TESTPROTOCOL:toString_0() ) )
        Self:f_testServer := l_stringUtil:getNonNull_1( l_hashMap:get_1( PaymentGatewayData_jcls():f_TESTSERVER:toString_0() ) )
        Self:f_testPort := l_stringUtil:getNonNull_1( l_hashMap:get_1( PaymentGatewayData_jcls():f_TESTPORT:toString_0() ) )
        Self:f_testPath := l_hashMap:get_1( PaymentGatewayData_jcls():f_TESTPATH:toString_0() )
        IF ( Self:f_testPath == NIL )
            Self:f_testPath := l_empty
        ENDIF
        Self:f_serverProtocol := l_hashMap:get_1( PaymentGatewayData_jcls():f_SERVERPROTOCOL:toString_0() )
        IF ( Self:f_serverProtocol == NIL )
            Self:f_serverProtocol := l_empty
        ENDIF
        Self:f_server := l_hashMap:get_1( PaymentGatewayData_jcls():f_SERVER:toString_0() )
        IF ( Self:f_server == NIL )
            Self:f_server := l_empty
        ENDIF
        Self:f_serverPort := l_hashMap:get_1( PaymentGatewayData_jcls():f_SERVERPORT:toString_0() )
        IF ( Self:f_serverPort == NIL )
            Self:f_serverPort := l_empty
        ENDIF
        Self:f_serverPath := l_hashMap:get_1( PaymentGatewayData_jcls():f_SERVERPATH:toString_0() )
        IF ( Self:f_serverPath == NIL )
            Self:f_serverPath := l_empty
        ENDIF
        Self:f_userName := l_hashMap:get_1( UserData_jcls():f_USERNAME:toString_0() )
        IF ( Self:f_userName == NIL )
            Self:f_userName := l_empty
        ENDIF
        Self:f_password := l_hashMap:get_1( UserData_jcls():f_PASSWORD:toString_0() )
        IF ( Self:f_password == NIL )
            Self:f_password := l_empty
        ENDIF
        Self:f_timeout := l_hashMap:get_1( PaymentGatewayData_jcls():f_TIMEOUT:toString_0() )
        IF ( Self:f_timeout == NIL )
            Self:f_timeout := l_empty
        ENDIF
        Self:f_proxyProtocol := l_hashMap:get_1( PaymentGatewayData_jcls():f_PROXYPROTOCOL:toString_0() )
        IF ( Self:f_proxyProtocol == NIL )
            Self:f_proxyProtocol := l_empty
        ENDIF
        Self:f_proxyServer := l_hashMap:get_1( PaymentGatewayData_jcls():f_PROXYSERVER:toString_0() )
        IF ( Self:f_proxyServer == NIL )
            Self:f_proxyServer := l_empty
        ENDIF
        Self:f_proxyPort := l_hashMap:get_1( PaymentGatewayData_jcls():f_PROXYPORT:toString_0() )
        IF ( Self:f_proxyPort == NIL )
            Self:f_proxyPort := l_empty
        ENDIF
        Self:f_proxyPath := l_hashMap:get_1( PaymentGatewayData_jcls():f_PROXYPATH:toString_0() )
        IF ( Self:f_proxyPath == NIL )
            Self:f_proxyPath := l_empty
        ENDIF
        Self:f_proxyUserName := l_hashMap:get_1( PaymentGatewayData_jcls():f_PROXYUSERNAME:toString_0() )
        IF ( Self:f_proxyUserName == NIL )
            Self:f_proxyUserName := l_empty
        ENDIF
        Self:f_proxyPassword := l_hashMap:get_1( PaymentGatewayData_jcls():f_PROXYPASSWORD:toString_0() )
        IF ( Self:f_proxyPassword == NIL )
            Self:f_proxyPassword := l_empty
        ENDIF
        Self:f_proxyTimeout := l_hashMap:get_1( PaymentGatewayData_jcls():f_PROXYTIMEOUT:toString_0() )
        IF ( Self:f_proxyTimeout == NIL )
            Self:f_proxyTimeout := l_empty
        ENDIF
        Self:f_special1 := l_hashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL1:toString_0() )
        IF ( Self:f_special1 == NIL )
            Self:f_special1 := l_empty
        ENDIF
        Self:f_special2 := l_hashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL2:toString_0() )
        IF ( Self:f_special2 == NIL )
            Self:f_special2 := l_empty
        ENDIF
        Self:f_special3 := l_hashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL3:toString_0() )
        IF ( Self:f_special3 == NIL )
            Self:f_special3 := l_empty
        ENDIF
        Self:f_special4 := l_hashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL4:toString_0() )
        IF ( Self:f_special4 == NIL )
            Self:f_special4 := l_empty
        ENDIF
        Self:f_special5 := l_hashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL5:toString_0() )
        IF ( Self:f_special5 == NIL )
            Self:f_special5 := l_empty
        ENDIF
        Self:f_special6 := l_hashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL6:toString_0() )
        IF ( Self:f_special6 == NIL )
            Self:f_special6 := l_empty
        ENDIF
        Self:f_special7 := l_hashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL7:toString_0() )
        IF ( Self:f_special7 == NIL )
            Self:f_special7 := l_empty
        ENDIF
        Self:f_special8 := l_hashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL8:toString_0() )
        IF ( Self:f_special8 == NIL )
            Self:f_special8 := l_empty
        ENDIF
        Self:f_special9 := l_hashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL9:toString_0() )
        IF ( Self:f_special9 == NIL )
            Self:f_special9 := l_empty
        ENDIF
        Self:f_lastModified := l_hashMap:get_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED:toString_0() )
        IF ( Self:f_lastModified == NIL )
            Self:f_lastModified := l_empty
        ENDIF
        Self:f_timeEntered := l_hashMap:get_1( EntryData_jcls():getInstance_0():f_TIMECREATED:toString_0() )
        IF ( Self:f_timeEntered == NIL )
            Self:f_timeEntered := l_empty
        ENDIF
    RETURN NIL

    
METHOD getStoreName_0() CLASS PaymentGateway
        RETURN Self:f_storeName

    
METHOD getName_0() CLASS PaymentGateway
        RETURN Self:f_name

    
METHOD getEnable_0() CLASS PaymentGateway
        RETURN Self:f_enable

    
METHOD getPaymentMethod_0() CLASS PaymentGateway
        RETURN Self:f_paymentMethod

    
METHOD getMode_0() CLASS PaymentGateway
        RETURN Self:f_mode

    
METHOD getTestProtocol_0() CLASS PaymentGateway
        RETURN Self:f_testProtocol

    
METHOD getTestServer_0() CLASS PaymentGateway
        RETURN Self:f_testServer

    
METHOD getTestPort_0() CLASS PaymentGateway
        RETURN Self:f_testPort

    
METHOD getTestPath_0() CLASS PaymentGateway
        RETURN Self:f_testPath

    
METHOD getServerProtocol_0() CLASS PaymentGateway
        RETURN Self:f_serverProtocol

    
METHOD getServer_0() CLASS PaymentGateway
        RETURN Self:f_server

    
METHOD getServerPort_0() CLASS PaymentGateway
        RETURN Self:f_serverPort

    
METHOD getServerPath_0() CLASS PaymentGateway
        RETURN Self:f_serverPath

    
METHOD getUserName_0() CLASS PaymentGateway
        RETURN Self:f_userName

    
METHOD getPassword_0() CLASS PaymentGateway
        RETURN Self:f_password

    
METHOD getProxyProtocol_0() CLASS PaymentGateway
        RETURN Self:f_proxyProtocol

    
METHOD getProxyServer_0() CLASS PaymentGateway
        RETURN Self:f_proxyServer

    
METHOD getProxyPath_0() CLASS PaymentGateway
        RETURN Self:f_proxyPath

    
METHOD getProxyPort_0() CLASS PaymentGateway
        RETURN Self:f_proxyPort

    
METHOD getProxyUserName_0() CLASS PaymentGateway
        RETURN Self:f_proxyUserName

    
METHOD getProxyPassword_0() CLASS PaymentGateway
        RETURN Self:f_proxyPassword

    
METHOD getTimeout_0() CLASS PaymentGateway
        RETURN Self:f_timeout

    
METHOD getProxyTimeout_0() CLASS PaymentGateway
        RETURN Self:f_proxyTimeout

    
METHOD getSpecial1_0() CLASS PaymentGateway
        RETURN Self:f_special1

    
METHOD getSpecial2_0() CLASS PaymentGateway
        RETURN Self:f_special2

    
METHOD getSpecial3_0() CLASS PaymentGateway
        RETURN Self:f_special3

    
METHOD getSpecial4_0() CLASS PaymentGateway
        RETURN Self:f_special4

    
METHOD getSpecial5_0() CLASS PaymentGateway
        RETURN Self:f_special5

    
METHOD getSpecial6_0() CLASS PaymentGateway
        RETURN Self:f_special6

    
METHOD getSpecial7_0() CLASS PaymentGateway
        RETURN Self:f_special7

    
METHOD getSpecial8_0() CLASS PaymentGateway
        RETURN Self:f_special8

    
METHOD getSpecial9_0() CLASS PaymentGateway
        RETURN Self:f_special9

    
METHOD getLastModified_0() CLASS PaymentGateway
        RETURN Self:f_lastModified

    
METHOD getTimeEntered_0() CLASS PaymentGateway
        RETURN Self:f_timeEntered

    
METHOD setEnable_1(l_value) CLASS PaymentGateway
        Self:f_enable := l_value
    RETURN NIL

    
METHOD setStoreName_1(l_value) CLASS PaymentGateway
        Self:f_storeName := l_value
    RETURN NIL

    
METHOD setName_1(l_value) CLASS PaymentGateway
        Self:f_name := l_value
    RETURN NIL

    
METHOD setPaymentMethod_1(l_value) CLASS PaymentGateway
        Self:f_paymentMethod := l_value
    RETURN NIL

    
METHOD setMode_1(l_value) CLASS PaymentGateway
        Self:f_mode := l_value
    RETURN NIL

    
METHOD setTestProtocol_1(l_value) CLASS PaymentGateway
        Self:f_testProtocol := l_value
    RETURN NIL

    
METHOD setTestServer_1(l_value) CLASS PaymentGateway
        Self:f_testServer := l_value
    RETURN NIL

    
METHOD setTestPort_1(l_value) CLASS PaymentGateway
        Self:f_testPort := l_value
    RETURN NIL

    
METHOD setTestPath_1(l_value) CLASS PaymentGateway
        Self:f_testPath := l_value
    RETURN NIL

    
METHOD setServerProtocol_1(l_value) CLASS PaymentGateway
        Self:f_serverProtocol := l_value
    RETURN NIL

    
METHOD setServer_1(l_value) CLASS PaymentGateway
        Self:f_server := l_value
    RETURN NIL

    
METHOD setServerPort_1(l_value) CLASS PaymentGateway
        Self:f_serverPort := l_value
    RETURN NIL

    
METHOD setServerPath_1(l_value) CLASS PaymentGateway
        Self:f_serverPath := l_value
    RETURN NIL

    
METHOD setTimeout_1(l_value) CLASS PaymentGateway
        Self:f_timeout := l_value
    RETURN NIL

    
METHOD setUserName_1(l_value) CLASS PaymentGateway
        Self:f_userName := l_value
    RETURN NIL

    
METHOD setPassword_1(l_value) CLASS PaymentGateway
        Self:f_password := l_value
    RETURN NIL

    
METHOD setProxyProtocol_1(l_value) CLASS PaymentGateway
        Self:f_proxyProtocol := l_value
    RETURN NIL

    
METHOD setProxyServer_1(l_value) CLASS PaymentGateway
        Self:f_proxyServer := l_value
    RETURN NIL

    
METHOD setProxyPort_1(l_value) CLASS PaymentGateway
        Self:f_proxyPort := l_value
    RETURN NIL

    
METHOD setProxyPath_1(l_value) CLASS PaymentGateway
        Self:f_proxyPath := l_value
    RETURN NIL

    
METHOD setProxyUserName_1(l_value) CLASS PaymentGateway
        Self:f_proxyUserName := l_value
    RETURN NIL

    
METHOD setProxyPassword_1(l_value) CLASS PaymentGateway
        Self:f_proxyPassword := l_value
    RETURN NIL

    
METHOD setProxyTimeout_1(l_value) CLASS PaymentGateway
        Self:f_proxyTimeout := l_value
    RETURN NIL

    
METHOD setSpecial1_1(l_value) CLASS PaymentGateway
        Self:f_special1 := l_value
    RETURN NIL

    
METHOD setSpecial2_1(l_value) CLASS PaymentGateway
        Self:f_special2 := l_value
    RETURN NIL

    
METHOD setSpecial3_1(l_value) CLASS PaymentGateway
        Self:f_special3 := l_value
    RETURN NIL

    
METHOD setSpecial4_1(l_value) CLASS PaymentGateway
        Self:f_special4 := l_value
    RETURN NIL

    
METHOD setSpecial5_1(l_value) CLASS PaymentGateway
        Self:f_special5 := l_value
    RETURN NIL

    
METHOD setSpecial6_1(l_value) CLASS PaymentGateway
        Self:f_special6 := l_value
    RETURN NIL

    
METHOD setSpecial7_1(l_value) CLASS PaymentGateway
        Self:f_special7 := l_value
    RETURN NIL

    
METHOD setSpecial8_1(l_value) CLASS PaymentGateway
        Self:f_special8 := l_value
    RETURN NIL

    
METHOD setSpecial9_1(l_value) CLASS PaymentGateway
        Self:f_special9 := l_value
    RETURN NIL

    
METHOD setLastModified_1(l_value) CLASS PaymentGateway
        Self:f_lastModified := l_value
    RETURN NIL

    
METHOD setTimeEntered_1(l_value) CLASS PaymentGateway
        Self:f_timeEntered := l_value
    RETURN NIL

    
METHOD toHashMap_0() CLASS PaymentGateway
        RETURN ::toHashMap_1( .T. )

    
METHOD toHashMap_1(l_isEncrypted) CLASS PaymentGateway
   LOCAL l_paymentGatewayHashMap, l_superCrypt
        l_paymentGatewayHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_paymentGatewayHashMap:put_2( EntryData_jcls():getInstance_0():f_ENABLE, Self:f_enable )
        l_paymentGatewayHashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME:toString_0(), Self:f_storeName )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_NAME:toString_0(), ::getName_0() )
        l_paymentGatewayHashMap:put_2( PaymentData_jcls():f_METHOD:toString_0(), Self:f_paymentMethod )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_MODE:toString_0(), Self:f_mode )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_TESTPROTOCOL:toString_0(), Self:f_testProtocol )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_TESTSERVER:toString_0(), Self:f_testServer )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_TESTPORT:toString_0(), Self:f_testPort )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_TESTPATH:toString_0(), Self:f_testPath )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SERVERPROTOCOL:toString_0(), Self:f_serverProtocol )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SERVER:toString_0(), Self:f_server )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SERVERPORT:toString_0(), Self:f_serverPort )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SERVERPATH:toString_0(), Self:f_serverPath )
        IF l_isEncrypted
            l_superCrypt := SuperCrypt():jinit_SuperCrypt_1( PaymentGatewayData_jcls():f_CRYPTNUM )
            l_paymentGatewayHashMap:put_2( UserData_jcls():f_USERNAME:toString_0(), l_superCrypt:encrypt_1( Self:f_userName ) )
            l_paymentGatewayHashMap:put_2( UserData_jcls():f_PASSWORD:toString_0(), l_superCrypt:encrypt_1( Self:f_password ) )
        ELSE
            l_paymentGatewayHashMap:put_2( UserData_jcls():f_USERNAME:toString_0(), Self:f_userName )
            l_paymentGatewayHashMap:put_2( UserData_jcls():f_PASSWORD:toString_0(), Self:f_password )
        ENDIF
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_TIMEOUT:toString_0(), Self:f_timeout )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_PROXYPROTOCOL:toString_0(), Self:f_proxyProtocol )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_PROXYSERVER:toString_0(), Self:f_proxyServer )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_PROXYPORT:toString_0(), Self:f_proxyPort )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_PROXYPATH:toString_0(), Self:f_proxyPath )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_PROXYUSERNAME:toString_0(), Self:f_proxyUserName )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_PROXYPASSWORD:toString_0(), Self:f_proxyPassword )
        l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_PROXYTIMEOUT:toString_0(), Self:f_proxyTimeout )
        IF l_isEncrypted
            l_superCrypt := SuperCrypt():jinit_SuperCrypt_1( PaymentGatewayData_jcls():f_CRYPTNUM )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL1:toString_0(), l_superCrypt:encrypt_1( Self:f_special1 ) )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL2:toString_0(), l_superCrypt:encrypt_1( Self:f_special2 ) )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL3:toString_0(), l_superCrypt:encrypt_1( Self:f_special3 ) )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL4:toString_0(), l_superCrypt:encrypt_1( Self:f_special4 ) )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL5:toString_0(), l_superCrypt:encrypt_1( Self:f_special5 ) )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL6:toString_0(), l_superCrypt:encrypt_1( Self:f_special6 ) )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL7:toString_0(), l_superCrypt:encrypt_1( Self:f_special7 ) )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL8:toString_0(), l_superCrypt:encrypt_1( Self:f_special8 ) )
        ELSE
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL1:toString_0(), Self:f_special1 )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL2:toString_0(), Self:f_special2 )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL3:toString_0(), Self:f_special3 )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL4:toString_0(), Self:f_special4 )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL5:toString_0(), Self:f_special5 )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL6:toString_0(), Self:f_special6 )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL7:toString_0(), Self:f_special7 )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL8:toString_0(), Self:f_special8 )
            l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL9:toString_0(), Self:f_special9 )
        ENDIF
        l_paymentGatewayHashMap:put_2( EntryData_jcls():getInstance_0():f_LASTMODIFIED:toString_0(), Self:f_lastModified )
        RETURN l_paymentGatewayHashMap

    
METHOD toVector_0() CLASS PaymentGateway
        RETURN ::toVector_1( .T. )

    
METHOD toVector_1(l_isEncrypted) CLASS PaymentGateway
   LOCAL l_updateVector, l_superCrypt
        l_updateVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_updateVector:add_1( Self:f_enable )
        l_updateVector:add_1( Self:f_storeName )
        l_updateVector:add_1( ::getName_0() )
        l_updateVector:add_1( Self:f_paymentMethod )
        l_updateVector:add_1( Self:f_mode )
        l_updateVector:add_1( Self:f_testProtocol )
        l_updateVector:add_1( Self:f_testServer )
        l_updateVector:add_1( Self:f_testPort )
        l_updateVector:add_1( Self:f_testPath )
        l_updateVector:add_1( Self:f_serverProtocol )
        l_updateVector:add_1( Self:f_server )
        l_updateVector:add_1( Self:f_serverPort )
        l_updateVector:add_1( Self:f_serverPath )
        IF l_isEncrypted
            l_superCrypt := SuperCrypt():jinit_SuperCrypt_1( PaymentGatewayData_jcls():f_CRYPTNUM )
            l_updateVector:add_1( l_superCrypt:encrypt_1( Self:f_userName ) )
            l_updateVector:add_1( l_superCrypt:encrypt_1( Self:f_password ) )
        ELSE
            l_updateVector:add_1( Self:f_userName )
            l_updateVector:add_1( Self:f_password )
        ENDIF
        l_updateVector:add_1( Self:f_timeout )
        l_updateVector:add_1( Self:f_proxyProtocol )
        l_updateVector:add_1( Self:f_proxyServer )
        l_updateVector:add_1( Self:f_proxyPort )
        l_updateVector:add_1( Self:f_proxyPath )
        l_updateVector:add_1( Self:f_proxyUserName )
        l_updateVector:add_1( Self:f_proxyPassword )
        l_updateVector:add_1( Self:f_proxyTimeout )
        IF l_isEncrypted
            l_superCrypt := SuperCrypt():jinit_SuperCrypt_1( PaymentGatewayData_jcls():f_CRYPTNUM )
            l_updateVector:add_1( l_superCrypt:encrypt_1( Self:f_special1 ) )
            l_updateVector:add_1( l_superCrypt:encrypt_1( Self:f_special2 ) )
            l_updateVector:add_1( l_superCrypt:encrypt_1( Self:f_special3 ) )
            l_updateVector:add_1( l_superCrypt:encrypt_1( Self:f_special4 ) )
            l_updateVector:add_1( l_superCrypt:encrypt_1( Self:f_special5 ) )
            l_updateVector:add_1( l_superCrypt:encrypt_1( Self:f_special6 ) )
            l_updateVector:add_1( l_superCrypt:encrypt_1( Self:f_special7 ) )
            l_updateVector:add_1( l_superCrypt:encrypt_1( Self:f_special8 ) )
            l_updateVector:add_1( l_superCrypt:encrypt_1( Self:f_special9 ) )
        ELSE
            l_updateVector:add_1( Self:f_special1 )
            l_updateVector:add_1( Self:f_special2 )
            l_updateVector:add_1( Self:f_special3 )
            l_updateVector:add_1( Self:f_special4 )
            l_updateVector:add_1( Self:f_special5 )
            l_updateVector:add_1( Self:f_special6 )
            l_updateVector:add_1( Self:f_special7 )
            l_updateVector:add_1( Self:f_special8 )
            l_updateVector:add_1( Self:f_special9 )
        ENDIF
        RETURN l_updateVector

    
METHOD getKey_0() CLASS PaymentGateway
        RETURN PaymentGatewayPrimaryKey():jinit_PaymentGatewayPrimaryKey_2( ::getStoreName_0(), ::getName_0() )



