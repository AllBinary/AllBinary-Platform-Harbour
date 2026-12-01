// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance
#include "hbclass.ch"

CREATE CLASS NullRecordComparator INHERIT JObject
   METHOD initFields_NullRecordComparator()
   METHOD jifaces()
   METHOD jinit_NullRecordComparator_0()
   METHOD compare_2(l_rec1, l_rec2)
ENDCLASS

CREATE CLASS NullRecordComparator_jstatics
   VAR f_NULL_RECORD_COMPARATOR
   METHOD jclinit()
ENDCLASS

FUNCTION NullRecordComparator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullRecordComparator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullRecordComparator_jstatics
    ::f_NULL_RECORD_COMPARATOR := NullRecordComparator():jinit_NullRecordComparator_0()
   RETURN Self

METHOD initFields_NullRecordComparator() CLASS NullRecordComparator
   NullRecordComparator_jcls()
   RETURN Self

METHOD jifaces() CLASS NullRecordComparator
   RETURN " RecordComparator " + ::JObject:jifaces()

METHOD jinit_NullRecordComparator_0() CLASS NullRecordComparator
   ::JObject:jinit_JObject_0()
   ::initFields_NullRecordComparator()
   RETURN Self

    
METHOD compare_2(l_rec1, l_rec2) CLASS NullRecordComparator
        RETURN 0



