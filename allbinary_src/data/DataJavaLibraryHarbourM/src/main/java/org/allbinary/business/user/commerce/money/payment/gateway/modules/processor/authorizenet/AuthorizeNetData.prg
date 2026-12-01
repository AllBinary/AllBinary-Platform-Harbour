// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet
#include "hbclass.ch"

CREATE CLASS AuthorizeNetData INHERIT JObject
   METHOD initFields_AuthorizeNetData()
   METHOD jinit_AuthorizeNetData_0()
ENDCLASS

CREATE CLASS AuthorizeNetData_jstatics
   VAR f_X_LOGIN INIT e"x_login"
   VAR f_X_TRAN_KEY INIT e"x_tran_key"
   VAR f_X_VERSION INIT e"x_version"
   VAR f_X_TEST_REQUEST INIT e"x_test_request"
   VAR f_X_RELAY_RESPONSE INIT e"x_relay_response"
   VAR f_X_DUPLICATE_WINDOW INIT e"x_duplicate_window"
   VAR f_X_FIRST_NAME INIT e"x_first_name"
   VAR f_X_LAST_NAME INIT e"x_last_name"
   VAR f_X_COMPANY INIT e"x_company"
   VAR f_X_ADDRESS INIT e"x_address"
   VAR f_X_CITY INIT e"x_city"
   VAR f_X_STATE INIT e"x_state"
   VAR f_X_ZIP INIT e"x_zip"
   VAR f_X_COUNTRY INIT e"x_country"
   VAR f_X_PHONE INIT e"x_phone"
   VAR f_X_FAX INIT e"x_fax"
   VAR f_X_CUST_ID INIT e"x_cust_id"
   VAR f_X_CUSTOMER_IP INIT e"x_customer_ip"
   VAR f_X_CUSTOMER_TAX_ID INIT e"x_customer_tax_id"
   VAR f_X_EMAIL_CUSTOMER INIT e"x_email_customer"
   VAR f_X_EMAIL INIT e"x_email"
   VAR f_X_EMAIL_MERCHANT INIT e"x_email_merchant"
   VAR f_X_INVOICE_NUM INIT e"x_invoice_num"
   VAR f_X_DESCRIPTION INIT e"x_description"
   VAR f_X_SHIP_TO_FIRST_NAME INIT e"x_ship_to_first_name"
   VAR f_X_SHIP_TO_LAST_NAME INIT e"x_ship_to_last_name"
   VAR f_X_SHIP_TO_COMPANY INIT e"x_ship_to_company"
   VAR f_X_SHIP_TO_ADDRESS INIT e"x_ship_to_address"
   VAR f_X_SHIP_TO_CITY INIT e"x_ship_to_city"
   VAR f_X_SHIP_TO_STATE INIT e"x_ship_to_state"
   VAR f_X_SHIP_TO_ZIP INIT e"x_ship_to_zip"
   VAR f_X_SHIP_TO_COUNTRY INIT e"x_ship_to_country"
   VAR f_X_AMOUNT INIT e"x_amount"
   VAR f_X_CURRENCY_CODE INIT e"x_currency_code"
   VAR f_X_METHOD INIT e"x_method"
   VAR f_X_TYPE INIT e"x_type"
   VAR f_X_RECURRING_BILLING INIT e"x_recurring_billing"
   VAR f_X_BANK_ABA_CODE INIT e"x_bank_aba_code"
   VAR f_X_BANK_ACCT_NUM INIT e"x_bank_acct_num"
   VAR f_X_BANK_ACCT_TYPE INIT e"x_bank_acct_type"
   VAR f_X_BANK_NAME INIT e"x_bank_name"
   VAR f_X_BANK_ACCT_NAME INIT e"x_bank_acct_name"
   VAR f_X_ECHECK_TYPE INIT e"x_echeck_type"
   VAR f_X_CARD_NUM INIT e"x_card_num"
   VAR f_X_EXP_DATE INIT e"x_exp_date"
   VAR f_X_CARD_CODE INIT e"x_card_code"
   VAR f_X_TRANS_ID INIT e"x_trans_id"
   VAR f_X_AUTH_CODE INIT e"x_auth_code"
   VAR f_X_PO_NUM INIT e"x_po_num"
   VAR f_X_TAX INIT e"x_tax"
   VAR f_X_TAX_EXEMPT INIT e"x_tax_exempt"
   VAR f_X_FREIGHT INIT e"x_freight"
   VAR f_X_DUTY INIT e"x_duty"
   METHOD jclinit()
ENDCLASS

FUNCTION AuthorizeNetData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthorizeNetData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthorizeNetData_jstatics
   RETURN Self

METHOD initFields_AuthorizeNetData() CLASS AuthorizeNetData
   AuthorizeNetData_jcls()
   RETURN Self

    
METHOD jinit_AuthorizeNetData_0() CLASS AuthorizeNetData
   ::JObject:jinit_JObject_0()
   ::initFields_AuthorizeNetData()
   RETURN Self



