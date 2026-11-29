!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.globals
module UrlGlobalsView_m
  use JR_m
  use HashMap_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use StdUtil_m
  use Document_m
  use Node_m
  use UrlGlobalsData_m
  implicit none

  type, extends(DomNodeInterface) :: UrlGlobalsView
  contains
    procedure :: jm_toXmlNode_1 => UrlGlobalsView_jm_toXmlNode_1
  end type


contains

  function UrlGlobalsView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UrlGlobalsView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UrlGlobalsView)
      jresult => object
    end select
  end function

  recursive function UrlGlobalsView_jnew_0() result(this)
    class(UrlGlobalsView), pointer :: this
    allocate(this)
    this%jclass = 'UrlGlobalsView'
        continue
  end function

  recursive function UrlGlobalsView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(UrlGlobalsView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(Node), pointer :: j_node
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        associate (jstatic_N67954 => DomNodeInterface_jstatic_URLGLOBALS())
        jdiscardRef => j_hashMap%jm_put_2(UrlGlobalsData_jstatic_WEBAPPPATH(), jstatic_N67954%jm_getWebappPath_0())
        end associate
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, UrlGlobalsData_jstatic_NAME(), j_hashMap)
        jresult => j_node
        return
  end function
end module UrlGlobalsView_m

