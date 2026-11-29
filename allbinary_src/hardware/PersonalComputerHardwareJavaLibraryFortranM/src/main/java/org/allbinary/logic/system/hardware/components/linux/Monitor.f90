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
module Monitor_m
  use JR_m
  use HardwareComponentInterface_m
  use MonitorInterface_m
  implicit none

  type, extends(HardwareComponentInterface) :: Monitor
    character(len=:), allocatable :: f_data
  contains
    procedure :: jm_compareTo_1 => Monitor_jm_compareTo_1
    procedure :: jm_toString_0 => Monitor_jm_toString_0
  end type

  ! Monitor used as a MonitorInterface
  type, extends(MonitorInterface) :: Monitor_jas_MonitorInterface
    class(Monitor), pointer :: jtarget => null()
  end type


contains

  function Monitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Monitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Monitor)
      jresult => object
    class is (Monitor_jas_MonitorInterface)
      jresult => object%jtarget
    end select
  end function

  function Monitor_jas_MonitorInterface_jnew(object) result(jresult)
    class(Monitor), target :: object
    class(Monitor_jas_MonitorInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'Monitor'
    jresult%jtarget => object
  end function

  recursive function Monitor_jnew_1(j_data) result(this)
    character(len=*), intent(in) :: j_data
    class(Monitor), pointer :: this
    allocate(this)
    this%jclass = 'Monitor'
    this%f_data = ''
    
        this%f_data = j_data
  end function

  recursive function Monitor_jm_compareTo_1(this, j_componentInterface) result(jresult)
    class(Monitor), target :: this
    class(HardwareComponentInterface), target, optional :: j_componentInterface
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function Monitor_jm_toString_0(this) result(jresult)
    class(Monitor), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_data
        return
  end function
end module Monitor_m

