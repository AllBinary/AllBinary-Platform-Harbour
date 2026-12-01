// Generated Code Do Not Modify
// package org.allbinary.android
#include "hbclass.ch"

CREATE CLASS NullParcelable INHERIT JObject
   METHOD initFields_NullParcelable()
   METHOD jifaces()
   METHOD jinit_NullParcelable_0()
   METHOD describeContents_0()
   METHOD writeToParcel_2(l_dest, l_flags)
ENDCLASS

CREATE CLASS NullParcelable_jstatics
   VAR f_NULL_PARCELABLE
   METHOD jclinit()
ENDCLASS

FUNCTION NullParcelable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullParcelable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullParcelable_jstatics
    ::f_NULL_PARCELABLE := NullParcelable():jinit_NullParcelable_0()
   RETURN Self

METHOD initFields_NullParcelable() CLASS NullParcelable
   NullParcelable_jcls()
   RETURN Self

METHOD jifaces() CLASS NullParcelable
   RETURN " Parcelable " + ::JObject:jifaces()

METHOD jinit_NullParcelable_0() CLASS NullParcelable
   ::JObject:jinit_JObject_0()
   ::initFields_NullParcelable()
   RETURN Self

    
METHOD describeContents_0() CLASS NullParcelable
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD writeToParcel_2(l_dest, l_flags) CLASS NullParcelable
    RETURN NIL



