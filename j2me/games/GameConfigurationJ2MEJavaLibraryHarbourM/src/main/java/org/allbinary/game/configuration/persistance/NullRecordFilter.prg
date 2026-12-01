// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance
#include "hbclass.ch"

CREATE CLASS NullRecordFilter INHERIT JObject
   METHOD initFields_NullRecordFilter()
   METHOD jifaces()
   METHOD jinit_NullRecordFilter_0()
   METHOD matches_1(l_candidate)
ENDCLASS

CREATE CLASS NullRecordFilter_jstatics
   VAR f_NULL_RECORD_FILTER
   METHOD jclinit()
ENDCLASS

FUNCTION NullRecordFilter_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullRecordFilter_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullRecordFilter_jstatics
    ::f_NULL_RECORD_FILTER := NullRecordFilter():jinit_NullRecordFilter_0()
   RETURN Self

METHOD initFields_NullRecordFilter() CLASS NullRecordFilter
   NullRecordFilter_jcls()
   RETURN Self

METHOD jifaces() CLASS NullRecordFilter
   RETURN " RecordFilter " + ::JObject:jifaces()

METHOD jinit_NullRecordFilter_0() CLASS NullRecordFilter
   ::JObject:jinit_JObject_0()
   ::initFields_NullRecordFilter()
   RETURN Self

    
METHOD matches_1(l_candidate) CLASS NullRecordFilter
        RETURN .T.



