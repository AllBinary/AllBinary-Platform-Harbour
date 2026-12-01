// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo
#include "hbclass.ch"

CREATE CLASS EchoPaymentGatewayData INHERIT JObject
   METHOD initFields_EchoPaymentGatewayData()
   METHOD jinit_EchoPaymentGatewayData_0()
ENDCLASS

CREATE CLASS EchoPaymentGatewayData_jstatics
   VAR f_TRANSACTION_TYPE INIT e"transaction_type"
   VAR f_MERCHANT_ECHO_ID INIT e"merchant_echo_id"
   VAR f_ORDER_TYPE INIT e"order_type"
   VAR f_MERCHANT_PIN INIT e"merchant_pin"
   VAR f_ISP_ECHO_ID INIT e"isp_echo_id"
   VAR f_ISP_PIN INIT e"isp_pin"
   VAR f_BILLING_IP_ADDRESS INIT e"billing_ip_address"
   VAR f_MERCHANT_EMAIL INIT e"merchant_email"
   VAR f_AUTHORIZATION INIT e"authorization"
   VAR f_BILLING_PREFIX INIT e"billing_prefix"
   VAR f_BILLING_NAME INIT e"billing_name"
   VAR f_BILLING_FIRST_NAME INIT e"billing_first_name"
   VAR f_BILLING_LAST_NAME INIT e"billing_last_name"
   VAR f_BILLING_COMPANY_NAME INIT e"billing_company_name"
   VAR f_BILLING_ADDRESS1 INIT e"billing_address1"
   VAR f_BILLING_ADDRESS2 INIT e"billing_address2"
   VAR f_BILLING_CITY INIT e"billing_city"
   VAR f_BILLING_STATE INIT e"billing_state"
   VAR f_BILLING_ZIP INIT e"billing_zip"
   VAR f_BILLING_COUNTRY INIT e"billing_country"
   VAR f_BILLING_PHONE INIT e"billing_phone"
   VAR f_BILLING_FAX INIT e"billing_fax"
   VAR f_BILLING_EMAIL INIT e"billing_email"
   VAR f_CC_NUMBER INIT e"cc_number"
   VAR f_CCEXP_MONTH INIT e"ccexp_month"
   VAR f_CCEXP_YEAR INIT e"ccexp_year"
   VAR f_CNP_RECURRING INIT e"cnp_recurring"
   VAR f_cnp_security INIT e"cnp_security"
   VAR f_COUNTER INIT e"counter"
   VAR f_DEBUG INIT e"debug"
   VAR f_EC_ACCOUNT INIT e"ec_account"
   VAR f_EC_ACCOUNT_TYPE INIT e"ec_account_type"
   VAR f_EC_ADDRESS1 INIT e"ec_address1"
   VAR f_EC_ADDRESS2 INIT e"ec_address2"
   VAR f_EC_BANK_NAME INIT e"ec_bank_name"
   VAR f_EC_CITY INIT e"ec_city"
   VAR f_EC_EMAIL INIT e"ec_email"
   VAR f_EC_FIRST_NAME INIT e"ec_first_name"
   VAR f_EC_ID_COUNTRY INIT e"ec_id_country"
   VAR f_EC_ID_EXP_MM INIT e"ec_id_exp_mm"
   VAR f_EC_ID_EXP_DD INIT e"ec_id_exp_dd"
   VAR f_EC_ID_EXP_YY INIT e"ec_id_exp_yy"
   VAR f_EC_ID_NUMBER INIT e"ec_id_number"
   VAR f_EC_ID_STATE INIT e"ec_id_state"
   VAR f_EC_ID_TYPE INIT e"ec_id_type"
   VAR f_EC_LAST_NAME INIT e"ec_last_name"
   VAR f_EC_BUSINESS_NAME INIT e"ec_BUSINESS_NAME"
   VAR f_EC_LICENSE_NUMBER INIT e"ec_LICENSE_NUMBER"
   VAR f_EC_LICENSE_STATE INIT e"ec_LICENSE_STATE"
   VAR f_EC_MERCHANT_REF INIT e"ec_MERCHANT_REF"
   VAR f_EC_NBDS_CODE INIT e"ec_NBDS_CODE"
   VAR f_EC_OTHER_NAME INIT e"ec_other_name"
   VAR f_EC_PAYEE INIT e"ec_payee"
   VAR f_EC_PAYMENT_TYPE INIT e"ec_payment_type"
   VAR f_EC_RT INIT e"ec_rt"
   VAR f_EC_SERIAL_NUMBER INIT e"ec_serial_number"
   VAR f_EC_STATE INIT e"ec_state"
   VAR f_EC_TRANSACTION_DT INIT e"ec_transaction_dt"
   VAR f_EC_ZIP INIT e"ec_zip"
   VAR f_GRAND_TOTAL INIT e"grand_total"
   VAR f_MERCHANT_TRACE_NBR INIT e"merchant_trace_nbr"
   VAR f_ORDER_NUMBER INIT e"order_number"
   VAR f_ORIGINAL_AMOUNT INIT e"original_amount"
   VAR f_ORIGINAL_TRANDATE_MM INIT e"original_trandate_mm"
   VAR f_ORIGINAL_TRANDATE_DD INIT e"original_trandate_dd"
   VAR f_ORIGINAL_TRANDATE_YYYY INIT e"original_trandate_yyyy"
   VAR f_ORIGINAL_REFERENCE INIT e"original_reference"
   VAR f_PRODUCT_DESCRIPTION INIT e"product_description"
   VAR f_PURCHASE_ORDER_NUMBER INIT e"purchase_order_number"
   VAR f_SALES_TAX INIT e"sales_tax"
   METHOD jclinit()
ENDCLASS

FUNCTION EchoPaymentGatewayData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EchoPaymentGatewayData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EchoPaymentGatewayData_jstatics
   RETURN Self

METHOD initFields_EchoPaymentGatewayData() CLASS EchoPaymentGatewayData
   EchoPaymentGatewayData_jcls()
   RETURN Self

    
METHOD jinit_EchoPaymentGatewayData_0() CLASS EchoPaymentGatewayData
   ::JObject:jinit_JObject_0()
   ::initFields_EchoPaymentGatewayData()
   RETURN Self



