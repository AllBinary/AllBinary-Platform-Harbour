// Generated Code Do Not Modify
// package org.allbinary.game.configuration.persistance
#include "hbclass.ch"

CREATE CLASS NullRecordStore INHERIT RecordStore
   METHOD initFields_NullRecordStore()
   METHOD jinit_NullRecordStore_0()
ENDCLASS

CREATE CLASS NullRecordStore_jstatics
   VAR f_NULL_RECORD_STORE
   METHOD jclinit()
ENDCLASS

FUNCTION NullRecordStore_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullRecordStore_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullRecordStore_jstatics
    ::f_NULL_RECORD_STORE := NullRecordStore():jinit_NullRecordStore_0()
   RETURN Self

METHOD initFields_NullRecordStore() CLASS NullRecordStore
   NullRecordStore_jcls()
   RETURN Self

METHOD jinit_NullRecordStore_0() CLASS NullRecordStore
   ::RecordStore:jinit_RecordStore_0()
   ::initFields_NullRecordStore()
   RETURN Self



