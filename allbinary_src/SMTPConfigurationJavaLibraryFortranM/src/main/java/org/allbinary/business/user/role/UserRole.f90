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
module UserRole_m
  use JR_m
  use Serializable_m
  use UserFactoryInterface_m
  use BasicUserRole_m
  implicit none

  type, extends(JObject) :: UserRole
    class(BasicUserRole), pointer :: f_basicUserRole => null()
    class(UserFactoryInterface), pointer :: f_userFactoryInterface => null()
  contains
    procedure :: jm_toString_0 => UserRole_jm_toString_0
    procedure :: jm_getBasicUserRole_0 => UserRole_jm_getBasicUserRole_0
    procedure :: jm_getUserFactory_0 => UserRole_jm_getUserFactory_0
    procedure :: jm_getSessionTimeout_0 => UserRole_jm_getSessionTimeout_0
    procedure :: jm_getSessionInactivityTimeout_0 => UserRole_jm_getSessionInactivityTimeout_0
  end type


contains

  function UserRole_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserRole), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserRole)
      jresult => object
    end select
  end function

  recursive function UserRole_jnew_2(j_aBasicUserRole, j_aUserFactoryInterface) result(this)
    class(BasicUserRole), target, optional :: j_aBasicUserRole
    class(UserFactoryInterface), target, optional :: j_aUserFactoryInterface
    class(UserRole), pointer :: this
    allocate(this)
    this%jclass = 'UserRole'
    
    
        this%f_basicUserRole => j_aBasicUserRole
        this%f_userFactoryInterface => j_aUserFactoryInterface
  end function

  recursive function UserRole_jm_toString_0(this) result(jresult)
    class(UserRole), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_basicUserRole%jm_toString_0()
        return
  end function

  recursive function UserRole_jm_getBasicUserRole_0(this) result(jresult)
    class(UserRole), target :: this
    class(BasicUserRole), pointer :: jresult
        jresult => this%f_basicUserRole
        return
  end function

  recursive function UserRole_jm_getUserFactory_0(this) result(jresult)
    class(UserRole), target :: this
    class(UserFactoryInterface), pointer :: jresult
        jresult => this%f_userFactoryInterface
        return
  end function

  recursive function UserRole_jm_getSessionTimeout_0(this) result(jresult)
    class(UserRole), target :: this
    integer(8) :: jresult
        jresult = this%f_basicUserRole%jm_getSessionTimeout_0()
        return
  end function

  recursive function UserRole_jm_getSessionInactivityTimeout_0(this) result(jresult)
    class(UserRole), target :: this
    integer(8) :: jresult
        jresult = this%f_basicUserRole%jm_getSessionInactivityTimeout_0()
        return
  end function
end module UserRole_m

