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
! package org.allbinary.media.graphics.geography.map
module GeographicMapInterface_m
  use JR_m
  use AllBinaryTiledLayer_m
  use BasicColor_m
  use ABLayer_m
  use Integer_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellPositionFactoryInterface_m
  implicit none

  type, extends(JObject) :: GeographicMapInterface
  contains
    procedure :: jm_getId_0 => GeographicMapInterface_jm_getId_0
    procedure :: jm_getName_0 => GeographicMapInterface_jm_getName_0
    procedure :: jm_reset_0 => GeographicMapInterface_jm_reset_0
    procedure :: jm_getAllBinaryTiledLayer_0 => GeographicMapInterface_jm_getAllBinaryTiledLayer_0
    procedure :: jm_getCellPositionsAt_3 => GeographicMapInterface_jm_getCellPositionsAt_3
    procedure :: jm_getCellPositionAtXY_2 => GeographicMapInterface_jm_getCellPositionAtXY_2
    procedure :: jm_getCellPositionAtXYNoThrow_2 => GeographicMapInterface_jm_getCellPositionAtXYNoThrow_2
    procedure :: jm_getCellTypeFromMapCellTypeInt_1 => GeographicMapInterface_jm_getCellTypeFromMapCellTypeInt_1
    procedure :: jm_getCellTypeAtXY_2 => GeographicMapInterface_jm_getCellTypeAtXY_2
    procedure :: jm_getCellTypeAt_1 => GeographicMapInterface_jm_getCellTypeAt_1
    procedure :: jm_getGeographicMapCellPositionFactory_0 => GeographicMapInterface_jm_getGeographicMapCellPositionFactory_0
    procedure :: jm_getGeographicMapCellPositionFactoryInterface_0 => GeographicMapInterface_jm_getGeographicMapCellPosition_4ea7514b
    procedure :: jm_getForegroundBasicColor_0 => GeographicMapInterface_jm_getForegroundBasicColor_0
    procedure :: jm_getBackgroundBasicColor_0 => GeographicMapInterface_jm_getBackgroundBasicColor_0
  end type


contains

  function GeographicMapInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapInterface)
      jresult => object
    end select
  end function

  function GeographicMapInterface_jnew_0() result(this)
    class(GeographicMapInterface), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapInterface'
  end function

  recursive function GeographicMapInterface_jm_getId_0(this) result(jresult)
    class(GeographicMapInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getId'
  end function

  recursive function GeographicMapInterface_jm_getName_0(this) result(jresult)
    class(GeographicMapInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getName'
  end function

  recursive subroutine GeographicMapInterface_jm_reset_0(this)
    class(GeographicMapInterface), target :: this
    error stop 'AbstractMethodError: GeographicMapInterface.reset'
  end subroutine

  recursive function GeographicMapInterface_jm_getAllBinaryTiledLayer_0(this) result(jresult)
    class(GeographicMapInterface), target :: this
    class(AllBinaryTiledLayer), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getAllBinaryTiledLayer'
  end function

  recursive function GeographicMapInterface_jm_getCellPositionsAt_3(this, j_layer, j_currentCellPositionArray, j_cellPositionArray) result(jresult)
    class(GeographicMapInterface), target :: this
    class(ABLayer), target, optional :: j_layer
    type(JRef) :: j_currentCellPositionArray(:,:)
    type(JRef) :: j_cellPositionArray(:,:)
    logical :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getCellPositionsAt'
  end function

  recursive function GeographicMapInterface_jm_getCellPositionAtXY_2(this, j_x, j_y) result(jresult)
    class(GeographicMapInterface), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getCellPositionAtXY'
  end function

  recursive function GeographicMapInterface_jm_getCellPositionAtXYNoThrow_2(this, j_x, j_y) result(jresult)
    class(GeographicMapInterface), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getCellPositionAtXYNoThrow'
  end function

  recursive function GeographicMapInterface_jm_getCellTypeFromMapCellTypeInt_1(this, j_cellTypeId) result(jresult)
    class(GeographicMapInterface), target :: this
    integer(4), value :: j_cellTypeId
    integer(4) :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getCellTypeFromMapCellTypeInt'
  end function

  recursive function GeographicMapInterface_jm_getCellTypeAtXY_2(this, j_x, j_y) result(jresult)
    class(GeographicMapInterface), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellType), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getCellTypeAtXY'
  end function

  recursive function GeographicMapInterface_jm_getCellTypeAt_1(this, j_geographicMapCellPosition) result(jresult)
    class(GeographicMapInterface), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(GeographicMapCellType), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getCellTypeAt'
  end function

  recursive function GeographicMapInterface_jm_getGeographicMapCellPositionFactory_0(this) result(jresult)
    class(GeographicMapInterface), target :: this
    class(BasicGeographicMapCellPositionFactory), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getGeographicMapCellPositionFactory'
  end function

  recursive function GeographicMapInterface_jm_getGeographicMapCellPosition_4ea7514b(this) result(jresult)
    class(GeographicMapInterface), target :: this
    class(GeographicMapCellPositionFactoryInterface), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getGeographicMapCellPositionFactoryInterface'
  end function

  recursive function GeographicMapInterface_jm_getForegroundBasicColor_0(this) result(jresult)
    class(GeographicMapInterface), target :: this
    class(BasicColor), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getForegroundBasicColor'
  end function

  recursive function GeographicMapInterface_jm_getBackgroundBasicColor_0(this) result(jresult)
    class(GeographicMapInterface), target :: this
    class(BasicColor), pointer :: jresult
    error stop 'AbstractMethodError: GeographicMapInterface.getBackgroundBasicColor'
  end function
end module GeographicMapInterface_m

