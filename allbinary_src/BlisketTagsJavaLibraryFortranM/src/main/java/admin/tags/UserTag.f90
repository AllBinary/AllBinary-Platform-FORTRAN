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
! package admin.tags
module UserTag_m
  use JR_m
  use UserHelperFactory_m
  use EntryData_m
  use UserRoleData_m
  use AbResponseHandler_m
  use TableTag_m
  implicit none

  type, extends(TableTag) :: UserTag
    character(len=:), allocatable :: f_role
    character(len=:), allocatable :: f_enable
  contains
    procedure :: jm_setRole_1 => UserTag_jm_setRole_1
    procedure :: jm_setEnable_1 => UserTag_jm_setEnable_1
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserTag'
    this%f_role = ''
    this%f_enable = ''
    
    
        call this%jm_setTagHelperFactory_1(UserHelperFactory_jas_TagHelperFactoryInterface_jnew(UserHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(UserHelperFactory_jas_TagHelperFactoryInterface_jnew(UserHelperFactory_jnew_0()))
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

  recursive subroutine UserTag_jm_setEnable_1(this, j_value)
    class(UserTag), target :: this
    character(len=*), intent(in) :: j_value
    class(HashMap), pointer :: jtemp2
    class(EntryData), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_enable = j_value
        jtemp3 => EntryData_jm_getInstance_0()
        jtemp2 => this%jm_getPropertiesHashMap_0()
        jdiscardRef => jtemp2%jm_put_2(jtemp3%f_ENABLE, this%f_enable)
  end subroutine

  recursive function UserTag_jm_doStartTag_0(this) result(jresult)
    class(UserTag), target :: this
    integer(4) :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (this%jm_isEnabled_0()) then
                jresult = this%TableTag%jm_doStartTag_0()
                return
            end if
            jresult = TableTag_jstatic_SKIP_BODY()
            return
  end function
end module UserTag_m

function UserTag_jnew_0_jext() result(this)
  use UserTag_m, only: JObject, UserTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => UserTag_jnew_0()
end function

