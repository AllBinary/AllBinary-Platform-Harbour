// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.table
#include "hbclass.ch"

CREATE CLASS HtmlTableData INHERIT JObject
   VAR f_LEFT
   VAR f_RIGHT
   VAR f_NONE
   VAR f_TOP
   VAR f_BOTTOM
   VAR f_TOPBOT
   VAR f_SIDES
   VAR f_ALL
   VAR f_BORDERED
   VAR f_BASIC
   VAR f_ROWS
   VAR f_FRAMES
   METHOD initFields_HtmlTableData()
   METHOD jinit_HtmlTableData_0()
ENDCLASS

CREATE CLASS HtmlTableData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HtmlTableData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlTableData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlTableData_jstatics
    ::f_instance := HtmlTableData():jinit_HtmlTableData_0()
   RETURN Self

METHOD initFields_HtmlTableData() CLASS HtmlTableData
   HtmlTableData_jcls()
    ::f_LEFT := CommonStrings_jcls():getInstance_0():f_LEFT
    ::f_RIGHT := CommonStrings_jcls():getInstance_0():f_RIGHT
    ::f_NONE := e"none"
    ::f_TOP := e"top"
    ::f_BOTTOM := e"bottom"
    ::f_TOPBOT := e"topbot"
    ::f_SIDES := e"sides"
    ::f_ALL := e"all"
    ::f_BORDERED := e"border"
    ::f_BASIC := e"basic"
    ::f_ROWS := e"rows"
    ::f_FRAMES := { Self:f_NONE, Self:f_TOP, Self:f_BOTTOM, Self:f_TOPBOT, Self:f_SIDES, Self:f_ALL, Self:f_BORDERED }
   RETURN Self

METHOD jinit_HtmlTableData_0() CLASS HtmlTableData
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlTableData()
   RETURN Self

    
METHOD getInstance_0() CLASS HtmlTableData_jstatics
        RETURN HtmlTableData_jcls():f_instance



