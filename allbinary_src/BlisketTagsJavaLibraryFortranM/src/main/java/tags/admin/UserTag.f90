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
module UserTag_m
  use JR_m
  use UserRoleData_m
  use AbResponseHandler_m
  use SqlStrings_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: UserTag
    character(len=:), allocatable :: f_role
  contains
    procedure :: jm_setRole_1 => UserTag_jm_setRole_1
    procedure :: jm_doStartTag_0 => UserTag_jm_doStartTag_0
  end type


contains

  function UserTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserTag)
      jresult => object
    end select
  end function

  recursive function UserTag_jnew_0() result(this)
    class(UserTag), pointer :: this
    allocate(this)
    this%jclass = 'UserTag'
    this%f_role = ''
    
        continue
  end function

  recursive subroutine UserTag_jm_setRole_1(this, j_value)
    class(UserTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_role = j_value
        jtemp1 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp1%jm_put_2(UserRoleData_jstatic_NAME(), this%f_role)
  end subroutine

  recursive function UserTag_jm_doStartTag_0(this) result(jresult)
    class(UserTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    class(SqlStrings), pointer :: jtemp5
    character(len=:), allocatable :: jtemp6
    character(len=:), allocatable :: jtemp7
    character(len=:), allocatable :: jtemp8
    character(len=:), allocatable :: jtemp9
    class(SqlStrings), pointer :: jtemp10
    character(len=:), allocatable :: jtemp11
    character(len=:), allocatable :: jtemp12
    character(len=:), allocatable :: jtemp13
    character(len=:), allocatable :: jtemp14
    character(len=:), allocatable :: jtemp15
    logical :: jsc_N68211
    logical :: jsc_N68424
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (associated(this%jm_getCommand_0())) then
                jtemp2 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp2, GLOBALS2_jstatic_NEW()) == 0)) then
                    call this%jm_setName_1('New User View')
                    call this%jm_setObjectFile_1('views.admin.user.NewUserView')
                else
                    jtemp3 = this%jm_getCommand_0()
                jsc_N68211 = (JR_compareTo(jtemp3, this%f_commonStrings%f_INSERT) == 0)
                if (.not. jsc_N68211) then
                    jtemp4 = this%jm_getCommand_0()
                    jtemp5 => SqlStrings_jm_getInstance_0()
                    jsc_N68211 = (JR_compareTo(jtemp4, jtemp5%f_INSERT_INTO) == 0)
                end if
                if (jsc_N68211) then
                    call this%jm_setName_1('Add Validation User View')
                    call this%jm_setObjectFile_1('views.admin.user.AddValidationUserView')
                else
                    jtemp6 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp6, GLOBALS2_jstatic_VIEW()) == 0)) then
                    call this%jm_setName_1('Validation User View')
                    call this%jm_setObjectFile_1('views.admin.user.ViewValidationUserView')
                else
                    jtemp7 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp7, GLOBALS2_jstatic_EDIT()) == 0)) then
                    call this%jm_setName_1('Validation User View')
                    call this%jm_setObjectFile_1('views.admin.user.EditValidationUserView')
                else
                    jtemp8 = this%jm_getCommand_0()
                jsc_N68424 = (JR_compareTo(jtemp8, this%f_commonStrings%f_UPDATE) == 0)
                if (.not. jsc_N68424) then
                    jtemp9 = this%jm_getCommand_0()
                    jtemp10 => SqlStrings_jm_getInstance_0()
                    jsc_N68424 = (JR_compareTo(jtemp9, jtemp10%f_UPDATE) == 0)
                end if
                if (jsc_N68424) then
                    call this%jm_setName_1('Update Validation User View')
                    call this%jm_setObjectFile_1('views.admin.user.UpdateValidationUserView')
                else
                    jtemp11 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp11, this%f_commonStrings%f_DELETE) == 0)) then
                    call this%jm_setName_1('Delete Validation User View')
                    call this%jm_setObjectFile_1('views.admin.user.DeleteValidationUserView')
                else
                    jtemp12 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp12, GLOBALS2_jstatic_BACKUP()) == 0)) then
                    error stop JR_toString(JR_newJObject('Exception'))
                else
                    jtemp13 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp13, GLOBALS2_jstatic_RESTORE()) == 0)) then
                    error stop JR_toString(JR_newJObject('Exception'))
                else
                    jtemp14 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp14, this%f_commonStrings%f_DROP) == 0)) then
                    error stop JR_toString(JR_newJObject('Exception'))
                else
                    jtemp15 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp15, this%f_commonStrings%f_CREATE) == 0)) then
                    error stop JR_toString(JR_newJObject('Exception'))
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                end if
                end if
                end if
                end if
                end if
                end if
                end if
                end if
                end if
                jresult = this%StoreValidationTransformTag%jm_doStartTag_0()
                return
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module UserTag_m

function UserTag_jnew_0_jext() result(this)
  use UserTag_m, only: JObject, UserTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => UserTag_jnew_0()
end function

