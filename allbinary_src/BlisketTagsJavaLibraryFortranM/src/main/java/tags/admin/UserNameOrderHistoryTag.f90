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
module UserNameOrderHistoryTag_m
  use JR_m
  use AbResponseHandler_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: UserNameOrderHistoryTag
    character(len=:), allocatable :: f_status
  contains
    procedure :: jm_setStatus_1 => UserNameOrderHistoryTag_jm_setStatus_1
    procedure :: jm_doStartTag_0 => UserNameOrderHistoryTag_jm_doStartTag_0
  end type


contains

  function UserNameOrderHistoryTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserNameOrderHistoryTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserNameOrderHistoryTag)
      jresult => object
    end select
  end function

  recursive function UserNameOrderHistoryTag_jnew_0() result(this)
    class(UserNameOrderHistoryTag), pointer :: this
    allocate(this)
    this%jclass = 'UserNameOrderHistoryTag'
    this%f_status = ''
    
        continue ! super()
  end function

  recursive subroutine UserNameOrderHistoryTag_jm_setStatus_1(this, j_value)
    class(UserNameOrderHistoryTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_status = j_value
  end subroutine

  recursive function UserNameOrderHistoryTag_jm_doStartTag_0(this) result(jresult)
    class(UserNameOrderHistoryTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_setName_1('Range Order History View')
            call this%jm_setObjectFile_1('views.admin.orderhistory.UserNameOrderHistoryView')
            if (associated(this%jm_getCommand_0())) then
                jtemp1 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp1, GLOBALS2_jstatic_VIEW()) == 0)) then
                    continue
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                jresult = this%StoreValidationTransformTag%jm_doStartTag_0()
                return
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module UserNameOrderHistoryTag_m

function UserNameOrderHistoryTag_jnew_0_jext() result(this)
  use UserNameOrderHistoryTag_m, only: JObject, UserNameOrderHistoryTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => UserNameOrderHistoryTag_jnew_0()
end function

