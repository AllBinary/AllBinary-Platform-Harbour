// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayData INHERIT JObject
   VAR f_key
   METHOD initFields_PaymentGatewayData()
   METHOD jinit_PaymentGatewayData_1(l_value)
   METHOD toString_0()
ENDCLASS

CREATE CLASS PaymentGatewayData_jstatics
   VAR f_CRYPTNUM INIT 5
   VAR f_ID
   VAR f_NAME
   VAR f_VALUE
   VAR f_PAYMENTTRANSACTIONINTERFACEFAC_cad4cdca52
   VAR f_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE
   VAR f_MODE
   VAR f_SERVERPROTOCOL
   VAR f_SERVER
   VAR f_SERVERPORT
   VAR f_SERVERPATH
   VAR f_TESTPROTOCOL
   VAR f_TESTSERVER
   VAR f_TESTPORT
   VAR f_TESTPATH
   VAR f_TIMEOUT
   VAR f_PROXYPROTOCOL
   VAR f_PROXYSERVER
   VAR f_PROXYPATH
   VAR f_PROXYUSERNAME
   VAR f_PROXYPASSWORD
   VAR f_PROXYPORT
   VAR f_PROXYTIMEOUT
   VAR f_SPECIAL1
   VAR f_SPECIAL2
   VAR f_SPECIAL3
   VAR f_SPECIAL4
   VAR f_SPECIAL5
   VAR f_SPECIAL6
   VAR f_SPECIAL7
   VAR f_SPECIAL8
   VAR f_SPECIAL9
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayData_jstatics
    ::f_ID := PaymentGatewayData():jinit_PaymentGatewayData_1( e"PAYMENTGATEWAY_ID" )
    ::f_NAME := PaymentGatewayData():jinit_PaymentGatewayData_1( e"PAYMENTGATEWAY_NAME" )
    ::f_VALUE := PaymentGatewayData():jinit_PaymentGatewayData_1( e"PAYMENTGATEWAY_VALUE" )
    ::f_PAYMENTTRANSACTIONINTERFACEFAC_cad4cdca52 := PaymentGatewayData():jinit_PaymentGatewayData_1( e"PAYMENTGATEWAY_PAYMENTTRANSACTIO_6adaa9a2d4" )
    ::f_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE := PaymentGatewayData():jinit_PaymentGatewayData_1( e"PAYMENTGATEWAY_PAYMENTPROCESSORI_3c47c78a20" )
    ::f_MODE := PaymentGatewayData():jinit_PaymentGatewayData_1( e"MODE" )
    ::f_SERVERPROTOCOL := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SERVERPROTOCOL" )
    ::f_SERVER := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SERVER" )
    ::f_SERVERPORT := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SERVERPORT" )
    ::f_SERVERPATH := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SERVERPATH" )
    ::f_TESTPROTOCOL := PaymentGatewayData():jinit_PaymentGatewayData_1( e"TESTSERVERPROTOCOL" )
    ::f_TESTSERVER := PaymentGatewayData():jinit_PaymentGatewayData_1( e"TESTSERVER" )
    ::f_TESTPORT := PaymentGatewayData():jinit_PaymentGatewayData_1( e"TESTPORT" )
    ::f_TESTPATH := PaymentGatewayData():jinit_PaymentGatewayData_1( e"TESTSERVERPATH" )
    ::f_TIMEOUT := PaymentGatewayData():jinit_PaymentGatewayData_1( e"TIMEOUT" )
    ::f_PROXYPROTOCOL := PaymentGatewayData():jinit_PaymentGatewayData_1( e"PROXYPROTOCOL" )
    ::f_PROXYSERVER := PaymentGatewayData():jinit_PaymentGatewayData_1( e"PROXYSERVER" )
    ::f_PROXYPATH := PaymentGatewayData():jinit_PaymentGatewayData_1( e"PROXYPATH" )
    ::f_PROXYUSERNAME := PaymentGatewayData():jinit_PaymentGatewayData_1( e"PROXYUSERNAME" )
    ::f_PROXYPASSWORD := PaymentGatewayData():jinit_PaymentGatewayData_1( e"PROXYPASSWORD" )
    ::f_PROXYPORT := PaymentGatewayData():jinit_PaymentGatewayData_1( e"PROXYPORT" )
    ::f_PROXYTIMEOUT := PaymentGatewayData():jinit_PaymentGatewayData_1( e"PROXYTIMEOUT" )
    ::f_SPECIAL1 := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SPECIAL1" )
    ::f_SPECIAL2 := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SPECIAL2" )
    ::f_SPECIAL3 := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SPECIAL3" )
    ::f_SPECIAL4 := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SPECIAL4" )
    ::f_SPECIAL5 := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SPECIAL5" )
    ::f_SPECIAL6 := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SPECIAL6" )
    ::f_SPECIAL7 := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SPECIAL7" )
    ::f_SPECIAL8 := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SPECIAL8" )
    ::f_SPECIAL9 := PaymentGatewayData():jinit_PaymentGatewayData_1( e"SPECIAL9" )
   RETURN Self

METHOD initFields_PaymentGatewayData() CLASS PaymentGatewayData
   PaymentGatewayData_jcls()
   RETURN Self

    
METHOD jinit_PaymentGatewayData_1(l_value) CLASS PaymentGatewayData
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentGatewayData()
        Self:f_key := l_value
   RETURN Self

    
METHOD toString_0() CLASS PaymentGatewayData
        RETURN Self:f_key



