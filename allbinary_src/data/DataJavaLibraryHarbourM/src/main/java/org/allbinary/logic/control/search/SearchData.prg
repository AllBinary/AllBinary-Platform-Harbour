// Generated Code Do Not Modify
// package org.allbinary.logic.control.search
#include "hbclass.ch"

CREATE CLASS SearchData INHERIT JObject
   METHOD initFields_SearchData()
   METHOD jinit_SearchData_0()
ENDCLASS

CREATE CLASS SearchData_jstatics
   VAR f_TOTAL_NUMBER_PAGES INIT e"SEARCHDATA_TOTALNUMBEROFPAGES"
   VAR f_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE INIT e"SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE"
   VAR f_TOTAL_NUMBER_ITEMS INIT e"SEARCHDATA_TOTALNUMBEROFITEMS"
   VAR f_DEFAULT_PAGE_LENGTH INIT 10
   VAR f_GENERATESTATICPAGES INIT e"Generate Static Pages"
   VAR f_SEARCHBYSUMMARY INIT e"Search By Summary"
   VAR f_SEARCHBYDESCRIPTION INIT e"Search By Description"
   VAR f_SEARCHBYCATEGORY INIT e"Search By Category"
   VAR f_SEARCHCATEGORIES INIT e"Search Categories"
   VAR f_FILENAME INIT e"SEARCHDATA_BASEFILENAME"
   VAR f_COLUMNNAME INIT e"COLUMN_NAME"
   VAR f_COLUMNVALUE INIT e"COLUMN_VALUE"
   VAR f_PARAMS INIT e"SEARCHDATA_PARAMS"
   VAR f_LENGTH INIT e"SEARCHDATA_LENGTH"
   VAR f_ORDER INIT e"SEARCHDATA_ORDER"
   VAR f_PAGE INIT e"SEARCHDATA_PAGE"
   VAR f_FIELDS INIT e"SEARCHDATA_FIELDS"
   VAR f_FIELD INIT e"SEARCHDATA_FIELD"
   VAR f_SORTBY INIT e"SEARCHDATA_SORTBY"
   VAR f_TYPE INIT e"SEARCHDATA_TYPE"
   VAR f_PAGE_INFO INIT e"pageInfo"
   VAR f_SEARCH INIT e"search"
   VAR f_MAKEPUBLIC INIT e"Make Public"
   METHOD jclinit()
ENDCLASS

FUNCTION SearchData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SearchData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SearchData_jstatics
   RETURN Self

METHOD initFields_SearchData() CLASS SearchData
   SearchData_jcls()
   RETURN Self

    
METHOD jinit_SearchData_0() CLASS SearchData
   ::JObject:jinit_JObject_0()
   ::initFields_SearchData()
   RETURN Self



