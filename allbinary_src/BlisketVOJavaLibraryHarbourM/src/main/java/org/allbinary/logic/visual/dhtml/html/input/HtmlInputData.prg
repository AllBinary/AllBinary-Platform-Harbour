// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.input
#include "hbclass.ch"

CREATE CLASS HtmlInputData INHERIT JObject
   VAR f_TEXT
   VAR f_RADIO
   VAR f_CHECKBOX
   VAR f_HIDDEN
   VAR f_IMAGE
   VAR f_PASSWORD
   VAR f_RESET
   VAR f_SUBMIT
   VAR f_TYPES
   METHOD initFields_HtmlInputData()
   METHOD jinit_HtmlInputData_0()
ENDCLASS

CREATE CLASS HtmlInputData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HtmlInputData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlInputData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlInputData_jstatics
    ::f_instance := HtmlInputData():jinit_HtmlInputData_0()
   RETURN Self

METHOD initFields_HtmlInputData() CLASS HtmlInputData
   HtmlInputData_jcls()
    ::f_TEXT := e"text"
    ::f_RADIO := e"radio"
    ::f_CHECKBOX := e"checkbox"
    ::f_HIDDEN := e"hidden"
    ::f_IMAGE := e"image"
    ::f_PASSWORD := e"password"
    ::f_RESET := e"reset"
    ::f_SUBMIT := e"submit"
    ::f_TYPES := { Self:f_TEXT, Self:f_RADIO, Self:f_CHECKBOX, Self:f_HIDDEN, Self:f_IMAGE, Self:f_PASSWORD, Self:f_RADIO, Self:f_RESET, Self:f_SUBMIT }
   RETURN Self

METHOD jinit_HtmlInputData_0() CLASS HtmlInputData
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlInputData()
   RETURN Self

    
METHOD getInstance_0() CLASS HtmlInputData_jstatics
        RETURN HtmlInputData_jcls():f_instance



