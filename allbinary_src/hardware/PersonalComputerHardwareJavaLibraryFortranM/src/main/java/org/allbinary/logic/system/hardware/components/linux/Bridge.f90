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
! package org.allbinary.logic.system.hardware.components.linux
module Bridge_m
  use JR_m
  use BridgeInterface_m
  use HardwareComponentInterface_m
  implicit none

  type, extends(HardwareComponentInterface) :: Bridge
    character(len=:), allocatable :: f_data
  contains
    procedure :: jm_compareTo_1 => Bridge_jm_compareTo_1
    procedure :: jm_toString_0 => Bridge_jm_toString_0
  end type

  ! Bridge used as a BridgeInterface
  type, extends(BridgeInterface) :: Bridge_jas_BridgeInterface
    class(Bridge), pointer :: jtarget => null()
  end type


contains

  function Bridge_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Bridge), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Bridge)
      jresult => object
    class is (Bridge_jas_BridgeInterface)
      jresult => object%jtarget
    end select
  end function

  function Bridge_jas_BridgeInterface_jnew(object) result(jresult)
    class(Bridge), target :: object
    class(Bridge_jas_BridgeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'Bridge'
    jresult%jtarget => object
  end function

  recursive function Bridge_jnew_1(j_data) result(this)
    character(len=*), intent(in) :: j_data
    class(Bridge), pointer :: this
    allocate(this)
    this%jclass = 'Bridge'
    this%f_data = ''
    
        this%f_data = j_data
  end function

  recursive function Bridge_jm_compareTo_1(this, j_componentInterface) result(jresult)
    class(Bridge), target :: this
    class(HardwareComponentInterface), target, optional :: j_componentInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function Bridge_jm_toString_0(this) result(jresult)
    class(Bridge), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_data
        return
  end function
end module Bridge_m

