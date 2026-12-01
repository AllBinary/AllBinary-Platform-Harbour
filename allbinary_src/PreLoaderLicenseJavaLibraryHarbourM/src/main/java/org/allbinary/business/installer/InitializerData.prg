// Generated Code Do Not Modify
// package org.allbinary.business.installer
#include "hbclass.ch"

CREATE CLASS InitializerData INHERIT JObject
   VAR f_DBUSER
   VAR f_DBPASSWORD
   VAR f_ADMINJDBCDRIVER
   VAR f_ADMINSCHEMA
   VAR f_ADMINSERVER
   VAR f_ADMINPORT
   VAR f_CUSTOMERJDBCDRIVER
   VAR f_CUSTOMERNAME
   VAR f_CUSTOMERUSERNAME
   VAR f_CUSTOMERPASSWORD
   VAR f_CUSTOMERSCHEMA
   VAR f_CUSTOMERSERVER
   VAR f_CUSTOMERPORT
   VAR f_HISTORYJDBCDRIVER
   VAR f_HISTORYNAME
   VAR f_HISTORYUSERNAME
   VAR f_HISTORYPASSWORD
   VAR f_HISTORYSCHEMA
   VAR f_HISTORYSERVER
   VAR f_HISTORYPORT
   VAR f_LOGJDBCDRIVER
   VAR f_LOGNAME
   VAR f_LOGUSERNAME
   VAR f_LOGPASSWORD
   VAR f_LOGSCHEMA
   VAR f_LOGSERVER
   VAR f_LOGPORT
   VAR f_INVENTORYJDBCDRIVER
   VAR f_INVENTORYNAME
   VAR f_INVENTORYUSERNAME
   VAR f_INVENTORYPASSWORD
   VAR f_INVENTORYSCHEMA
   VAR f_INVENTORYSERVER
   VAR f_INVENTORYPORT
   VAR f_STATICPAGESJDBCDRIVER
   VAR f_STATICPAGESNAME
   VAR f_STATICPAGESUSERNAME
   VAR f_STATICPAGESPASSWORD
   VAR f_STATICPAGESSCHEMA
   VAR f_STATICPAGESSERVER
   VAR f_STATICPAGESPORT
   METHOD initFields_InitializerData()
   METHOD jinit_InitializerData_0()
   METHOD getJdbcDriverSolutionInfo_0()
ENDCLASS

CREATE CLASS InitializerData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InitializerData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitializerData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitializerData_jstatics
    ::f_instance := InitializerData():jinit_InitializerData_0()
   RETURN Self

METHOD initFields_InitializerData() CLASS InitializerData
   InitializerData_jcls()
    ::f_DBUSER := e"DBUSER"
    ::f_DBPASSWORD := e"DBPASSWORD"
    ::f_ADMINJDBCDRIVER := e"ADMIN_JDBCDRIVER"
    ::f_ADMINSCHEMA := e"ADMINSCHEMA"
    ::f_ADMINSERVER := e"ADMINSERVER"
    ::f_ADMINPORT := e"ADMINPORT"
    ::f_CUSTOMERJDBCDRIVER := e"CUSTOMER_JDBCDRIVER"
    ::f_CUSTOMERNAME := e"CUSTOMERNAME"
    ::f_CUSTOMERUSERNAME := e"CUSTOMERUSERNAME"
    ::f_CUSTOMERPASSWORD := e"CUSTOMERPASSWORD"
    ::f_CUSTOMERSCHEMA := e"CUSTOMERSCHEMA"
    ::f_CUSTOMERSERVER := e"CUSTOMERSERVER"
    ::f_CUSTOMERPORT := e"CUSTOMERPORT"
    ::f_HISTORYJDBCDRIVER := e"HISTORY_JDBCDRIVER"
    ::f_HISTORYNAME := e"HISTORYNAME"
    ::f_HISTORYUSERNAME := e"HISTORYUSERNAME"
    ::f_HISTORYPASSWORD := e"HISTORYPASSWORD"
    ::f_HISTORYSCHEMA := e"HISTORYSCHEMA"
    ::f_HISTORYSERVER := e"HISTORYSERVER"
    ::f_HISTORYPORT := e"HISTORYPORT"
    ::f_LOGJDBCDRIVER := e"LOG_JDBCDRIVER"
    ::f_LOGNAME := e"LOGNAME"
    ::f_LOGUSERNAME := e"LOGUSERNAME"
    ::f_LOGPASSWORD := e"LOGPASSWORD"
    ::f_LOGSCHEMA := e"LOGSCHEMA"
    ::f_LOGSERVER := e"LOGSERVER"
    ::f_LOGPORT := e"LOGPORT"
    ::f_INVENTORYJDBCDRIVER := e"INVENTORY_JDBCDRIVER"
    ::f_INVENTORYNAME := e"INVENTORYNAME"
    ::f_INVENTORYUSERNAME := e"INVENTORYUSERNAME"
    ::f_INVENTORYPASSWORD := e"INVENTORYPASSWORD"
    ::f_INVENTORYSCHEMA := e"INVENTORYSCHEMA"
    ::f_INVENTORYSERVER := e"INVENTORYSERVER"
    ::f_INVENTORYPORT := e"INVENTORYPORT"
    ::f_STATICPAGESJDBCDRIVER := e"STATICPAGES_JDBCDRIVER"
    ::f_STATICPAGESNAME := e"STATICPAGESNAME"
    ::f_STATICPAGESUSERNAME := e"STATICPAGESUSERNAME"
    ::f_STATICPAGESPASSWORD := e"STATICPAGESPASSWORD"
    ::f_STATICPAGESSCHEMA := e"STATICPAGESSCHEMA"
    ::f_STATICPAGESSERVER := e"STATICPAGESSERVER"
    ::f_STATICPAGESPORT := e"STATICPAGESPORT"
   RETURN Self

METHOD jinit_InitializerData_0() CLASS InitializerData
   ::JObject:jinit_JObject_0()
   ::initFields_InitializerData()
   RETURN Self

    
METHOD getInstance_0() CLASS InitializerData_jstatics
        RETURN InitializerData_jcls():f_instance

    
METHOD getJdbcDriverSolutionInfo_0() CLASS InitializerData
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>" )
        l_stringBuffer:append_1( e"1. A JDBC driver you specified is not in your classpath.<br/>" )
        l_stringBuffer:append_1( e"Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>" )
        l_stringBuffer:append_1( e"Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>" )
        l_stringBuffer:append_1( e"Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>" )
        l_stringBuffer:append_1( e"2. The JDBC driver you specified does not exit.<br/>" )
        l_stringBuffer:append_1( e"Solution: Get a JDBC driver. <br/>" )
        l_stringBuffer:append_1( e"3. The JDBC driver you specified is not valid.<br/>" )
        l_stringBuffer:append_1( e"Solution: Use a valid JDBC driver.<p/>" )
        RETURN l_stringBuffer:toString_0()



