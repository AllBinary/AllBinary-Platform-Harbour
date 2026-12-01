// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include "hbclass.ch"

CREATE CLASS AbSqlTablePresentation INHERIT AbSqlBasic
   METHOD initFields_AbSqlTablePresentation()
   METHOD jinit_AbSqlTablePresentation_1(l_databaseConnectionInfoInterface)
ENDCLASS

CREATE CLASS AbSqlTablePresentation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbSqlTablePresentation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbSqlTablePresentation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbSqlTablePresentation_jstatics
   RETURN Self

METHOD initFields_AbSqlTablePresentation() CLASS AbSqlTablePresentation
   AbSqlTablePresentation_jcls()
   RETURN Self

    
METHOD jinit_AbSqlTablePresentation_1(l_databaseConnectionInfoInterface) CLASS AbSqlTablePresentation
        ::AbSqlBasic:jinit_AbSqlBasic_1( l_databaseConnectionInfoInterface )
        ::initFields_AbSqlTablePresentation()
   RETURN Self



