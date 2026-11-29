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
! package tags.generic.user
module UsersTag_m
  use JR_m
  use UserRoleData_m
  use AbResponseHandler_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: UsersTag
    character(len=:), allocatable :: f_role
  contains
    procedure :: jm_setRole_1 => UsersTag_jm_setRole_1
    procedure :: jm_doStartTag_0 => UsersTag_jm_doStartTag_0
  end type


contains

  function UsersTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UsersTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UsersTag)
      jresult => object
    end select
  end function

  recursive function UsersTag_jnew_0() result(this)
    class(UsersTag), pointer :: this
    allocate(this)
    this%jclass = 'UsersTag'
    this%f_role = ''
    
        continue
  end function

  recursive subroutine UsersTag_jm_setRole_1(this, j_value)
    class(UsersTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_role = j_value
  end subroutine

  recursive function UsersTag_jm_doStartTag_0(this) result(jresult)
    class(UsersTag), target :: this
    integer(4) :: jresult
    class(HashMap), pointer :: jtemp1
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
            call this%jm_setName_1('Generic Users View')
            call this%jm_setObjectFile_1('views.generic.user.UsersValidationView')
            if (associated(this%jm_getCommand_0())) then
                jtemp1 => this%jm_getPropertiesHashMap_0()
                jdiscardRef => jtemp1%jm_put_2(UserRoleData_jstatic_NAME(), this%f_role)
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
end module UsersTag_m

function UsersTag_jnew_0_jext() result(this)
  use UsersTag_m, only: JObject, UsersTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => UsersTag_jnew_0()
end function

