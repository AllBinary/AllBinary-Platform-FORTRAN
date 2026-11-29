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
! package org.allbinary.media.graphics.geography.map.drop
module DropCellPositionGeneratorInterface_m
  use JR_m
  use AllBinaryGameLayerManager_m
  use AllBinaryLayerManager_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  implicit none

  type, extends(JObject) :: DropCellPositionGeneratorInterface
  contains
    procedure :: jm_getName_0 => DropCellPositionGeneratorInterface_jm_getName_0
    procedure :: jm_update_2 => DropCellPositionGeneratorInterface_jm_update_2
    procedure :: jm_processTick_1 => DropCellPositionGeneratorInterface_jm_processTick_1
    procedure :: jm_isDropAllowedAt_1 => DropCellPositionGeneratorInterface_jm_isDropAllowedAt_1
  end type


contains

  function DropCellPositionGeneratorInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DropCellPositionGeneratorInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DropCellPositionGeneratorInterface)
      jresult => object
    end select
  end function

  function DropCellPositionGeneratorInterface_jnew_0() result(this)
    class(DropCellPositionGeneratorInterface), pointer :: this
    allocate(this)
    this%jclass = 'DropCellPositionGeneratorInterface'
  end function

  recursive function DropCellPositionGeneratorInterface_jm_getName_0(this) result(jresult)
    class(DropCellPositionGeneratorInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: DropCellPositionGeneratorInterface.getName'
  end function

  recursive subroutine DropCellPositionGeneratorInterface_jm_update_2(this, j_allBinaryGameLayerManager, j_geographicMapInterface)
    class(DropCellPositionGeneratorInterface), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    error stop 'AbstractMethodError: DropCellPositionGeneratorInterface.update'
  end subroutine

  recursive subroutine DropCellPositionGeneratorInterface_jm_processTick_1(this, j_allBinaryLayerManager)
    class(DropCellPositionGeneratorInterface), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    error stop 'AbstractMethodError: DropCellPositionGeneratorInterface.processTick'
  end subroutine

  recursive function DropCellPositionGeneratorInterface_jm_isDropAllowedAt_1(this, j_geographicMapCellPosition) result(jresult)
    class(DropCellPositionGeneratorInterface), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    logical :: jresult
    error stop 'AbstractMethodError: DropCellPositionGeneratorInterface.isDropAllowedAt'
  end function
end module DropCellPositionGeneratorInterface_m

