// Generated Code Do Not Modify
// package org.allbinary.logic.communication.ftp.configuration
#include "hbclass.ch"

CREATE CLASS FtpConfigurationData INHERIT JObject
   METHOD initFields_FtpConfigurationData()
   METHOD jinit_FtpConfigurationData_0()
ENDCLASS

CREATE CLASS FtpConfigurationData_jstatics
   VAR f_NAME INIT e"FTP_NAME"
   VAR f_SERVER INIT e"FTP_SERVER"
   VAR f_PATH INIT e"FTP_PATH"
   VAR f_USERNAME INIT e"FTP_USERNAME"
   VAR f_PASSWORD INIT e"FTP_PASSWORD"
   METHOD jclinit()
ENDCLASS

FUNCTION FtpConfigurationData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FtpConfigurationData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FtpConfigurationData_jstatics
   RETURN Self

METHOD initFields_FtpConfigurationData() CLASS FtpConfigurationData
   FtpConfigurationData_jcls()
   RETURN Self

    
METHOD jinit_FtpConfigurationData_0() CLASS FtpConfigurationData
   ::JObject:jinit_JObject_0()
   ::initFields_FtpConfigurationData()
   RETURN Self



