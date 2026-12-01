// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.visitor
#include "hbclass.ch"

CREATE CLASS BooleanFileVisitor INHERIT JObject
   VAR f_commonStrings
   VAR f_filterStringBasicArrayList
   METHOD initFields_BooleanFileVisitor()
   METHOD jifaces()
   METHOD jinit_BooleanFileVisitor_1(l_filterStringBasicArrayList)
   METHOD visit_1_Any(l_anyType)
   METHOD visit_1_AbFile(l_file)
   METHOD getFilterStringBasicArrayList_0()
   METHOD setFilterStringBasicArrayList_1(l_filterStringBasicArrayList)
   METHOD visit_2(l_file, l_fileNameString)
   METHOD visit_1(a1)
ENDCLASS

CREATE CLASS BooleanFileVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BooleanFileVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BooleanFileVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BooleanFileVisitor_jstatics
   RETURN Self

METHOD initFields_BooleanFileVisitor() CLASS BooleanFileVisitor
   BooleanFileVisitor_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BooleanFileVisitor
   RETURN " VisitorInterface " + ::JObject:jifaces()

    
METHOD jinit_BooleanFileVisitor_1(l_filterStringBasicArrayList) CLASS BooleanFileVisitor
   ::JObject:jinit_JObject_0()
   ::initFields_BooleanFileVisitor()
        ::setFilterStringBasicArrayList_1( l_filterStringBasicArrayList )
        PreLogUtil_jcls():put_3( ( e"Filter BasicArrayList: " + ::getFilterStringBasicArrayList_0():toString_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD visit_1_Any(l_anyType) CLASS BooleanFileVisitor
        RETURN ::visit_1( l_anyType )

    
METHOD visit_1_AbFile(l_file) CLASS BooleanFileVisitor
   LOCAL l_list, l_size, l_nextFileFilterString, l_index, jvforN68414
        l_list := ::getFilterStringBasicArrayList_0()
        l_size := l_list:size_0()
        l_nextFileFilterString := NIL
        l_index := 0
        jvforN68414 := .T.
        DO WHILE IIF( jvforN68414, ( jvforN68414 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextFileFilterString := l_list:get_1( l_index )
            IF ::visit_2( l_file, l_nextFileFilterString ):booleanValue_0()
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD getFilterStringBasicArrayList_0() CLASS BooleanFileVisitor
        RETURN Self:f_filterStringBasicArrayList

    
METHOD setFilterStringBasicArrayList_1(l_filterStringBasicArrayList) CLASS BooleanFileVisitor
        Self:f_filterStringBasicArrayList := l_filterStringBasicArrayList
    RETURN NIL

    
METHOD visit_2(l_file, l_fileNameString) CLASS BooleanFileVisitor
        RETURN .F.


METHOD visit_1(a1) CLASS BooleanFileVisitor
    IF JR_IsA(a1, "AbFile")
        RETURN ::visit_1_AbFile(a1)
    ENDIF
    RETURN ::visit_1_Any(a1)


