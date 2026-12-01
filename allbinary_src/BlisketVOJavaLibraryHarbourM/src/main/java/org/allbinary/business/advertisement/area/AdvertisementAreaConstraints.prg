// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.area
#include "hbclass.ch"

CREATE CLASS AdvertisementAreaConstraints INHERIT JObject
   VAR f_displayInBrowserContraintsInterface
   VAR f_twoDimensionConstraintsInterface
   MESSAGE initFields_AdvertisementAreaConstraints METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AdvertisementAreaConstraints_1 METHOD jm2(l_document)
   METHOD setDisplayInBrowserContraints_1(l_displayInBrowserContraintsInterface)
   METHOD getTwoDimensionContraints_1(l_twoDimensionConstraintsInterface)
   METHOD getDisplayInBrowserContraints_0()
   METHOD getTwoDimensionContraints_0()
ENDCLASS

CREATE CLASS AdvertisementAreaConstraints_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementAreaConstraints_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementAreaConstraints_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementAreaConstraints_jstatics
   RETURN Self

METHOD jm1() CLASS AdvertisementAreaConstraints
   AdvertisementAreaConstraints_jcls()
   RETURN Self

METHOD jifaces() CLASS AdvertisementAreaConstraints
   RETURN " AdvertisementAreaConstraintsInterface " + ::JObject:jifaces()

    
METHOD jm2(l_document) CLASS AdvertisementAreaConstraints
   LOCAL l_node
   ::JObject:jinit_JObject_0()
   ::initFields_AdvertisementAreaConstraints()
        l_node := DomSearchHelper_jcls():getNode_2( AdvertisementAreaData_jcls():getInstance_0():f_NAME, l_document:getChildNodes_0() )
        Self:f_displayInBrowserContraintsInterface := DisplayInBrowserContraints():jinit_DisplayInBrowserContraints_1( l_node )
        Self:f_twoDimensionConstraintsInterface := TwoDimensionalConstraint():jinit_TwoDimensionalConstraint_1( l_node )
   RETURN Self

    
METHOD setDisplayInBrowserContraints_1(l_displayInBrowserContraintsInterface) CLASS AdvertisementAreaConstraints
        Self:f_displayInBrowserContraintsInterface := l_displayInBrowserContraintsInterface
    RETURN NIL

    
METHOD getTwoDimensionContraints_1(l_twoDimensionConstraintsInterface) CLASS AdvertisementAreaConstraints
        Self:f_twoDimensionConstraintsInterface := l_twoDimensionConstraintsInterface
    RETURN NIL

    
METHOD getDisplayInBrowserContraints_0() CLASS AdvertisementAreaConstraints
        RETURN Self:f_displayInBrowserContraintsInterface

    
METHOD getTwoDimensionContraints_0() CLASS AdvertisementAreaConstraints
        RETURN Self:f_twoDimensionConstraintsInterface



