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
! package views.business.context.modules.storefront
module HttpStoreComponentView_m
  use JR_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use StoreTransformer_m
  use TransformStoreDocumentFactory_m
  use TransformInfoInterface_m
  use CommonStrings_m
  use HttpComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(HttpComponentView) :: HttpStoreComponentView
  contains
    procedure :: jm_view_0 => HttpStoreComponentView_jm_view_0
  end type


contains

  function HttpStoreComponentView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HttpStoreComponentView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HttpStoreComponentView)
      jresult => object
    end select
  end function

  recursive function HttpStoreComponentView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(HttpStoreComponentView), pointer :: this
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
    this%jclass = 'HttpStoreComponentView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N70256 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70256%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        call this%jm_setTransformDocumentInterface_1(TransformStoreDocumentFactory_jm_getInstance_2(this%jm_getPageContext_0(), this%jm_getWeblisketSession_0()))
  end function

  recursive function HttpStoreComponentView_jm_view_0(this) result(jresult)
    class(HttpStoreComponentView), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_success
    character(len=:), allocatable :: j_result
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(StoreTransformer), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N70511 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70511%jm_contains_1(jtemp2%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'view')
            end if
            end associate
            call this%jm_toXmlDoc_0()
            j_success = XmlDocumentHelper_jm_toString_1(this%jm_getDoc_0())
            jtemp3 => StoreTransformer_jnew_2(this%f_abeClientInformation, this%jm_getTransformInfoInterface_0())
            j_result = jtemp3%jm_translate_1(j_success)
            jresult = j_result
            return
  end function
end module HttpStoreComponentView_m

