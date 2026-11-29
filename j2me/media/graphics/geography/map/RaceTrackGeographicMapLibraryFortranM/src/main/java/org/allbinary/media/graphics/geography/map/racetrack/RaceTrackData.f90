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
! package org.allbinary.media.graphics.geography.map.racetrack
module RaceTrackData_m
  use JR_m
  use Image_m
  use NullImage_m
  use CellPosition_m
  use NullUtil_m
  use Integer_m
  implicit none

  type, extends(JObject) :: RaceTrackData
    class(Image), pointer :: f_tileSetImage => null()
    class(Image), pointer :: f_miniTileSetImage => null()
    integer(4) :: f_cellWidth = 0
    integer(4) :: f_cellHeight = 0
    integer(4) :: f_miniCellWidth = 0
    integer(4) :: f_miniCellHeight = 0
    integer(4), allocatable :: f_mapArray(:,:)
    integer(4), allocatable :: f_cellTypeIdToGeographicMapCellTypeArray(:)
    type(JRef), allocatable :: f_NO_OVER_PASSES_ARRAY(:)
    type(JRef), allocatable :: f_overPassGeographicMapCellPositionArray(:)
    integer(4) :: f_id = 0
  contains
    procedure :: jm_setMapArray_1 => RaceTrackData_jm_setMapArray_1
    procedure :: jm_getMapArray_0 => RaceTrackData_jm_getMapArray_0
    procedure :: jm_setCellTypeIdToGeographicMapCellTypeArray_1 => RaceTrackData_jm_setCellTypeIdToGeographicMapCellTypeArray_1
    procedure :: jm_getCellTypeIdToGeographicMapCellTypeArray_0 => RaceTrackData_jm_getCellTypeIdToGeographicMapCellTypeArray_0
    procedure :: jm_setCellWidth_1 => RaceTrackData_jm_setCellWidth_1
    procedure :: jm_getCellWidth_0 => RaceTrackData_jm_getCellWidth_0
    procedure :: jm_setCellHeight_1 => RaceTrackData_jm_setCellHeight_1
    procedure :: jm_getCellHeight_0 => RaceTrackData_jm_getCellHeight_0
    procedure :: jm_getOverPassGeographicMapCellPositionArray_0 => RaceTrackData_jm_getOverPassGeographicMapCellPositionArray_0
    procedure :: jm_setOverPassGeographicMapCellPositionArray_1 => RaceTrackData_jm_setOverPassGeographicMapCellPositionArray_1
    procedure :: jm_getTileSetImage_0 => RaceTrackData_jm_getTileSetImage_0
    procedure :: jm_setTileSetImage_1 => RaceTrackData_jm_setTileSetImage_1
    procedure :: jm_getMiniTileSetImage_0 => RaceTrackData_jm_getMiniTileSetImage_0
    procedure :: jm_setMiniTileSetImage_1 => RaceTrackData_jm_setMiniTileSetImage_1
    procedure :: jm_getMiniCellWidth_0 => RaceTrackData_jm_getMiniCellWidth_0
    procedure :: jm_setMiniCellWidth_1 => RaceTrackData_jm_setMiniCellWidth_1
    procedure :: jm_getMiniCellHeight_0 => RaceTrackData_jm_getMiniCellHeight_0
    procedure :: jm_setMiniCellHeight_1 => RaceTrackData_jm_setMiniCellHeight_1
    procedure :: jm_setId_1 => RaceTrackData_jm_setId_1
    procedure :: jm_getId_0 => RaceTrackData_jm_getId_0
  end type


contains

  function RaceTrackData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackData)
      jresult => object
    end select
  end function

  recursive function RaceTrackData_jnew_7(j_id, j_cellWidth, j_cellHeight, j_miniCellWidth, j_miniCellHeight, j_cellTypeIdToGeographicMapCellTypeArray, j_mapArray) result(this)
    integer(4), value :: j_id
    integer(4), value :: j_cellWidth
    integer(4), value :: j_cellHeight
    integer(4), value :: j_miniCellWidth
    integer(4), value :: j_miniCellHeight
    integer(4) :: j_cellTypeIdToGeographicMapCellTypeArray(:)
    integer(4) :: j_mapArray(:,:)
    class(RaceTrackData), pointer :: this
    class(NullUtil), pointer :: jtemp1
    class(NullUtil), pointer :: jtemp2
    allocate(this)
    this%jclass = 'RaceTrackData'
    this%f_tileSetImage => NullImage_jstatic_NULL_IMAGE()
    this%f_miniTileSetImage => NullImage_jstatic_NULL_IMAGE()
    this%f_cellWidth = 0
    this%f_cellHeight = 0
    this%f_miniCellWidth = 0
    this%f_miniCellHeight = 0
    jtemp1 => NullUtil_jm_getInstance_0()
    this%f_mapArray = jtemp1%f_NULL_INT_ARRAY_ARRAY
    jtemp2 => NullUtil_jm_getInstance_0()
    this%f_cellTypeIdToGeographicMapCellTypeArray = jtemp2%f_NULL_INT_ARRAY
    this%f_NO_OVER_PASSES_ARRAY = JR_newRefArray(0)
    this%f_overPassGeographicMapCellPositionArray = this%f_NO_OVER_PASSES_ARRAY
    
        this%f_id = j_id
        this%f_cellWidth = j_cellWidth
        this%f_cellHeight = j_cellHeight
        this%f_miniCellWidth = j_miniCellWidth
        this%f_miniCellHeight = j_miniCellHeight
        this%f_mapArray = j_mapArray
        this%f_cellTypeIdToGeographicMapCellTypeArray = j_cellTypeIdToGeographicMapCellTypeArray
  end function

  recursive subroutine RaceTrackData_jm_setMapArray_1(this, j_mapArray)
    class(RaceTrackData), target :: this
    integer(4) :: j_mapArray(:,:)
        this%f_mapArray = j_mapArray
  end subroutine

  recursive function RaceTrackData_jm_getMapArray_0(this) result(jresult)
    class(RaceTrackData), target :: this
    integer(4), allocatable :: jresult(:,:)
        jresult = this%f_mapArray
        return
  end function

  recursive subroutine RaceTrackData_jm_setCellTypeIdToGeographicMapCellTypeArray_1(this, j_cellTypeIdToGeographicMapCellTypeArray)
    class(RaceTrackData), target :: this
    integer(4) :: j_cellTypeIdToGeographicMapCellTypeArray(:)
        this%f_cellTypeIdToGeographicMapCellTypeArray = j_cellTypeIdToGeographicMapCellTypeArray
  end subroutine

  recursive function RaceTrackData_jm_getCellTypeIdToGeographicMapCellTypeArray_0(this) result(jresult)
    class(RaceTrackData), target :: this
    integer(4), allocatable :: jresult(:)
        jresult = this%f_cellTypeIdToGeographicMapCellTypeArray
        return
  end function

  recursive subroutine RaceTrackData_jm_setCellWidth_1(this, j_cellWidth)
    class(RaceTrackData), target :: this
    integer(4), value :: j_cellWidth
        this%f_cellWidth = j_cellWidth
  end subroutine

  recursive function RaceTrackData_jm_getCellWidth_0(this) result(jresult)
    class(RaceTrackData), target :: this
    integer(4) :: jresult
        jresult = this%f_cellWidth
        return
  end function

  recursive subroutine RaceTrackData_jm_setCellHeight_1(this, j_cellHeight)
    class(RaceTrackData), target :: this
    integer(4), value :: j_cellHeight
        this%f_cellHeight = j_cellHeight
  end subroutine

  recursive function RaceTrackData_jm_getCellHeight_0(this) result(jresult)
    class(RaceTrackData), target :: this
    integer(4) :: jresult
        jresult = this%f_cellHeight
        return
  end function

  recursive function RaceTrackData_jm_getOverPassGeographicMapCellPositionArray_0(this) result(jresult)
    class(RaceTrackData), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_overPassGeographicMapCellPositionArray
        return
  end function

  recursive subroutine RaceTrackData_jm_setOverPassGeographicMapCellPositionArray_1(this, j_overPassGeographicMapCellPositionArray)
    class(RaceTrackData), target :: this
    type(JRef) :: j_overPassGeographicMapCellPositionArray(:)
        this%f_overPassGeographicMapCellPositionArray = j_overPassGeographicMapCellPositionArray
  end subroutine

  recursive function RaceTrackData_jm_getTileSetImage_0(this) result(jresult)
    class(RaceTrackData), target :: this
    class(Image), pointer :: jresult
        jresult => this%f_tileSetImage
        return
  end function

  recursive subroutine RaceTrackData_jm_setTileSetImage_1(this, j_tileSetImage)
    class(RaceTrackData), target :: this
    class(Image), target, optional :: j_tileSetImage
        this%f_tileSetImage => j_tileSetImage
  end subroutine

  recursive function RaceTrackData_jm_getMiniTileSetImage_0(this) result(jresult)
    class(RaceTrackData), target :: this
    class(Image), pointer :: jresult
        jresult => this%f_miniTileSetImage
        return
  end function

  recursive subroutine RaceTrackData_jm_setMiniTileSetImage_1(this, j_miniTileSetImage)
    class(RaceTrackData), target :: this
    class(Image), target, optional :: j_miniTileSetImage
        this%f_miniTileSetImage => j_miniTileSetImage
  end subroutine

  recursive function RaceTrackData_jm_getMiniCellWidth_0(this) result(jresult)
    class(RaceTrackData), target :: this
    integer(4) :: jresult
        jresult = this%f_miniCellWidth
        return
  end function

  recursive subroutine RaceTrackData_jm_setMiniCellWidth_1(this, j_miniCellWidth)
    class(RaceTrackData), target :: this
    integer(4), value :: j_miniCellWidth
        this%f_miniCellWidth = j_miniCellWidth
  end subroutine

  recursive function RaceTrackData_jm_getMiniCellHeight_0(this) result(jresult)
    class(RaceTrackData), target :: this
    integer(4) :: jresult
        jresult = this%f_miniCellHeight
        return
  end function

  recursive subroutine RaceTrackData_jm_setMiniCellHeight_1(this, j_miniCellHeight)
    class(RaceTrackData), target :: this
    integer(4), value :: j_miniCellHeight
        this%f_miniCellHeight = j_miniCellHeight
  end subroutine

  recursive subroutine RaceTrackData_jm_setId_1(this, j_id)
    class(RaceTrackData), target :: this
    integer(4), value :: j_id
        this%f_id = j_id
  end subroutine

  recursive function RaceTrackData_jm_getId_0(this) result(jresult)
    class(RaceTrackData), target :: this
    integer(4) :: jresult
        jresult = this%f_id
        return
  end function
end module RaceTrackData_m

