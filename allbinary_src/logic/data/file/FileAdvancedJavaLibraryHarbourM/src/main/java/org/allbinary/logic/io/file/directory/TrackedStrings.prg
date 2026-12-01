// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.directory
#include "hbclass.ch"

CREATE CLASS TrackedStrings INHERIT JObject
   VAR f_TARGET_PATH_WINDOWS
   VAR f_TARGET_PATH_UNIX
   VAR f_HTML_TEMP
   VAR f_APPLICATION
   VAR f_APP
   VAR f_GIT_COMMAND
   VAR f_CHANGE_DIRECTORY_OPTION
   VAR f_LIST_FILES_COMMAND
   VAR f_ERROR_UNMATCH_OPTION
   VAR f_PATHSPEC_SEPARATOR
   VAR f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE
   METHOD initFields_TrackedStrings()
   METHOD jinit_TrackedStrings_0()
ENDCLASS

CREATE CLASS TrackedStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TrackedStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrackedStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrackedStrings_jstatics
    ::f_instance := TrackedStrings():jinit_TrackedStrings_0()
   RETURN Self

METHOD initFields_TrackedStrings() CLASS TrackedStrings
   TrackedStrings_jcls()
    ::f_TARGET_PATH_WINDOWS := e"\\target\\"
    ::f_TARGET_PATH_UNIX := e"/target/"
    ::f_HTML_TEMP := e"HTMLTemp"
    ::f_APPLICATION := e"Application"
    ::f_APP := e"\\app"
    ::f_GIT_COMMAND := e"git"
    ::f_CHANGE_DIRECTORY_OPTION := e"-C"
    ::f_LIST_FILES_COMMAND := e"ls-files"
    ::f_ERROR_UNMATCH_OPTION := e"--error-unmatch"
    ::f_PATHSPEC_SEPARATOR := e"--"
    ::f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE := e"-z"
   RETURN Self

METHOD jinit_TrackedStrings_0() CLASS TrackedStrings
   ::JObject:jinit_JObject_0()
   ::initFields_TrackedStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS TrackedStrings_jstatics
        RETURN TrackedStrings_jcls():f_instance



