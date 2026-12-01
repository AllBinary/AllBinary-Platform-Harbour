// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.filter
#include "hbclass.ch"

CREATE CLASS VisitorFileFilter INHERIT JObject
   VAR f_booleanVisitorInterface
   METHOD initFields_VisitorFileFilter()
   METHOD jifaces()
   METHOD jinit_VisitorFileFilter_1(l_booleanVisitorInterface)
   METHOD accept_1_File(l_file)
   METHOD accept_1_AbFile(l_file)
   METHOD accept_1(a1)
ENDCLASS

CREATE CLASS VisitorFileFilter_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VisitorFileFilter_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VisitorFileFilter_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VisitorFileFilter_jstatics
   RETURN Self

METHOD initFields_VisitorFileFilter() CLASS VisitorFileFilter
   VisitorFileFilter_jcls()
   RETURN Self

METHOD jifaces() CLASS VisitorFileFilter
   RETURN " FileFilter " + ::JObject:jifaces()

    
METHOD jinit_VisitorFileFilter_1(l_booleanVisitorInterface) CLASS VisitorFileFilter
   ::JObject:jinit_JObject_0()
   ::initFields_VisitorFileFilter()
        Self:f_booleanVisitorInterface := l_booleanVisitorInterface
   RETURN Self

    
METHOD accept_1_File(l_file) CLASS VisitorFileFilter
   LOCAL l_abFile, l_isFileAcceptable
        l_abFile := FileWrapperUtil_jcls():wrapFile_1( l_file )
        l_isFileAcceptable := (Self:f_booleanVisitorInterface:visit_1( l_abFile )):booleanValue_0()
        RETURN ( l_isFileAcceptable .OR. l_file:isDirectory_0() )

    
METHOD accept_1_AbFile(l_file) CLASS VisitorFileFilter
   LOCAL l_isFileAcceptable
        l_isFileAcceptable := (Self:f_booleanVisitorInterface:visit_1( l_file )):booleanValue_0()
        RETURN ( l_isFileAcceptable .OR. l_file:isDirectory_0() )


METHOD accept_1(a1) CLASS VisitorFileFilter
    IF JR_IsA(a1, "JFile")
        RETURN ::accept_1_File(a1)
    ENDIF
    IF JR_IsA(a1, "AbFile")
        RETURN ::accept_1_AbFile(a1)
    ENDIF
    RETURN ::accept_1_File(a1)


