// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include "hbclass.ch"

CREATE CLASS SqlTypeStrings INHERIT JObject
   VAR f_CHAR_COLUMN
   VAR f_INT_COLUMN
   VAR f_MAX_SIZE
   VAR f_SIXTY_SIZE
   VAR f_NOT_NULL
   VAR f_ONE_SIZE
   VAR f_TWO_SIZE
   VAR f_THREE_SIZE
   VAR f_SIX_SIZE
   VAR f_ELEVEN_SIZE
   VAR f_TWELVE_SIZE
   VAR f_ONE_KB_CHAR_COLUMN
   VAR f_MAX_CHAR_COLUMN
   VAR f_MAX_CHAR_COLUMN_NOT_NULL
   VAR f_SIXTY_CHAR_COLUMN_NOT_NULL
   VAR f_ONE_CHAR_COLUMN_NOT_NULL
   VAR f_SIX_CHAR_COLUMN_NOT_NULL
   VAR f_TWELVE_CHAR_COLUMN_NOT_NULL
   VAR f_TWO_INT_NOT_NULL
   VAR f_THREE_INT_NOT_NULL
   VAR f_FOUR_INT_NOT_NULL
   VAR f_MAX_INT_NOT_NULL
   VAR f_MAX_INT_UNSIGNED
   VAR f_MAX_INT_UNSIGNED_NOT_NULL
   VAR f_MAX_BIG_INT_NOT_NULL
   VAR f_MAX_BIG_INT_UNSIGNED
   VAR f_MAX_BIG_INT_UNSIGNED_NOT_NULL
   VAR f_MAX_BIG_INT_UNSIGNED_AUTO_INCR_86683e0931
   VAR f_LONG_BLOB
   VAR f_BLOB
   VAR f_BLOB_NOT_NULL
   METHOD initFields_SqlTypeStrings()
   METHOD jinit_SqlTypeStrings_0()
ENDCLASS

CREATE CLASS SqlTypeStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SqlTypeStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SqlTypeStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SqlTypeStrings_jstatics
    ::f_instance := SqlTypeStrings():jinit_SqlTypeStrings_0()
   RETURN Self

METHOD initFields_SqlTypeStrings() CLASS SqlTypeStrings
   SqlTypeStrings_jcls()
    ::f_CHAR_COLUMN := e"VARCHAR"
    ::f_INT_COLUMN := e"VARCHAR"
    ::f_MAX_SIZE := e"(255)"
    ::f_SIXTY_SIZE := e"(60)"
    ::f_NOT_NULL := e"NOT NULL"
    ::f_ONE_SIZE := e"(1)"
    ::f_TWO_SIZE := e"(2)"
    ::f_THREE_SIZE := e"(3)"
    ::f_SIX_SIZE := e"(6)"
    ::f_ELEVEN_SIZE := e"(11)"
    ::f_TWELVE_SIZE := e"(12)"
    ::f_ONE_KB_CHAR_COLUMN := StringMaker():jinit_StringMaker_0():append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( ::f_CHAR_COLUMN ):append_1( e"(1024)" ):append_1( CommonSeps_jcls():getInstance_0():f_COMMA_SEP ):toString_0()
    ::f_MAX_CHAR_COLUMN := StringMaker():jinit_StringMaker_0():append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( ::f_CHAR_COLUMN ):append_1( ::f_MAX_SIZE ):append_1( CommonSeps_jcls():getInstance_0():f_COMMA_SEP ):toString_0()
    ::f_MAX_CHAR_COLUMN_NOT_NULL := StringMaker():jinit_StringMaker_0():append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( ::f_CHAR_COLUMN ):append_1( ::f_MAX_SIZE ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( ::f_NOT_NULL ):append_1( CommonSeps_jcls():getInstance_0():f_COMMA_SEP ):toString_0()
    ::f_SIXTY_CHAR_COLUMN_NOT_NULL := StringMaker():jinit_StringMaker_0():append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( ::f_CHAR_COLUMN ):append_1( ::f_SIXTY_SIZE ):append_1( ::f_NOT_NULL ):append_1( CommonSeps_jcls():getInstance_0():f_COMMA_SEP ):toString_0()
    ::f_ONE_CHAR_COLUMN_NOT_NULL := StringMaker():jinit_StringMaker_0():append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( ::f_CHAR_COLUMN ):append_1( ::f_ONE_SIZE ):append_1( ::f_NOT_NULL ):append_1( CommonSeps_jcls():getInstance_0():f_COMMA_SEP ):toString_0()
    ::f_SIX_CHAR_COLUMN_NOT_NULL := StringMaker():jinit_StringMaker_0():append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( ::f_CHAR_COLUMN ):append_1( ::f_SIX_SIZE ):append_1( ::f_NOT_NULL ):append_1( CommonSeps_jcls():getInstance_0():f_COMMA_SEP ):toString_0()
    ::f_TWELVE_CHAR_COLUMN_NOT_NULL := StringMaker():jinit_StringMaker_0():append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( ::f_CHAR_COLUMN ):append_1( Self:f_TWELVE_SIZE ):append_1( ::f_NOT_NULL ):append_1( CommonSeps_jcls():getInstance_0():f_COMMA_SEP ):toString_0()
    ::f_TWO_INT_NOT_NULL := e" INT(2) NOT NULL, "
    ::f_THREE_INT_NOT_NULL := e" INT(3) NOT NULL, "
    ::f_FOUR_INT_NOT_NULL := e" INT(4) NOT NULL, "
    ::f_MAX_INT_NOT_NULL := e" INT(11) NOT NULL, "
    ::f_MAX_INT_UNSIGNED := e" INT(11) UNSIGNED, "
    ::f_MAX_INT_UNSIGNED_NOT_NULL := e" INT(11) UNSIGNED NOT NULL, "
    ::f_MAX_BIG_INT_NOT_NULL := e" BIGINT(19) NOT NULL, "
    ::f_MAX_BIG_INT_UNSIGNED := e" BIGINT(19) UNSIGNED, "
    ::f_MAX_BIG_INT_UNSIGNED_NOT_NULL := e" BIGINT(19) UNSIGNED NOT NULL, "
    ::f_MAX_BIG_INT_UNSIGNED_AUTO_INCR_86683e0931 := e" BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,"
    ::f_LONG_BLOB := e" LONGBLOB, "
    ::f_BLOB := e" BLOB, "
    ::f_BLOB_NOT_NULL := e" BLOB NOT NULL, "
   RETURN Self

METHOD jinit_SqlTypeStrings_0() CLASS SqlTypeStrings
   ::JObject:jinit_JObject_0()
   ::initFields_SqlTypeStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS SqlTypeStrings_jstatics
        RETURN SqlTypeStrings_jcls():f_instance



