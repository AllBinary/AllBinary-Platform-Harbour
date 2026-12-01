// Generated Code Do Not Modify
// package org.allbinary.string
#include "hbclass.ch"

CREATE CLASS CommonLabels INHERIT JObject
   VAR f_WIDTH_LABEL
   VAR f_HEIGHT_LABEL
   VAR f_END_LABEL
   VAR f_TOTAL_LABEL
   VAR f_INDEX_LABEL
   VAR f_START_LABEL
   VAR f_COMMAND_LABEL
   VAR f_NAME_LABEL
   VAR f_START
   VAR f_ELAPSED
   VAR f_CURRENT
   VAR f_NEXT
   VAR f_ITEM_LABEL
   VAR f_RESULT_
   VAR f_COLON_SEP
   METHOD initFields_CommonLabels()
   METHOD jinit_CommonLabels_0()
ENDCLASS

CREATE CLASS CommonLabels_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CommonLabels_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommonLabels_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommonLabels_jstatics
    ::f_instance := CommonLabels():jinit_CommonLabels_0()
   RETURN Self

METHOD initFields_CommonLabels() CLASS CommonLabels
   CommonLabels_jcls()
    ::f_WIDTH_LABEL := e" Width: "
    ::f_HEIGHT_LABEL := e" Height: "
    ::f_END_LABEL := e"End: "
    ::f_TOTAL_LABEL := e"Total: "
    ::f_INDEX_LABEL := e"index: "
    ::f_START_LABEL := e"Start: "
    ::f_COMMAND_LABEL := e"Command: "
    ::f_NAME_LABEL := e"Name: "
    ::f_START := Self:f_START_LABEL
    ::f_ELAPSED := e" Elapsed: "
    ::f_CURRENT := e" Current: "
    ::f_NEXT := e"Next"
    ::f_ITEM_LABEL := e"Item: "
    ::f_RESULT_ := e"Result: "
    ::f_COLON_SEP := e": "
   RETURN Self

METHOD jinit_CommonLabels_0() CLASS CommonLabels
   ::JObject:jinit_JObject_0()
   ::initFields_CommonLabels()
   RETURN Self

    
METHOD getInstance_0() CLASS CommonLabels_jstatics
        RETURN CommonLabels_jcls():f_instance



