// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment
#include "hbclass.ch"

CREATE CLASS PaymentData INHERIT JObject
   METHOD initFields_PaymentData()
   METHOD jinit_PaymentData_0()
ENDCLASS

CREATE CLASS PaymentData_jstatics
   VAR f_MIN INIT 4
   VAR f_MAX INIT 19
   VAR f_ADDNEW INIT e"Add New Payment"
   VAR f_VIEW INIT e"View Payment"
   VAR f_SELECT INIT e"Select Payment"
   VAR f_CHANGE INIT e"Change Payment"
   VAR f_PAYMENT INIT e"PAYMENT"
   VAR f_METHOD INIT e"PAYMENT_METHOD"
   VAR f_ID INIT e"PAYMENT_ID"
   VAR f_NUMBER INIT e"PAYMENT_NUMBER"
   VAR f_NAME INIT e"PAYMENT_NAME"
   VAR f_TYPE INIT e"PAYMENT_TYPE"
   VAR f_EXPIRATION INIT e"PAYMENT_EXPIRATION"
   VAR f_TENDERTYPE INIT e"PAYMENT_TENDERTYPE"
   VAR f_TRANSACTIONTYPE INIT e"PAYMENT_TRANSACTIONTYPE"
   VAR f_ABA INIT e"PAYMENT_ABA"
   VAR f_ACCOUNT INIT e"PAYMENT_ACCOUNT"
   VAR f_ACCOUNTTYPE INIT e"PAYMENT_ACCOUNTTYPE"
   VAR f_AUTHORIZATIONCODE INIT e"PAYMENT_AUTHORIZATIONCODE"
   VAR f_CHECKNUMBER INIT e"PAYMENT_CHECKNUMBER"
   VAR f_CHECKTYPE INIT e"PAYMENT_CHECKTYPE"
   VAR f_DRIVERSLICENSE INIT e"PAYMENT_DRIVERSLICENSE"
   VAR f_MAGNETICINKCHECKREADER INIT e"PAYMENT_MAGNETICINKCHECKREADER"
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentData_jstatics
   RETURN Self

METHOD initFields_PaymentData() CLASS PaymentData
   PaymentData_jcls()
   RETURN Self

METHOD jinit_PaymentData_0() CLASS PaymentData
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentData()
   RETURN Self



