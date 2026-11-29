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
! package org.allbinary.logic.visual.transform.data
module TransformStoreDocument_m
  use JR_m
  use StoreFrontViewFactory_m
  use RequestParams_m
  use WeblisketSession_m
  use LogUtil_m
  use SearchRequest_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformHttpRequestDocument_m
  use Node_m
  use DomNodeInterface_m
  use StoreFrontInterface_m
  use SearchParams_m
  implicit none

  type, extends(TransformHttpRequestDocument) :: TransformStoreDocument
  end type


contains

  function TransformStoreDocument_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformStoreDocument), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformStoreDocument)
      jresult => object
    end select
  end function

  recursive function TransformStoreDocument_jnew_2(j_pageContext, j_weblisketSession) result(this)
    class(PageContext), target, optional :: j_pageContext
    class(WeblisketSession), target, optional :: j_weblisketSession
    class(TransformStoreDocument), pointer :: this
    character(len=:), allocatable :: j_storeName
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(Node), pointer :: jtemp2
    class(DomNodeInterface), pointer :: jtemp3
    class(Node), pointer :: jtemp4
    class(RequestParams), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformStoreDocument'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        continue ! try
            j_storeName = j_weblisketSession%jm_getStoreName_0()
            associate (jstatic_N70259 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70259%jm_contains_1(jtemp1%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Using Session StoreName: ' // j_storeName), this, this%f_commonStrings%f_CONSTRUCTOR)
            end if
            end associate
            jtemp3 => StoreFrontViewFactory_jm_getInstance_1(j_storeName)
            jtemp2 => this%jm_getBaseNode_0()
            jdiscardRef => jtemp2%jm_appendChild_1(jtemp3%jm_toXmlNode_1(this%jm_getDoc_0()))
            jtemp5 => RequestParams_jnew_1(HttpServletRequest_jcast(j_pageContext%jm_getRequest_0()))
            jtemp4 => this%jm_getBaseNode_0()
            jdiscardRef => jtemp4%jm_appendChild_1(jtemp5%jm_toXmlNode_1(this%jm_getDoc_0()))
  end function

  recursive function TransformStoreDocument_jnew_1(j_searchRequest) result(this)
    class(SearchRequest), target, optional :: j_searchRequest
    class(TransformStoreDocument), pointer :: this
    class(Node), pointer :: jtemp7
    class(DomNodeInterface), pointer :: jtemp8
    class(StoreFrontInterface), pointer :: jtemp9
    class(Node), pointer :: jtemp10
    class(SearchParams), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformStoreDocument'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        continue ! try
            jtemp9 => j_searchRequest%jm_getStoreFront_0()
            jtemp8 => StoreFrontViewFactory_jm_getInstance_1(jtemp9%jm_getName_0())
            jtemp7 => this%jm_getBaseNode_0()
            jdiscardRef => jtemp7%jm_appendChild_1(jtemp8%jm_toXmlNode_1(this%jm_getDoc_0()))
            jtemp11 => j_searchRequest%jm_getParams_0()
            jtemp10 => this%jm_getBaseNode_0()
            jdiscardRef => jtemp10%jm_appendChild_1(jtemp11%jm_getParamsNode_1(this%jm_getDoc_0()))
  end function
end module TransformStoreDocument_m

