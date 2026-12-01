// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment
#include "hbclass.ch"

CREATE CLASS JPayment INHERIT JObject
   VAR f_name
   VAR f_expiration
   VAR f_encryption
   VAR f_number
   VAR f_id
   VAR f_type
   VAR f_tenderType
   VAR f_transactionType
   VAR f_aba
   VAR f_account
   VAR f_accountType
   VAR f_authorizationCode
   VAR f_checkNumber
   VAR f_checkType
   VAR f_driversLicense
   VAR f_magneticInkCheckReader
   VAR f_isDefault INIT .F.
   METHOD initFields_JPayment()
   METHOD jifaces()
   METHOD jinit_JPayment_1_HashMap(l_payment)
   METHOD jinit_JPayment_1_ServletRequest(l_request)
   METHOD jinit_JPayment_0()
   METHOD isValid_0()
   METHOD setTenderType_1(l_value)
   METHOD setTransactionType_1(l_value)
   METHOD setAuthorizationCode_1(l_value)
   METHOD setCheckType_1(l_value)
   METHOD setCheckNumber_1(l_value)
   METHOD setDriversLicense_1(l_value)
   METHOD setMagneticInkCheckReader_1(l_value)
   METHOD setAba_1(l_value)
   METHOD setAccountType_1(l_value)
   METHOD setName_1(l_value)
   METHOD setType_1(l_value)
   METHOD setExpiration_1(l_value)
   METHOD setNumber_1(l_value)
   METHOD getId_0()
   METHOD getName_0()
   METHOD getType_0()
   METHOD getExpiration_0()
   METHOD getEncryption_0()
   METHOD getNumber_0()
   METHOD getTenderType_0()
   METHOD getTransactionType_0()
   METHOD getAba_0()
   METHOD getAccount_0()
   METHOD getAccountType_0()
   METHOD getAuthorizationCode_0()
   METHOD getCheckNumber_0()
   METHOD getCheckType_0()
   METHOD getDriversLicense_0()
   METHOD getMagneticInkCheckReader_0()
   METHOD getLastFour_0()
   METHOD isDefault_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD toXmlDoc_0()
   METHOD view_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD jinit_JPayment_1(a1)
ENDCLASS

CREATE CLASS JPayment_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION JPayment_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JPayment_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JPayment_jstatics
   RETURN Self

METHOD initFields_JPayment() CLASS JPayment
   JPayment_jcls()
    ::f_isDefault := .F.
   RETURN Self

METHOD jifaces() CLASS JPayment
   RETURN " PaymentInterface DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_JPayment_1_HashMap(l_payment) CLASS JPayment
   LOCAL l_def
   ::JObject:jinit_JObject_0()
   ::initFields_JPayment()
        Self:f_name := l_payment:get_1( PaymentData_jcls():f_NAME )
        Self:f_type := l_payment:get_1( PaymentData_jcls():f_TYPE )
        Self:f_expiration := l_payment:get_1( PaymentData_jcls():f_EXPIRATION )
        Self:f_encryption := l_payment:get_1( EntryData_jcls():getInstance_0():f_ENCRYPTION )
        Self:f_number := SuperCrypt():jinit_SuperCrypt_1( Self:f_encryption:intValue_0() ):decrypt_1( l_payment:get_1( PaymentData_jcls():f_NUMBER ) )
        Self:f_id := l_payment:get_1( PaymentData_jcls():f_ID )
        l_def := l_payment:get_1( EntryData_jcls():getInstance_0():f_DEFAULT )
        IF ( ( l_def != NIL ) .AND. ( l_def:compareTo_1( EntryData_jcls():getInstance_0():f_DEFAULT ) == 0 ) )
            Self:f_isDefault := .T.
        ELSE
            Self:f_isDefault := .F.
        ENDIF
        Self:f_tenderType := l_payment:get_1( PaymentData_jcls():f_TENDERTYPE )
        Self:f_transactionType := l_payment:get_1( PaymentData_jcls():f_TRANSACTIONTYPE )
        Self:f_aba := l_payment:get_1( PaymentData_jcls():f_ABA )
        Self:f_account := l_payment:get_1( PaymentData_jcls():f_ACCOUNT )
        Self:f_accountType := l_payment:get_1( PaymentData_jcls():f_ACCOUNTTYPE )
        Self:f_authorizationCode := l_payment:get_1( PaymentData_jcls():f_AUTHORIZATIONCODE )
        Self:f_checkNumber := l_payment:get_1( PaymentData_jcls():f_CHECKNUMBER )
        Self:f_checkType := l_payment:get_1( PaymentData_jcls():f_CHECKTYPE )
        Self:f_driversLicense := l_payment:get_1( PaymentData_jcls():f_DRIVERSLICENSE )
        Self:f_magneticInkCheckReader := l_payment:get_1( PaymentData_jcls():f_MAGNETICINKCHECKREADER )
   RETURN Self

    
METHOD jinit_JPayment_1_ServletRequest(l_request) CLASS JPayment
   ::JObject:jinit_JObject_0()
   ::initFields_JPayment()
        Self:f_name := l_request:getParameter_1( PaymentData_jcls():f_NAME )
        Self:f_type := l_request:getParameter_1( PaymentData_jcls():f_TYPE )
        Self:f_expiration := l_request:getParameter_1( PaymentData_jcls():f_EXPIRATION )
        Self:f_number := l_request:getParameter_1( PaymentData_jcls():f_NUMBER )
        Self:f_tenderType := l_request:getParameter_1( PaymentData_jcls():f_TENDERTYPE )
        Self:f_transactionType := l_request:getParameter_1( PaymentData_jcls():f_TRANSACTIONTYPE )
        Self:f_aba := l_request:getParameter_1( PaymentData_jcls():f_ABA )
        Self:f_account := l_request:getParameter_1( PaymentData_jcls():f_ACCOUNT )
        Self:f_accountType := l_request:getParameter_1( PaymentData_jcls():f_ACCOUNTTYPE )
        Self:f_authorizationCode := l_request:getParameter_1( PaymentData_jcls():f_AUTHORIZATIONCODE )
        Self:f_checkNumber := l_request:getParameter_1( PaymentData_jcls():f_CHECKNUMBER )
        Self:f_checkType := l_request:getParameter_1( PaymentData_jcls():f_CHECKTYPE )
        Self:f_driversLicense := l_request:getParameter_1( PaymentData_jcls():f_DRIVERSLICENSE )
        Self:f_magneticInkCheckReader := l_request:getParameter_1( PaymentData_jcls():f_MAGNETICINKCHECKREADER )
   RETURN Self

    
METHOD jinit_JPayment_0() CLASS JPayment
   ::JObject:jinit_JObject_0()
   ::initFields_JPayment()
   RETURN Self

    
METHOD isValid_0() CLASS JPayment
   LOCAL l_stringUtil, l_aFalse
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_aFalse := .F.
        IF ( ( Self:f_name == NIL ) .OR. ( Self:f_name:compareTo_1( l_stringUtil:f_EMPTY_STRING ) == 0 ) )
            RETURN l_aFalse
        ENDIF
        IF ( ( Self:f_type == NIL ) .OR. ( Self:f_type:compareTo_1( l_stringUtil:f_EMPTY_STRING ) == 0 ) )
            RETURN l_aFalse
        ENDIF
        IF ( ( Self:f_expiration == NIL ) .OR. ( Self:f_expiration:compareTo_1( l_stringUtil:f_EMPTY_STRING ) == 0 ) )
            RETURN l_aFalse
        ENDIF
        IF ( ( Self:f_number == NIL ) .OR. ( Self:f_number:compareTo_1( l_stringUtil:f_EMPTY_STRING ) == 0 ) )
            RETURN l_aFalse
        ENDIF
        IF ( Self:f_number:length_0() > CreditCardType_jcls():f_MAXLEN )
            RETURN l_aFalse
        ENDIF
        RETURN .T.

    
METHOD setTenderType_1(l_value) CLASS JPayment
        Self:f_tenderType := l_value
    RETURN NIL

    
METHOD setTransactionType_1(l_value) CLASS JPayment
        Self:f_transactionType := l_value
    RETURN NIL

    
METHOD setAuthorizationCode_1(l_value) CLASS JPayment
        Self:f_authorizationCode := l_value
    RETURN NIL

    
METHOD setCheckType_1(l_value) CLASS JPayment
        Self:f_checkType := l_value
    RETURN NIL

    
METHOD setCheckNumber_1(l_value) CLASS JPayment
        Self:f_checkNumber := l_value
    RETURN NIL

    
METHOD setDriversLicense_1(l_value) CLASS JPayment
        Self:f_driversLicense := l_value
    RETURN NIL

    
METHOD setMagneticInkCheckReader_1(l_value) CLASS JPayment
        Self:f_magneticInkCheckReader := l_value
    RETURN NIL

    
METHOD setAba_1(l_value) CLASS JPayment
        Self:f_aba := l_value
    RETURN NIL

    
METHOD setAccountType_1(l_value) CLASS JPayment
        Self:f_accountType := l_value
    RETURN NIL

    
METHOD setName_1(l_value) CLASS JPayment
        Self:f_name := l_value
    RETURN NIL

    
METHOD setType_1(l_value) CLASS JPayment
        Self:f_type := l_value
    RETURN NIL

    
METHOD setExpiration_1(l_value) CLASS JPayment
        Self:f_expiration := l_value
    RETURN NIL

    
METHOD setNumber_1(l_value) CLASS JPayment
        Self:f_number := l_value
    RETURN NIL

    
METHOD getId_0() CLASS JPayment
        RETURN Self:f_id

    
METHOD getName_0() CLASS JPayment
        RETURN Self:f_name

    
METHOD getType_0() CLASS JPayment
        RETURN Self:f_type

    
METHOD getExpiration_0() CLASS JPayment
        RETURN Self:f_expiration

    
METHOD getEncryption_0() CLASS JPayment
        RETURN Self:f_encryption

    
METHOD getNumber_0() CLASS JPayment
        RETURN Self:f_number

    
METHOD getTenderType_0() CLASS JPayment
        RETURN Self:f_tenderType

    
METHOD getTransactionType_0() CLASS JPayment
        RETURN Self:f_transactionType

    
METHOD getAba_0() CLASS JPayment
        RETURN Self:f_aba

    
METHOD getAccount_0() CLASS JPayment
        RETURN Self:f_account

    
METHOD getAccountType_0() CLASS JPayment
        RETURN Self:f_accountType

    
METHOD getAuthorizationCode_0() CLASS JPayment
        RETURN Self:f_authorizationCode

    
METHOD getCheckNumber_0() CLASS JPayment
        RETURN Self:f_checkNumber

    
METHOD getCheckType_0() CLASS JPayment
        RETURN Self:f_checkType

    
METHOD getDriversLicense_0() CLASS JPayment
        RETURN Self:f_driversLicense

    
METHOD getMagneticInkCheckReader_0() CLASS JPayment
        RETURN Self:f_magneticInkCheckReader

    
METHOD getLastFour_0() CLASS JPayment
        IF ( ( Self:f_number:length_0() > PaymentData_jcls():f_MIN ) .AND. ( Self:f_number:length_0() <= PaymentData_jcls():f_MAX ) )
            RETURN Self:f_number:substring_1( JR_I32( Self:f_number:length_0() - 4 ) )
        ELSE
            RETURN e"Invalid #"
        ENDIF
    RETURN NIL

    
METHOD isDefault_0() CLASS JPayment
        RETURN Self:f_isDefault

    
METHOD toHashMap_0() CLASS JPayment
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( PaymentData_jcls():f_NAME, Self:f_name )
        l_hashMap:put_2( PaymentData_jcls():f_TYPE, Self:f_type )
        l_hashMap:put_2( PaymentData_jcls():f_EXPIRATION, Self:f_expiration )
        l_hashMap:put_2( PaymentData_jcls():f_NUMBER, ::getLastFour_0() )
        l_hashMap:put_2( PaymentData_jcls():f_TENDERTYPE, Self:f_tenderType )
        l_hashMap:put_2( PaymentData_jcls():f_TRANSACTIONTYPE, Self:f_transactionType )
        l_hashMap:put_2( PaymentData_jcls():f_ABA, Self:f_aba )
        l_hashMap:put_2( PaymentData_jcls():f_ACCOUNT, Self:f_account )
        l_hashMap:put_2( PaymentData_jcls():f_ACCOUNTTYPE, Self:f_accountType )
        l_hashMap:put_2( PaymentData_jcls():f_AUTHORIZATIONCODE, Self:f_authorizationCode )
        l_hashMap:put_2( PaymentData_jcls():f_CHECKNUMBER, Self:f_checkNumber )
        l_hashMap:put_2( PaymentData_jcls():f_DRIVERSLICENSE, Self:f_driversLicense )
        l_hashMap:put_2( PaymentData_jcls():f_MAGNETICINKCHECKREADER, Self:f_magneticInkCheckReader )
        IF Self:f_isDefault
            l_hashMap:put_2( EntryData_jcls():getInstance_0():f_DEFAULT, EntryData_jcls():getInstance_0():f_DEFAULT )
        ELSE
            l_hashMap:put_2( EntryData_jcls():getInstance_0():f_DEFAULT, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ENDIF
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS JPayment
   LOCAL l_hashMap, l_node
        l_hashMap := ::toHashMap_0()
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, PaymentData_jcls():f_PAYMENT, l_hashMap )
        RETURN l_node

    
METHOD toXmlDoc_0() CLASS JPayment
        RETURN NIL

    
METHOD view_0() CLASS JPayment
        RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS JPayment
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS JPayment
        RETURN NIL

    
METHOD validationInfo_0() CLASS JPayment
        RETURN NIL


METHOD jinit_JPayment_1(a1) CLASS JPayment
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_JPayment_1_HashMap(a1)
    ENDIF
    IF JR_IsA(a1, "ServletRequest")
        RETURN ::jinit_JPayment_1_ServletRequest(a1)
    ENDIF
    RETURN ::jinit_JPayment_1_HashMap(a1)


