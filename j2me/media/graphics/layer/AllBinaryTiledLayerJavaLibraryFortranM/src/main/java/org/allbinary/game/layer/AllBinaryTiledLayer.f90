! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.layer
module AllBinaryTiledLayer_m
  use JR_m
  use Graphics_m
  use StringMaker_m
  use PaintableInterface_m
  use ABLayer_m
  use NamedInterface_m
  use Integer_m
  implicit none

  type, extends(ABLayer) :: AllBinaryTiledLayer
    integer(4) :: f_cellWidth = 0
    integer(4) :: f_cellHeight = 0
    integer(4) :: f_halfWidth = 0
    integer(4) :: f_halfHeight = 0
    integer(4) :: f_halfCellWidth = 0
    integer(4) :: f_halfCellHeight = 0
    integer(4) :: f_dataId = 0
  contains
    procedure :: jm_setCells_1 => AllBinaryTiledLayer_jm_setCells_1
    procedure :: jm_updateCells_3 => AllBinaryTiledLayer_jm_updateCells_3
    procedure :: jm_getName_0 => AllBinaryTiledLayer_jm_getName_0
    procedure :: jm_paint_1 => AllBinaryTiledLayer_jm_paint_1
    procedure :: jm_paintThreed_1 => AllBinaryTiledLayer_jm_paintThreed_1
    procedure :: jm_getX2_0 => AllBinaryTiledLayer_jm_getX2_0
    procedure :: jm_getY2_0 => AllBinaryTiledLayer_jm_getY2_0
    procedure :: jm_getZ2_0 => AllBinaryTiledLayer_jm_getZ2_0
    procedure :: jm_getCellWidth_0 => AllBinaryTiledLayer_jm_getCellWidth_0
    procedure :: jm_getCellHeight_0 => AllBinaryTiledLayer_jm_getCellHeight_0
    procedure :: jm_getCell_2 => AllBinaryTiledLayer_jm_getCell_2
    procedure :: jm_getColumns_0 => AllBinaryTiledLayer_jm_getColumns_0
    procedure :: jm_getRows_0 => AllBinaryTiledLayer_jm_getRows_0
    procedure :: jm_setCell_3 => AllBinaryTiledLayer_jm_setCell_3
    procedure :: jm_getHalfWidth_0 => AllBinaryTiledLayer_jm_getHalfWidth_0
    procedure :: jm_getHalfHeight_0 => AllBinaryTiledLayer_jm_getHalfHeight_0
    procedure :: jm_getDataId_0 => AllBinaryTiledLayer_jm_getDataId_0
    procedure :: jm_getHalfCellWidth_0 => AllBinaryTiledLayer_jm_getHalfCellWidth_0
    procedure :: jm_getHalfCellHeight_0 => AllBinaryTiledLayer_jm_getHalfCellHeight_0
    procedure :: jm_isOnTileLayer_2 => AllBinaryTiledLayer_jm_isOnTileLayer_2
    procedure :: jm_getAnimatedTile_1 => AllBinaryTiledLayer_jm_getAnimatedTile_1
  end type

  ! AllBinaryTiledLayer used as a NamedInterface
  type, extends(NamedInterface) :: AllBinaryTiledLayer_jas_NamedInterface
    class(AllBinaryTiledLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_getName_0 => AllBinaryTiledLayer_jas_NamedInterface_jm_getName_0
  end type

  ! AllBinaryTiledLayer used as a PaintableInterface
  type, extends(PaintableInterface) :: AllBinaryTiledLayer_jas_PaintableInterface
    class(AllBinaryTiledLayer), pointer :: jtarget => null()
  contains
    procedure :: jm_paint_1 => AllBinaryTiledLayer_jas_PaintableInterface_jm_paint_1
    procedure :: jm_paintThreed_1 => AllBinaryTiledLayer_jas_PaintableInterface_jm_paintThreed_1
  end type


contains

  function AllBinaryTiledLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryTiledLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryTiledLayer)
      jresult => object
    class is (AllBinaryTiledLayer_jas_NamedInterface)
      jresult => object%jtarget
    class is (AllBinaryTiledLayer_jas_PaintableInterface)
      jresult => object%jtarget
    end select
  end function

  function AllBinaryTiledLayer_jas_NamedInterface_jnew(object) result(jresult)
    class(AllBinaryTiledLayer), target :: object
    class(AllBinaryTiledLayer_jas_NamedInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AllBinaryTiledLayer'
    jresult%jtarget => object
  end function

  recursive function AllBinaryTiledLayer_jas_NamedInterface_jm_getName_0(this) result(jresult)
    class(AllBinaryTiledLayer_jas_NamedInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getName_0()
  end function

  function AllBinaryTiledLayer_jas_PaintableInterface_jnew(object) result(jresult)
    class(AllBinaryTiledLayer), target :: object
    class(AllBinaryTiledLayer_jas_PaintableInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AllBinaryTiledLayer'
    jresult%jtarget => object
  end function

  recursive subroutine AllBinaryTiledLayer_jas_PaintableInterface_jm_paint_1(this, j_graphics)
    class(AllBinaryTiledLayer_jas_PaintableInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    call this%jtarget%jm_paint_1(j_graphics)
  end subroutine

  recursive subroutine AllBinaryTiledLayer_jas_PaintableInterface_jm_paintThreed_1(this, j_graphics)
    class(AllBinaryTiledLayer_jas_PaintableInterface), target :: this
    class(Graphics), target, optional :: j_graphics
    call this%jtarget%jm_paintThreed_1(j_graphics)
  end subroutine

  recursive function AllBinaryTiledLayer_jnew_5(j_dataId, j_width, j_height, j_cellWidth, j_cellHeight) result(this)
    integer(4), value :: j_dataId
    integer(4), value :: j_width
    integer(4), value :: j_height
    integer(4), value :: j_cellWidth
    integer(4), value :: j_cellHeight
    class(AllBinaryTiledLayer), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AllBinaryTiledLayer'
    
    
    
    
    
    
    
        continue ! super()
        this%f_dataId = j_dataId
        call this%jm_setLayerWidth_1(j_width)
        call this%jm_setLayerHeight_1(j_height)
        call this%ABLayer%jm_setPosition_3(0, 0, 0)
        this%f_cellWidth = j_cellWidth
        this%f_cellHeight = j_cellHeight
        this%f_halfWidth = (shifta(this%jm_getWidth_0(), iand(1, 31)))
        this%f_halfHeight = (shifta(this%jm_getHeight_0(), iand(1, 31)))
        this%f_halfCellWidth = (shifta(j_cellWidth, iand(1, 31)))
        this%f_halfCellHeight = (shifta(j_cellHeight, iand(1, 31)))
  end function

  recursive subroutine AllBinaryTiledLayer_jm_setCells_1(this, j_mapTwoDArray)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: j_mapTwoDArray(:,:)
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_rows
    integer(4) :: j_columns
    integer(4) :: j_row
    integer(4) :: j_col
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('Start: r: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(size(j_mapTwoDArray, 1))
        jdiscardRef => j_stringBuffer%jm_append_1(' c: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(size(j_mapTwoDArray((0) + 1, :), 1))
        jdiscardRef => j_stringBuffer%jm_append_1(' rows: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getRows_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' columns: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getColumns_0())
        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'setCells')
        j_rows = this%jm_getRows_0()
        j_columns = this%jm_getColumns_0()
        j_col = 0
        do while ((j_col < j_columns))
            j_row = 0
            do while ((j_row < j_rows))
                call this%jm_setCell_3(j_col, j_row, j_mapTwoDArray((j_row) + 1, (j_col) + 1))
                j_row = j_row + 1
            end do
            j_col = j_col + 1
        end do
  end subroutine

  recursive subroutine AllBinaryTiledLayer_jm_updateCells_3(this, j_mapTwoDArray, j_fromTileId, j_toTileId)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: j_mapTwoDArray(:,:)
    integer(4), value :: j_fromTileId
    integer(4), value :: j_toTileId
    integer(4) :: j_rows
    integer(4) :: j_columns
    integer(4) :: j_row
    integer(4) :: j_col
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rows = this%jm_getRows_0()
        j_columns = this%jm_getColumns_0()
        j_col = 0
        do while ((j_col < j_columns))
            j_row = 0
            do while ((j_row < j_rows))
                if ((j_fromTileId == j_mapTwoDArray((j_row) + 1, (j_col) + 1))) then
                    j_mapTwoDArray((j_row) + 1, (j_col) + 1) = j_toTileId
                    call this%jm_setCell_3(j_col, j_row, j_mapTwoDArray((j_row) + 1, (j_col) + 1))
                end if
                j_row = j_row + 1
            end do
            j_col = j_col + 1
        end do
  end subroutine

  recursive function AllBinaryTiledLayer_jm_getName_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: jtemp1
        jtemp1 = JR_className(this)
        jresult = jtemp1
        return
  end function

  recursive subroutine AllBinaryTiledLayer_jm_paint_1(this, j_graphics)
    class(AllBinaryTiledLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    continue
  end subroutine

  recursive subroutine AllBinaryTiledLayer_jm_paintThreed_1(this, j_graphics)
    class(AllBinaryTiledLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    continue
  end subroutine

  recursive function AllBinaryTiledLayer_jm_getX2_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: jresult
        jresult = (this%f_x + this%jm_getWidth_0())
        return
  end function

  recursive function AllBinaryTiledLayer_jm_getY2_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: jresult
        jresult = (this%f_y + this%jm_getHeight_0())
        return
  end function

  recursive function AllBinaryTiledLayer_jm_getZ2_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: jresult
        jresult = ((this%f_z + this%jm_getDepth_0()))
        return
  end function

  recursive function AllBinaryTiledLayer_jm_getCellWidth_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_cellWidth
        return
  end function

  recursive function AllBinaryTiledLayer_jm_getCellHeight_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_cellHeight
        return
  end function

  recursive function AllBinaryTiledLayer_jm_getCell_2(this, j_col, j_row) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4), value :: j_col
    integer(4), value :: j_row
    integer(4) :: jresult
        jresult = (-1)
        return
  end function

  recursive function AllBinaryTiledLayer_jm_getColumns_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: jresult
        jresult = (-1)
        return
  end function

  recursive function AllBinaryTiledLayer_jm_getRows_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: jresult
        jresult = (-1)
        return
  end function

  recursive subroutine AllBinaryTiledLayer_jm_setCell_3(this, j_col, j_row, j_tileIndex)
    class(AllBinaryTiledLayer), target :: this
    integer(4), value :: j_col
    integer(4), value :: j_row
    integer(4), value :: j_tileIndex
    continue
  end subroutine

  recursive function AllBinaryTiledLayer_jm_getHalfWidth_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_halfWidth
        return
  end function

  recursive function AllBinaryTiledLayer_jm_getHalfHeight_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_halfHeight
        return
  end function

  recursive function AllBinaryTiledLayer_jm_getDataId_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_dataId
        return
  end function

  recursive function AllBinaryTiledLayer_jm_getHalfCellWidth_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_halfCellWidth
        return
  end function

  recursive function AllBinaryTiledLayer_jm_getHalfCellHeight_0(this) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_halfCellHeight
        return
  end function

  recursive function AllBinaryTiledLayer_jm_isOnTileLayer_2(this, j_column, j_row) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4), value :: j_column
    integer(4), value :: j_row
    logical :: jresult
    logical :: jsc_N72068
        jsc_N72068 = (this%jm_getColumns_0() > j_column)
        if (jsc_N72068) then
            jsc_N72068 = (this%jm_getRows_0() > j_row)
        end if
        if (((jsc_N72068 .and. (j_row >= 0)) .and. (j_column >= 0))) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function AllBinaryTiledLayer_jm_getAnimatedTile_1(this, j_animationTileIndex) result(jresult)
    class(AllBinaryTiledLayer), target :: this
    integer(4), value :: j_animationTileIndex
    integer(4) :: jresult
        jresult = j_animationTileIndex
        return
  end function
end module AllBinaryTiledLayer_m

