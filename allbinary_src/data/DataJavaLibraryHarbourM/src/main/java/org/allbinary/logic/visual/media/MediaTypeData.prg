// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media
#include "hbclass.ch"

CREATE CLASS MediaTypeData INHERIT JObject
   VAR f_RESIZABLE_MEDIA
   VAR f_NOT_RESIZABLE_MEDIA
   METHOD initFields_MediaTypeData()
   METHOD jinit_MediaTypeData_0()
ENDCLASS

CREATE CLASS MediaTypeData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MediaTypeData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MediaTypeData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MediaTypeData_jstatics
    ::f_instance := MediaTypeData():jinit_MediaTypeData_0()
   RETURN Self

METHOD initFields_MediaTypeData() CLASS MediaTypeData
   MediaTypeData_jcls()
    ::f_RESIZABLE_MEDIA := e"RESIZABLE_MEDIA"
    ::f_NOT_RESIZABLE_MEDIA := e"NOT_RESIZABLE_MEDIA"
   RETURN Self

    
METHOD getInstance_0() CLASS MediaTypeData_jstatics
        RETURN MediaTypeData_jcls():f_instance

    
METHOD jinit_MediaTypeData_0() CLASS MediaTypeData
   ::JObject:jinit_JObject_0()
   ::initFields_MediaTypeData()
   RETURN Self



