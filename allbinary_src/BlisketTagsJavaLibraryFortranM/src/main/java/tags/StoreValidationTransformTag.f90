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
! package tags
module StoreValidationTransformTag_m
  use JR_m
  use StoreFrontData_m
  use AbResponseHandler_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ValidationTransformTag_m
  implicit none

  type, extends(ValidationTransformTag) :: StoreValidationTransformTag
  contains
    procedure :: jm_setStoreName_1 => StoreValidationTransformTag_jm_setStoreName_1
    procedure :: jm_doStartTag_0 => StoreValidationTransformTag_jm_doStartTag_0
  end type


contains

  function StoreValidationTransformTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreValidationTransformTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreValidationTransformTag)
      jresult => object
    end select
  end function

  recursive function StoreValidationTransformTag_jnew_0() result(this)
    class(StoreValidationTransformTag), pointer :: this
    allocate(this)
    this%jclass = 'StoreValidationTransformTag'
    this%f_storeName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
  end function

  recursive subroutine StoreValidationTransformTag_jm_setStoreName_1(this, j_value)
    class(StoreValidationTransformTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp1
    class(StoreFrontData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_storeName = j_value
        jtemp2 => StoreFrontData_jm_getInstance_0()
        jtemp1 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp1%jm_put_2(jtemp2%f_NAME, this%f_storeName)
  end subroutine

  recursive function StoreValidationTransformTag_jm_doStartTag_0(this) result(jresult)
    class(StoreValidationTransformTag), target :: this
    integer(4) :: jresult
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
            associate (jstatic_N69196 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69196%jm_contains_1(jtemp3%f_JSPTAG)) then
                call this%f_logUtil%jm_putF_3('Tag Start', this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            jresult = this%ValidationTransformTag%jm_doStartTag_0()
            return
  end function
end module StoreValidationTransformTag_m

function StoreValidationTransformTag_jnew_0_jext() result(this)
  use StoreValidationTransformTag_m, only: JObject, StoreValidationTransformTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => StoreValidationTransformTag_jnew_0()
end function

