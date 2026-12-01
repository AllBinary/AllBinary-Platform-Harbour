// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.file.upload
#include "hbclass.ch"

CREATE CLASS AbFileUpload INHERIT FileUpload
   METHOD initFields_AbFileUpload()
   METHOD jinit_AbFileUpload_1(l_fileItemFactory)
   METHOD getItemIterator_1(l_request)
ENDCLASS

CREATE CLASS AbFileUpload_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbFileUpload_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFileUpload_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFileUpload_jstatics
   RETURN Self

METHOD initFields_AbFileUpload() CLASS AbFileUpload
   AbFileUpload_jcls()
   RETURN Self

    
METHOD jinit_AbFileUpload_1(l_fileItemFactory) CLASS AbFileUpload
        ::FileUpload:jinit_FileUpload_1( l_fileItemFactory )
        ::initFields_AbFileUpload()
   RETURN Self

    
METHOD getItemIterator_1(l_request) CLASS AbFileUpload
        RETURN ::FileUpload:getItemIterator_1( ServletRequestContext():jinit_ServletRequestContext_1( l_request ) )



