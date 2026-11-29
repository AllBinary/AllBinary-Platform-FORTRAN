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
! package org.allbinary.business.user
module CreateUserFactory_m
  use JR_m
  use HashMap_m
  use UserRole_m
  use UserRoleB_m
  use UserRoleData_m
  use StringValidationUtil_m
  use UserInterface_m
  use UserFactoryInterface_m
  implicit none

  type, extends(JObject) :: CreateUserFactory
  end type


contains

  function CreateUserFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CreateUserFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CreateUserFactory)
      jresult => object
    end select
  end function

  recursive function CreateUserFactory_jnew_0() result(this)
    class(CreateUserFactory), pointer :: this
    allocate(this)
    this%jclass = 'CreateUserFactory'
        continue
  end function

  recursive function CreateUserFactory_jm_getInstance_1(j_hashMap) result(jresult)
    class(HashMap), target, optional :: j_hashMap
    class(UserInterface), pointer :: jresult
    character(len=:), allocatable :: j_roleString
    class(UserRole), pointer :: j_role
    class(StringValidationUtil), pointer :: jtemp1
    class(UserFactoryInterface), pointer :: jtemp2
        if (present(j_hashMap)) then
            associate (jstatic_N67572 => UserRoleData_jstatic_NAME())
            j_roleString = JR_toString(j_hashMap%jm_get_1(JR_toString(jstatic_N67572)))
            end associate
            jtemp1 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp1%jm_isEmpty_1(j_roleString))) then
                j_role => UserRoleB_jm_getRole_1(j_roleString)
                jtemp2 => j_role%jm_getUserFactory_0()
                jresult => jtemp2%jm_getInstance_1(j_hashMap)
                return
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function
end module CreateUserFactory_m

