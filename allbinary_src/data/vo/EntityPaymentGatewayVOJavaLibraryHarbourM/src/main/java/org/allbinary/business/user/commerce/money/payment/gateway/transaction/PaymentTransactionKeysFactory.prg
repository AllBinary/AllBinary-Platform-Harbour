// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction
#include "hbclass.ch"

CREATE CLASS PaymentTransactionKeysFactory INHERIT JObject
   VAR f_TRXTYPE
   VAR f_TENDER
   VAR f_ACCT
   VAR f_EXPDATE
   VAR f_AMT
   VAR f_AUTHCODE
   VAR f_MICR
   VAR f_CHECKNUM
   VAR f_NAME
   VAR f_STREET
   VAR f_CITY
   VAR f_STATE
   VAR f_ZIP
   VAR f_DL
   VAR f_EMAIL
   VAR f_COMMENT1
   VAR f_COMMENT2
   VAR f_ORIGID
   VAR f_PONUM
   VAR f_DESC
   VAR f_DESC1TO4
   VAR f_INVNUM
   VAR f_SHIPTOZIP
   VAR f_SWIPE
   VAR f_TAXAMT
   VAR f_COMMCARD
   VAR f_DUTYAMT
   VAR f_FRIEGHTAMT
   VAR f_ORDERDATE
   VAR f_TAXEXEMPT
   VAR f_COUNTRYCODE
   VAR f_CUSTCODE
   VAR f_CVV2
   VAR f_ABA
   VAR f_ACCTTYPE
   VAR f_DISCOUNT
   VAR f_FIRSTNAME
   VAR f_LASTNAME
   VAR f_SHIPFROMZIP
   VAR f_PRENOTE
   VAR f_CHKTYPE
   VAR f_DOB
   VAR f_PHONENUM
   VAR f_SS
   VAR f_COMPANYNAME
   VAR f_COUNTRY
   VAR f_FREIGHTAMT
   VAR f_SHIPTOCITY
   VAR f_SHIPTOFIRSTNAME
   VAR f_SHIPTOLASTNAME
   VAR f_SHIPTOSTATE
   VAR f_SHIPTOSTREET
   VAR f_SPECIAL1
   VAR f_SPECIAL2
   VAR f_SPECIAL3
   VAR f_PARTNER
   VAR f_VENDOR
   VAR f_USER
   VAR f_PWD
   VAR f_CHKNUM
   VAR f_AVSADDR
   VAR f_AVSZIP
   VAR f_PNREF
   VAR f_RESPMSG
   VAR f_RESULT
   VAR f_ORIGRESULT
   VAR f_STATUS
   VAR f_FRAUDCODE
   VAR f_FRAUDMSG
   VAR f_ERRCODE
   VAR f_SCORE
   VAR f_REASON1
   VAR f_REASON2
   VAR f_REASON3
   VAR f_EXCEPTION1
   VAR f_EXCEPTION2
   VAR f_EXCEPTION3
   VAR f_EXCEPTION4
   VAR f_EXCEPTION5
   VAR f_EXCEPTION6
   VAR f_EXCEPTION7
   MESSAGE initFields_PaymentTransactionKeysFactory METHOD jm1()
   MESSAGE jinit_PaymentTransactionKeysFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS PaymentTransactionKeysFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PaymentTransactionKeysFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionKeysFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionKeysFactory_jstatics
    ::f_instance := PaymentTransactionKeysFactory():jinit_PaymentTransactionKeysFactory_0()
   RETURN Self

METHOD jm1() CLASS PaymentTransactionKeysFactory
   PaymentTransactionKeysFactory_jcls()
    ::f_TRXTYPE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"TRXTYPE" )
    ::f_TENDER := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"TENDER" )
    ::f_ACCT := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"ACCT" )
    ::f_EXPDATE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"EXPDATE" )
    ::f_AMT := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"AMT" )
    ::f_AUTHCODE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"AUTHCODE" )
    ::f_MICR := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"MICR" )
    ::f_CHECKNUM := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"CHECKNUM" )
    ::f_NAME := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"NAME" )
    ::f_STREET := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"STREET" )
    ::f_CITY := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"CITY" )
    ::f_STATE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"STATE" )
    ::f_ZIP := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"ZIP" )
    ::f_DL := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"DL" )
    ::f_EMAIL := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"EMAIL" )
    ::f_COMMENT1 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"COMMENT1" )
    ::f_COMMENT2 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"COMMENT2" )
    ::f_ORIGID := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"ORIGID" )
    ::f_PONUM := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"PONUM" )
    ::f_DESC := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"PaymentTransactionDESC" )
    ::f_DESC1TO4 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"DESC1TO4" )
    ::f_INVNUM := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"INVNUM" )
    ::f_SHIPTOZIP := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SHIPTOZIP" )
    ::f_SWIPE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SWIPE" )
    ::f_TAXAMT := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"TAXAMT" )
    ::f_COMMCARD := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"COMMCARD" )
    ::f_DUTYAMT := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"DUTYAMT" )
    ::f_FRIEGHTAMT := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"FRIEGHTAMT" )
    ::f_ORDERDATE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"ORDERDATE" )
    ::f_TAXEXEMPT := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"TAXEXEMPT" )
    ::f_COUNTRYCODE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"COUNTRYCODE" )
    ::f_CUSTCODE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"CUSTCODE" )
    ::f_CVV2 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"CVV2" )
    ::f_ABA := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"ABA" )
    ::f_ACCTTYPE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"ACCTTYPE" )
    ::f_DISCOUNT := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"DISCOUNT" )
    ::f_FIRSTNAME := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"FIRSTNAME" )
    ::f_LASTNAME := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"LASNAME" )
    ::f_SHIPFROMZIP := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SHIPFROMZIP" )
    ::f_PRENOTE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"PRENOTE" )
    ::f_CHKTYPE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"CHKTYPE" )
    ::f_DOB := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"DOB" )
    ::f_PHONENUM := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"PHONENUM" )
    ::f_SS := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SS" )
    ::f_COMPANYNAME := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"COMPANYNAME" )
    ::f_COUNTRY := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"COUNTRY" )
    ::f_FREIGHTAMT := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"FREIGHTAMT" )
    ::f_SHIPTOCITY := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SHIPTOCITY" )
    ::f_SHIPTOFIRSTNAME := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SHIPTOFIRSTNAME" )
    ::f_SHIPTOLASTNAME := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SHIPTOLASTNAME" )
    ::f_SHIPTOSTATE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SHIPTOSTATE" )
    ::f_SHIPTOSTREET := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SHIPTOSTREET" )
    ::f_SPECIAL1 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SPECIAL1" )
    ::f_SPECIAL2 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SPECIAL2" )
    ::f_SPECIAL3 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SPECIAL3" )
    ::f_PARTNER := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"PARTNER" )
    ::f_VENDOR := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"VENDOR" )
    ::f_USER := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"USER" )
    ::f_PWD := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"PWD" )
    ::f_CHKNUM := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"CHKNUM" )
    ::f_AVSADDR := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"AVSADDR" )
    ::f_AVSZIP := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"AVSZIP" )
    ::f_PNREF := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"PNREF" )
    ::f_RESPMSG := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"RESPMSG" )
    ::f_RESULT := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"RESULT" )
    ::f_ORIGRESULT := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"ORIGRESULT" )
    ::f_STATUS := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"STATUS" )
    ::f_FRAUDCODE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"FRAUDCODE" )
    ::f_FRAUDMSG := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"FRAUDMSG" )
    ::f_ERRCODE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"ERRCODE" )
    ::f_SCORE := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"SCORE" )
    ::f_REASON1 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"REASON1" )
    ::f_REASON2 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"REASON2" )
    ::f_REASON3 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"REASON3" )
    ::f_EXCEPTION1 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"EXCEPTION1" )
    ::f_EXCEPTION2 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"EXCEPTION2" )
    ::f_EXCEPTION3 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"EXCEPTION3" )
    ::f_EXCEPTION4 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"EXCEPTION4" )
    ::f_EXCEPTION5 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"EXCEPTION5" )
    ::f_EXCEPTION6 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"EXCEPTION6" )
    ::f_EXCEPTION7 := PaymentTransactionKeys():jinit_PaymentTransactionKeys_1( e"EXCEPTION7" )
   RETURN Self

METHOD jm2() CLASS PaymentTransactionKeysFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentTransactionKeysFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PaymentTransactionKeysFactory_jstatics
        RETURN PaymentTransactionKeysFactory_jcls():f_instance



