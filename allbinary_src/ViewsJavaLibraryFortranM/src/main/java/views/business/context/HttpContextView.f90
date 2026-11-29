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
! package views.business.context
module HttpContextView_m
  use JR_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use ContextTransformer_m
  use TransformHttpRequestDocumentFactory_m
  use TransformInfoInterface_m
  use CommonStrings_m
  use HttpComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpComponentView) :: HttpContextView
  contains
    procedure :: jm_view_0 => HttpContextView_jm_view_0
  end type


contains

  function HttpContextView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HttpContextView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HttpContextView)
      jresult => object
    end select
  end function

  recursive function HttpContextView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(HttpContextView), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'HttpContextView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N70240 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70240%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        call this%jm_setTransformDocumentInterface_1(TransformHttpRequestDocumentFactory_jm_getInstance_2(this%jm_getPageContext_0(), this%jm_getWeblisketSession_0()))
  end function

  recursive function HttpContextView_jm_view_0(this) result(jresult)
    class(HttpContextView), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    class(ContextTransformer), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_toXmlDoc_0()
            j_success = XmlDocumentHelper_jm_toString_1(this%jm_getDoc_0())
            jtemp2 => ContextTransformer_jnew_2(this%f_abeClientInformation, this%jm_getTransformInfoInterface_0())
            j_result = jtemp2%jm_translate_1(j_success)
            jresult = j_result
            return
  end function
end module HttpContextView_m

