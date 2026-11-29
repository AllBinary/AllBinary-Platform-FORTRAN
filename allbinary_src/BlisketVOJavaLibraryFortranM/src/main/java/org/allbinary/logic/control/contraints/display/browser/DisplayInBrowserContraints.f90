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
! package org.allbinary.logic.control.contraints.display.browser
module DisplayInBrowserContraints_m
  use JR_m
  use Node_m
  use DisplayInBrowserContraintsInterface_m
  implicit none

  type, extends(DisplayInBrowserContraintsInterface) :: DisplayInBrowserContraints
    logical :: f_frameable = .false.
    logical :: f_mountable = .false.
    logical :: f_quickFrameable = .false.
    character(len=:), allocatable :: f_mountedLink
  contains
    procedure :: jm_isMountable_0 => DisplayInBrowserContraints_jm_isMountable_0
    procedure :: jm_setMountable_1 => DisplayInBrowserContraints_jm_setMountable_1
    procedure :: jm_isFrameable_0 => DisplayInBrowserContraints_jm_isFrameable_0
    procedure :: jm_setFrameable_1 => DisplayInBrowserContraints_jm_setFrameable_1
    procedure :: jm_isQuickFrameable_0 => DisplayInBrowserContraints_jm_isQuickFrameable_0
    procedure :: jm_setQuickFrameable_1 => DisplayInBrowserContraints_jm_setQuickFrameable_1
    procedure :: jm_getMountedLink_0 => DisplayInBrowserContraints_jm_getMountedLink_0
    procedure :: jm_setMountedLink_1 => DisplayInBrowserContraints_jm_setMountedLink_1
  end type


contains

  function DisplayInBrowserContraints_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DisplayInBrowserContraints), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DisplayInBrowserContraints)
      jresult => object
    end select
  end function

  recursive function DisplayInBrowserContraints_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(DisplayInBrowserContraints), pointer :: this
    allocate(this)
    this%jclass = 'DisplayInBrowserContraints'
    this%f_mountedLink = ''
    
    
    
    
        continue
  end function

  recursive function DisplayInBrowserContraints_jm_isMountable_0(this) result(jresult)
    class(DisplayInBrowserContraints), target :: this
    logical :: jresult
        jresult = this%f_mountable
        return
  end function

  recursive subroutine DisplayInBrowserContraints_jm_setMountable_1(this, j_canBeMounted)
    class(DisplayInBrowserContraints), target :: this
    logical, value :: j_canBeMounted
        this%f_mountable = j_canBeMounted
  end subroutine

  recursive function DisplayInBrowserContraints_jm_isFrameable_0(this) result(jresult)
    class(DisplayInBrowserContraints), target :: this
    logical :: jresult
        jresult = this%f_frameable
        return
  end function

  recursive subroutine DisplayInBrowserContraints_jm_setFrameable_1(this, j_canBeFramed)
    class(DisplayInBrowserContraints), target :: this
    logical, value :: j_canBeFramed
        this%f_frameable = j_canBeFramed
  end subroutine

  recursive function DisplayInBrowserContraints_jm_isQuickFrameable_0(this) result(jresult)
    class(DisplayInBrowserContraints), target :: this
    logical :: jresult
        jresult = this%f_quickFrameable
        return
  end function

  recursive subroutine DisplayInBrowserContraints_jm_setQuickFrameable_1(this, j_canBeQuickFramed)
    class(DisplayInBrowserContraints), target :: this
    logical, value :: j_canBeQuickFramed
        this%f_quickFrameable = j_canBeQuickFramed
  end subroutine

  recursive function DisplayInBrowserContraints_jm_getMountedLink_0(this) result(jresult)
    class(DisplayInBrowserContraints), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_mountedLink
        return
  end function

  recursive subroutine DisplayInBrowserContraints_jm_setMountedLink_1(this, j_mountedLink)
    class(DisplayInBrowserContraints), target :: this
    character(len=*), intent(in) :: j_mountedLink
        this%f_mountedLink = j_mountedLink
  end subroutine
end module DisplayInBrowserContraints_m

