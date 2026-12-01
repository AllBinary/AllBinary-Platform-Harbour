// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include "hbclass.ch"

CREATE CLASS AbSqlData INHERIT JObject
   METHOD initFields_AbSqlData()
   METHOD jinit_AbSqlData_0()
ENDCLASS

CREATE CLASS AbSqlData_jstatics
   VAR f_ANYSINGLECHARACTERMATCH INIT e"_"
   VAR f_ANYMULTICHARACTERMATCH INIT e"%"
   VAR f_MAXNUM INIT 19
   VAR f_MINSTRING INIT 1
   VAR f_MAXSTRING INIT 255
   VAR f_MAXBLOB INIT 32000
   METHOD jclinit()
ENDCLASS

FUNCTION AbSqlData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbSqlData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbSqlData_jstatics
   RETURN Self

METHOD initFields_AbSqlData() CLASS AbSqlData
   AbSqlData_jcls()
   RETURN Self

    
METHOD jinit_AbSqlData_0() CLASS AbSqlData
   ::JObject:jinit_JObject_0()
   ::initFields_AbSqlData()
   RETURN Self



