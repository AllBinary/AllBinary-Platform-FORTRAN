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
! package org.allbinary.graphics.j2me.workarea
module WorkAreaJPanelInterface_m
  use JR_m
  use Document_m
  use KeyListener_m
  implicit none

  type, extends(KeyListener) :: WorkAreaJPanelInterface
  contains
    procedure :: jm_getName_0 => WorkAreaJPanelInterface_jm_getName_0
    procedure :: jm_deselect_0 => WorkAreaJPanelInterface_jm_deselect_0
    procedure :: jm_select_0 => WorkAreaJPanelInterface_jm_select_0
    procedure :: jm_changeZoom_1 => WorkAreaJPanelInterface_jm_changeZoom_1
    procedure :: jm_explodeAll_0 => WorkAreaJPanelInterface_jm_explodeAll_0
    procedure :: jm_autoRotate_2 => WorkAreaJPanelInterface_jm_autoRotate_2
    procedure :: jm_autoExplode_2 => WorkAreaJPanelInterface_jm_autoExplode_2
    procedure :: jm_autoMirror_0 => WorkAreaJPanelInterface_jm_autoMirror_0
    procedure :: jm_play_0 => WorkAreaJPanelInterface_jm_play_0
    procedure :: jm_stop_0 => WorkAreaJPanelInterface_jm_stop_0
    procedure :: jm_isPlaying_0 => WorkAreaJPanelInterface_jm_isPlaying_0
    procedure :: jm_toDocument_0 => WorkAreaJPanelInterface_jm_toDocument_0
  end type


contains

  function WorkAreaJPanelInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkAreaJPanelInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkAreaJPanelInterface)
      jresult => object
    end select
  end function

  function WorkAreaJPanelInterface_jnew_0() result(this)
    class(WorkAreaJPanelInterface), pointer :: this
    allocate(this)
    this%jclass = 'WorkAreaJPanelInterface'
  end function

  recursive function WorkAreaJPanelInterface_jm_getName_0(this) result(jresult)
    class(WorkAreaJPanelInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: WorkAreaJPanelInterface.getName'
  end function

  recursive subroutine WorkAreaJPanelInterface_jm_deselect_0(this)
    class(WorkAreaJPanelInterface), target :: this
    error stop 'AbstractMethodError: WorkAreaJPanelInterface.deselect'
  end subroutine

  recursive subroutine WorkAreaJPanelInterface_jm_select_0(this)
    class(WorkAreaJPanelInterface), target :: this
    error stop 'AbstractMethodError: WorkAreaJPanelInterface.select'
  end subroutine

  recursive subroutine WorkAreaJPanelInterface_jm_changeZoom_1(this, j_factor)
    class(WorkAreaJPanelInterface), target :: this
    integer(4), value :: j_factor
    error stop 'AbstractMethodError: WorkAreaJPanelInterface.changeZoom'
  end subroutine

  recursive subroutine WorkAreaJPanelInterface_jm_explodeAll_0(this)
    class(WorkAreaJPanelInterface), target :: this
    error stop 'AbstractMethodError: WorkAreaJPanelInterface.explodeAll'
  end subroutine

  recursive subroutine WorkAreaJPanelInterface_jm_autoRotate_2(this, j_increments, j_totalAngle)
    class(WorkAreaJPanelInterface), target :: this
    integer(4), value :: j_increments
    integer(4), value :: j_totalAngle
    error stop 'AbstractMethodError: WorkAreaJPanelInterface.autoRotate'
  end subroutine

  recursive subroutine WorkAreaJPanelInterface_jm_autoExplode_2(this, j_numberOfFrames, j_explodeType)
    class(WorkAreaJPanelInterface), target :: this
    integer(4), value :: j_numberOfFrames
    integer(4), value :: j_explodeType
    error stop 'AbstractMethodError: WorkAreaJPanelInterface.autoExplode'
  end subroutine

  recursive subroutine WorkAreaJPanelInterface_jm_autoMirror_0(this)
    class(WorkAreaJPanelInterface), target :: this
    error stop 'AbstractMethodError: WorkAreaJPanelInterface.autoMirror'
  end subroutine

  recursive subroutine WorkAreaJPanelInterface_jm_play_0(this)
    class(WorkAreaJPanelInterface), target :: this
    error stop 'AbstractMethodError: WorkAreaJPanelInterface.play'
  end subroutine

  recursive subroutine WorkAreaJPanelInterface_jm_stop_0(this)
    class(WorkAreaJPanelInterface), target :: this
    error stop 'AbstractMethodError: WorkAreaJPanelInterface.stop'
  end subroutine

  recursive function WorkAreaJPanelInterface_jm_isPlaying_0(this) result(jresult)
    class(WorkAreaJPanelInterface), target :: this
    logical :: jresult
    error stop 'AbstractMethodError: WorkAreaJPanelInterface.isPlaying'
  end function

  recursive function WorkAreaJPanelInterface_jm_toDocument_0(this) result(jresult)
    class(WorkAreaJPanelInterface), target :: this
    class(Document), pointer :: jresult
    error stop 'AbstractMethodError: WorkAreaJPanelInterface.toDocument'
  end function
end module WorkAreaJPanelInterface_m

