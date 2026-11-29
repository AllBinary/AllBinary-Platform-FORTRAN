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
module BaseDropCellPositionGenerator_m
  use JR_m
  use AllBinaryGameLayerManager_m
  use AllBinaryLayerManager_m
  use GeographicMapCellPosition_m
  use BasicGeographicMap_m
  use DropCellPositionGeneratorInterface_m
  implicit none

  type, extends(DropCellPositionGeneratorInterface) :: BaseDropCellPositionGenerator
  contains
    procedure :: jm_getName_0 => BaseDropCellPositionGenerator_jm_getName_0
    procedure :: jm_update_2 => BaseDropCellPositionGenerator_jm_update_2
    procedure :: jm_isDropAllowedAt_1 => BaseDropCellPositionGenerator_jm_isDropAllowedAt_1
    procedure :: jm_processTick_1 => BaseDropCellPositionGenerator_jm_processTick_1
  end type


contains

  function BaseDropCellPositionGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BaseDropCellPositionGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BaseDropCellPositionGenerator)
      jresult => object
    end select
  end function

  function BaseDropCellPositionGenerator_jnew_0() result(this)
    class(BaseDropCellPositionGenerator), pointer :: this
    allocate(this)
    this%jclass = 'BaseDropCellPositionGenerator'
  end function

  recursive function BaseDropCellPositionGenerator_jm_getName_0(this) result(jresult)
    class(BaseDropCellPositionGenerator), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: jtemp1
        jtemp1 = JR_className(this)
        jresult = jtemp1
        return
  end function

  recursive subroutine BaseDropCellPositionGenerator_jm_update_2(this, j_allBinaryGameLayerManager, j_geographicMapInterface)
    class(BaseDropCellPositionGenerator), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    continue
  end subroutine

  recursive function BaseDropCellPositionGenerator_jm_isDropAllowedAt_1(this, j_geographicMapCellPosition) result(jresult)
    class(BaseDropCellPositionGenerator), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive subroutine BaseDropCellPositionGenerator_jm_processTick_1(this, j_allBinaryLayerManager)
    class(BaseDropCellPositionGenerator), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    continue
  end subroutine
end module BaseDropCellPositionGenerator_m

