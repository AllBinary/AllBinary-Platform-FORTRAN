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
! package org.allbinary.logic.system.hardware.components.android
module UnknownHardware_m
  use JR_m
  use HardwareComponentInterface_m
  implicit none

  type, extends(HardwareComponentInterface) :: UnknownHardware
    character(len=:), allocatable :: f_data
  contains
    procedure :: jm_compareTo_1 => UnknownHardware_jm_compareTo_1
    procedure :: jm_toString_0 => UnknownHardware_jm_toString_0
  end type


contains

  function UnknownHardware_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UnknownHardware), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UnknownHardware)
      jresult => object
    end select
  end function

  recursive function UnknownHardware_jnew_1(j_data) result(this)
    character(len=*), intent(in) :: j_data
    class(UnknownHardware), pointer :: this
    allocate(this)
    this%jclass = 'UnknownHardware'
    this%f_data = ''
    
        this%f_data = j_data
  end function

  recursive function UnknownHardware_jm_compareTo_1(this, j_componentInterface) result(jresult)
    class(UnknownHardware), target :: this
    class(HardwareComponentInterface), target, optional :: j_componentInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function UnknownHardware_jm_toString_0(this) result(jresult)
    class(UnknownHardware), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_data
        return
  end function
end module UnknownHardware_m

