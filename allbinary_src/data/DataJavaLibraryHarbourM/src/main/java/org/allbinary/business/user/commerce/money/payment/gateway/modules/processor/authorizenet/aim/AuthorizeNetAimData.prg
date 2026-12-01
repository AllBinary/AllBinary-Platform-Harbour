// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim
#include "hbclass.ch"

CREATE CLASS AuthorizeNetAimData INHERIT JObject
   METHOD initFields_AuthorizeNetAimData()
   METHOD jinit_AuthorizeNetAimData_0()
ENDCLASS

CREATE CLASS AuthorizeNetAimData_jstatics
   VAR f_X_DELIM_DATA INIT e"x_delim_data"
   VAR f_X_DELIM_CHAR INIT e"x_delim_char"
   VAR f_X_ENCAP_CHAR INIT e"x_encap_char"
   VAR f_X_AUTHENTICATION_INDICATOR INIT e"x_authentication_indicator"
   VAR f_X_CARDHOLDER_AUTHENTICATION_VALUE INIT e"x_cardholder_authentication_value"
   VAR f_X_DRIVERS_LICENSE_NUM INIT e"x_drivers_license_num"
   VAR f_X_DRIVERS_LICENSE_STATE INIT e"x_drivers_license_state"
   VAR f_X_DRIVERS_LICENSE_DOB INIT e"x_drivers_license_dob"
   METHOD jclinit()
ENDCLASS

FUNCTION AuthorizeNetAimData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthorizeNetAimData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthorizeNetAimData_jstatics
   RETURN Self

METHOD initFields_AuthorizeNetAimData() CLASS AuthorizeNetAimData
   AuthorizeNetAimData_jcls()
   RETURN Self

    
METHOD jinit_AuthorizeNetAimData_0() CLASS AuthorizeNetAimData
   ::JObject:jinit_JObject_0()
   ::initFields_AuthorizeNetAimData()
   RETURN Self



