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
module SimpleGeographicMap_m
  use JR_m
  use AllBinaryTiledLayer_m
  use BasicColor_m
  use BasicColorFactory_m
  use CommonStrings_m
  use Integer_m
  use GeographicMapCellTypeFactory_m
  use GeographicMapCellType_m
  use GeographicMapCellPosition_m
  implicit none

  type, extends(JObject) :: SimpleGeographicMap
    class(CommonStrings), pointer :: f_commonStrings => null()
    integer(4) :: f_id = 0
    character(len=:), allocatable :: f_name
    integer(4), allocatable :: f_cellTypeIdToGeographicMapCellType(:)
    class(AllBinaryTiledLayer), pointer :: f_tiledLayer => null()
    class(BasicColor), pointer :: f_foregroundBasicColor => null()
    class(BasicColor), pointer :: f_backgroundBasicColor => null()
    class(GeographicMapCellTypeFactory), pointer :: f_geographicMapCellTypeFactory => null()
  contains
    procedure :: jm_getId_0 => SimpleGeographicMap_jm_getId_0
    procedure :: jm_getName_0 => SimpleGeographicMap_jm_getName_0
    procedure :: jm_reset_0 => SimpleGeographicMap_jm_reset_0
    procedure :: jm_getAllBinaryTiledLayer_0 => SimpleGeographicMap_jm_getAllBinaryTiledLayer_0
    procedure :: jm_getCellTypeAt_1 => SimpleGeographicMap_jm_getCellTypeAt_1
    procedure :: jm_getCellTypeFromMapCellTypeInt_1 => SimpleGeographicMap_jm_getCellTypeFromMapCellTypeInt_1
    procedure :: jm_getForegroundBasicColor_0 => SimpleGeographicMap_jm_getForegroundBasicColor_0
    procedure :: jm_setForegroundBasicColor_1 => SimpleGeographicMap_jm_setForegroundBasicColor_1
    procedure :: jm_getBackgroundBasicColor_0 => SimpleGeographicMap_jm_getBackgroundBasicColor_0
    procedure :: jm_setBackgroundBasicColor_1 => SimpleGeographicMap_jm_setBackgroundBasicColor_1
  end type


contains

  function SimpleGeographicMap_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SimpleGeographicMap), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SimpleGeographicMap)
      jresult => object
    end select
  end function

  recursive function SimpleGeographicMap_jnew_6(j_id, j_name, j_cellTypeIdToGeographicMapCellType, j_tiledLayer, j_foregroundBasicColor, j_backgroundBasicColor) result(this)
    integer(4), value :: j_id
    character(len=*), intent(in) :: j_name
    integer(4) :: j_cellTypeIdToGeographicMapCellType(:)
    class(AllBinaryTiledLayer), target, optional :: j_tiledLayer
    class(BasicColor), target, optional :: j_foregroundBasicColor
    class(BasicColor), target, optional :: j_backgroundBasicColor
    class(SimpleGeographicMap), pointer :: this
    class(BasicColorFactory), pointer :: jtemp1
    class(BasicColorFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'SimpleGeographicMap'
    this%f_name = ''
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
    
    
    jtemp1 => BasicColorFactory_jm_getInstance_0()
    this%f_foregroundBasicColor => jtemp1%f_NULL_COLOR
    jtemp2 => BasicColorFactory_jm_getInstance_0()
    this%f_backgroundBasicColor => jtemp2%f_NULL_COLOR
    this%f_geographicMapCellTypeFactory => GeographicMapCellTypeFactory_jm_getInstance_0()
        this%f_id = j_id
        this%f_name = j_name
        this%f_cellTypeIdToGeographicMapCellType = j_cellTypeIdToGeographicMapCellType
        this%f_tiledLayer => j_tiledLayer
        call this%jm_setBackgroundBasicColor_1(j_backgroundBasicColor)
        call this%jm_setForegroundBasicColor_1(j_foregroundBasicColor)
  end function

  recursive function SimpleGeographicMap_jm_getId_0(this) result(jresult)
    class(SimpleGeographicMap), target :: this
    integer(4) :: jresult
        jresult = this%f_id
        return
  end function

  recursive function SimpleGeographicMap_jm_getName_0(this) result(jresult)
    class(SimpleGeographicMap), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine SimpleGeographicMap_jm_reset_0(this)
    class(SimpleGeographicMap), target :: this
    continue
  end subroutine

  recursive function SimpleGeographicMap_jm_getAllBinaryTiledLayer_0(this) result(jresult)
    class(SimpleGeographicMap), target :: this
    class(AllBinaryTiledLayer), pointer :: jresult
        jresult => this%f_tiledLayer
        return
  end function

  recursive function SimpleGeographicMap_jm_getCellTypeAt_1(this, j_cellPosition) result(jresult)
    class(SimpleGeographicMap), target :: this
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    class(GeographicMapCellType), pointer :: jresult
    integer(4) :: j_i_column
    integer(4) :: j_i_row
    integer(4) :: j_cellTypeId
        j_i_column = j_cellPosition%jm_getColumn_0()
        j_i_row = j_cellPosition%jm_getRow_0()
        j_cellTypeId = this%f_tiledLayer%jm_getCell_2(j_i_column, j_i_row)
        if ((j_cellTypeId < 0)) then
            j_cellTypeId = this%f_tiledLayer%jm_getAnimatedTile_1(j_cellTypeId)
        end if
        jresult => this%f_geographicMapCellTypeFactory%jm_get_1(this%f_cellTypeIdToGeographicMapCellType((j_cellTypeId) + 1))
        return
  end function

  recursive function SimpleGeographicMap_jm_getCellTypeFromMapCellTypeInt_1(this, j_cellTypeId) result(jresult)
    class(SimpleGeographicMap), target :: this
    integer(4), value :: j_cellTypeId
    integer(4) :: jresult
        jresult = this%f_cellTypeIdToGeographicMapCellType((j_cellTypeId) + 1)
        return
  end function

  recursive function SimpleGeographicMap_jm_getForegroundBasicColor_0(this) result(jresult)
    class(SimpleGeographicMap), target :: this
    class(BasicColor), pointer :: jresult
        jresult => this%f_foregroundBasicColor
        return
  end function

  recursive subroutine SimpleGeographicMap_jm_setForegroundBasicColor_1(this, j_foregroundBasicColor)
    class(SimpleGeographicMap), target :: this
    class(BasicColor), target, optional :: j_foregroundBasicColor
        this%f_foregroundBasicColor => j_foregroundBasicColor
  end subroutine

  recursive function SimpleGeographicMap_jm_getBackgroundBasicColor_0(this) result(jresult)
    class(SimpleGeographicMap), target :: this
    class(BasicColor), pointer :: jresult
        jresult => this%f_backgroundBasicColor
        return
  end function

  recursive subroutine SimpleGeographicMap_jm_setBackgroundBasicColor_1(this, j_backgroundBasicColor)
    class(SimpleGeographicMap), target :: this
    class(BasicColor), target, optional :: j_backgroundBasicColor
        this%f_backgroundBasicColor => j_backgroundBasicColor
  end subroutine
end module SimpleGeographicMap_m

