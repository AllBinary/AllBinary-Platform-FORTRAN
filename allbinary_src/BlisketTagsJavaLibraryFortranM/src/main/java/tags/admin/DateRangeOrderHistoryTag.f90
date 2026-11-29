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
! package tags.admin
module DateRangeOrderHistoryTag_m
  use JR_m
  use AbResponseHandler_m
  use LogUtil_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: DateRangeOrderHistoryTag
    character(len=:), allocatable :: f_status
  contains
    procedure :: jm_setStatus_1 => DateRangeOrderHistoryTag_jm_setStatus_1
    procedure :: jm_doStartTag_0 => DateRangeOrderHistoryTag_jm_doStartTag_0
  end type


contains

  function DateRangeOrderHistoryTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DateRangeOrderHistoryTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DateRangeOrderHistoryTag)
      jresult => object
    end select
  end function

  recursive function DateRangeOrderHistoryTag_jnew_0() result(this)
    class(DateRangeOrderHistoryTag), pointer :: this
    allocate(this)
    this%jclass = 'DateRangeOrderHistoryTag'
    this%f_status = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        continue ! super()
  end function

  recursive subroutine DateRangeOrderHistoryTag_jm_setStatus_1(this, j_value)
    class(DateRangeOrderHistoryTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_status = j_value
  end subroutine

  recursive function DateRangeOrderHistoryTag_jm_doStartTag_0(this) result(jresult)
    class(DateRangeOrderHistoryTag), target :: this
    integer(4) :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp1
    character(len=:), allocatable :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N69329 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N69329%jm_contains_1(jtemp1%f_JSPTAG)) then
                call this%f_logUtil%jm_putF_3('Tag Start', this, this%f_tagStrings%f_DO_START_TAG)
            end if
            end associate
            call this%jm_setName_1('Range Order History View')
            call this%jm_setObjectFile_1('views.admin.orderhistory.DateRangeOrderHistoryView')
            if (associated(this%jm_getCommand_0())) then
                jtemp2 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp2, GLOBALS2_jstatic_VIEW()) == 0)) then
                    continue
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                jresult = this%StoreValidationTransformTag%jm_doStartTag_0()
                return
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module DateRangeOrderHistoryTag_m

function DateRangeOrderHistoryTag_jnew_0_jext() result(this)
  use DateRangeOrderHistoryTag_m, only: JObject, DateRangeOrderHistoryTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => DateRangeOrderHistoryTag_jnew_0()
end function

