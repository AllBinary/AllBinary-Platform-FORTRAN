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
! package org.allbinary.business.user.role
module UserRoleB_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use UserFactoryInterface_m
  use StringValidationUtil_m
  use UserRole_m
  use BasicUserRole_m
  use UserRoleFactory_m
  implicit none

  type, extends(UserRole) :: UserRoleB
  end type

  class(BasicArrayList), pointer, save :: UserRoleB_jcell_roleVector => null()
  logical, save :: UserRoleB_jset_roleVector = .false.

contains

  function UserRoleB_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserRoleB), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserRoleB)
      jresult => object
    end select
  end function

  function UserRoleB_jstatic_roleVector() result(jresult)
    class(BasicArrayList), pointer :: jresult
    if (.not. UserRoleB_jset_roleVector) then
      UserRoleB_jset_roleVector = .true.
      UserRoleB_jcell_roleVector => BasicArrayListD_jnew_0()
    end if
    jresult => UserRoleB_jcell_roleVector
  end function

  subroutine UserRoleB_jsetstatic_roleVector(jvalue)
    class(BasicArrayList), target, optional :: jvalue
    UserRoleB_jset_roleVector = .true.
    if (present(jvalue)) then
      UserRoleB_jcell_roleVector => jvalue
    else
      UserRoleB_jcell_roleVector => null()
    end if
  end subroutine

  recursive function UserRoleB_jnew_2(j_aBasicUserRole, j_aUserFactoryInterface) result(this)
    class(BasicUserRole), target, optional :: j_aBasicUserRole
    class(UserFactoryInterface), target, optional :: j_aUserFactoryInterface
    class(UserRoleB), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'UserRoleB'
        continue ! super()
        associate (jstaticref1 => UserRoleB_jstatic_roleVector())
        jdiscardBoolean = jstaticref1%jm_add_1(this)
        end associate
  end function

  recursive function UserRoleB_jm_getRole_1(j_role) result(jresult)
    character(len=*), intent(in) :: j_role
    class(UserRole), pointer :: jresult
    class(BasicArrayList), pointer :: j_roleVector
    integer(4) :: j_size
    class(UserRole), pointer :: j_userRole
    integer(4) :: j_index
    class(StringValidationUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call UserRoleFactory_jm_getInstance_0()
        jtemp1 => StringValidationUtil_jm_getInstance_0()
        if ((.not. jtemp1%jm_isEmpty_1(j_role))) then
            j_roleVector => UserRoleB_jm_getAll_0()
            j_size = j_roleVector%jm_size_0()
            j_index = 0
            do while ((j_index < j_size))
                j_userRole => UserRole_jcast(j_roleVector%jm_get_1(j_index))
                if ((JR_compareTo(j_role, j_userRole%jm_toString_0()) == 0)) then
                    jresult => j_userRole
                    return
                end if
                j_index = j_index + 1
            end do
        end if
        error stop JR_toString(JR_newJObject('Exception'))
  end function

  recursive function UserRoleB_jm_getAll_0() result(jresult)
    class(BasicArrayList), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call UserRoleFactory_jm_getInstance_0()
        jresult => UserRoleB_jstatic_roleVector()
        return
  end function
end module UserRoleB_m

