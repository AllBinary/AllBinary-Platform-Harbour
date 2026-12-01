// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include "hbclass.ch"

CREATE CLASS SqlStrings INHERIT JObject
   VAR f_CREATE_DATABASE
   VAR f_DROP_TABLE
   VAR f_CREATE_TABLE
   VAR f_START
   VAR f_SELECT
   VAR f_FROM
   VAR f_SELECT_ALL
   VAR f_WHERE
   VAR f_AND
   VAR f_UPDATE
   VAR f_SET
   VAR f_SELECT_ALL_FROM
   VAR f_DELETE
   VAR f_LIKE_QUOTE
   VAR f_INSERT_INTO
   VAR f_VALUES
   VAR f_ORDER_BY
   VAR f_COUNT
   VAR f_ASC
   VAR f_DESC
   VAR f_PRIMARY_KEY
   VAR f_END
   VAR f_EQUAL_QUOTE
   VAR f_CLOSE_QUOTE
   VAR f_EQUAL_QUOTE_NO_SPACE
   VAR f_ESCAPE
   VAR f_DOUBLE_ESCAPE
   VAR f_MORE_THAN_QUOTE
   VAR f_LESS_THAN_QUOTE
   VAR f_SINGLE_QUOTE_COMMA_SEP
   VAR f_ID
   VAR f_SQL_STATEMENT_LABEL
   VAR f_COLUMN_VALUE
   VAR f_CREATE_RETURN
   VAR f_FIELD_VALUE
   METHOD initFields_SqlStrings()
   METHOD jinit_SqlStrings_0()
ENDCLASS

CREATE CLASS SqlStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SqlStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SqlStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SqlStrings_jstatics
    ::f_instance := SqlStrings():jinit_SqlStrings_0()
   RETURN Self

METHOD initFields_SqlStrings() CLASS SqlStrings
   SqlStrings_jcls()
    ::f_CREATE_DATABASE := e"CREATE DATABASE "
    ::f_DROP_TABLE := e"DROP TABLE "
    ::f_CREATE_TABLE := e"CREATE TABLE "
    ::f_START := e" ("
    ::f_SELECT := e"SELECT "
    ::f_FROM := e" FROM "
    ::f_SELECT_ALL := e"SELECT *"
    ::f_WHERE := e" WHERE "
    ::f_AND := e" AND "
    ::f_UPDATE := e"UPDATE "
    ::f_SET := e" SET "
    ::f_SELECT_ALL_FROM := ( Self:f_SELECT_ALL + Self:f_FROM )
    ::f_DELETE := e"DELETE"
    ::f_LIKE_QUOTE := e" LIKE \""
    ::f_INSERT_INTO := e"INSERT INTO "
    ::f_VALUES := e" VALUES ('"
    ::f_ORDER_BY := e"ORDER BY"
    ::f_COUNT := e"COUNT("
    ::f_ASC := e"ASC"
    ::f_DESC := e"DESC"
    ::f_PRIMARY_KEY := e"PRIMARY KEY("
    ::f_END := e") )"
    ::f_EQUAL_QUOTE := e" = \""
    ::f_CLOSE_QUOTE := CommonSeps_jcls():getInstance_0():f_QUOTE
    ::f_EQUAL_QUOTE_NO_SPACE := e"=\""
    ::f_ESCAPE := e"\\"
    ::f_DOUBLE_ESCAPE := e"\\\\"
    ::f_MORE_THAN_QUOTE := e" > \""
    ::f_LESS_THAN_QUOTE := e" < \""
    ::f_SINGLE_QUOTE_COMMA_SEP := e"','"
    ::f_ID := e"ID"
    ::f_SQL_STATEMENT_LABEL := e"SQL Statement: "
    ::f_COLUMN_VALUE := e"\nColumn Value: "
    ::f_CREATE_RETURN := e" Created Successfully"
    ::f_FIELD_VALUE := e"\nField Value: "
   RETURN Self

METHOD jinit_SqlStrings_0() CLASS SqlStrings
   ::JObject:jinit_JObject_0()
   ::initFields_SqlStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS SqlStrings_jstatics
        RETURN SqlStrings_jcls():f_instance



