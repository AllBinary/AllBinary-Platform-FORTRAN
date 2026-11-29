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
module AllBinaryJ2METiledLayer_m
  use JR_m
  use Font_m
  use Graphics_m
  use TiledLayer_m
  use CommonSeps_m
  use StringMaker_m
  use Integer_m
  use AllBinaryTiledLayer_m
  implicit none

  type, extends(AllBinaryTiledLayer) :: AllBinaryJ2METiledLayer
    class(TiledLayer), pointer :: f_tiledLayerP => null()
    integer(4) :: f_debugColor = 0
    class(Font), pointer :: f_font2 => null()
  contains
    procedure :: jm_paint_1 => AllBinaryJ2METiledLayer_jm_paint_1
    procedure :: jm_paintDebug_1 => AllBinaryJ2METiledLayer_jm_paintDebug_1
    procedure :: jm_moveDXY_2 => AllBinaryJ2METiledLayer_jm_moveDXY_2
    procedure :: jm_setPosition_3 => AllBinaryJ2METiledLayer_jm_setPosition_3
    procedure :: jm_getTiledLayer_0 => AllBinaryJ2METiledLayer_jm_getTiledLayer_0
    procedure :: jm_getCellWidth_0 => AllBinaryJ2METiledLayer_jm_getCellWidth_0
    procedure :: jm_getCellHeight_0 => AllBinaryJ2METiledLayer_jm_getCellHeight_0
    procedure :: jm_getCell_2 => AllBinaryJ2METiledLayer_jm_getCell_2
    procedure :: jm_getColumns_0 => AllBinaryJ2METiledLayer_jm_getColumns_0
    procedure :: jm_getRows_0 => AllBinaryJ2METiledLayer_jm_getRows_0
    procedure :: jm_setCell_3 => AllBinaryJ2METiledLayer_jm_setCell_3
    procedure :: jm_getAnimatedTile_1 => AllBinaryJ2METiledLayer_jm_getAnimatedTile_1
  end type


contains

  function AllBinaryJ2METiledLayer_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryJ2METiledLayer), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryJ2METiledLayer)
      jresult => object
    end select
  end function

  recursive function AllBinaryJ2METiledLayer_jnew_4(j_dataId, j_tiledLayer, j_mapTwoDArray, j_debugColor) result(this)
    integer(4), value :: j_dataId
    class(TiledLayer), target, optional :: j_tiledLayer
    integer(4) :: j_mapTwoDArray(:,:)
    integer(4), value :: j_debugColor
    class(AllBinaryJ2METiledLayer), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AllBinaryJ2METiledLayer'
    
    
    this%f_font2 => Font_jm_getFont_3(Font_jstatic_FACE_SYSTEM(), Font_jstatic_STYLE_PLAIN(), 4)
        continue ! super()
        this%f_tiledLayerP => j_tiledLayer
        this%f_debugColor = j_debugColor
        call this%jm_setCells_1(j_mapTwoDArray)
  end function

  recursive subroutine AllBinaryJ2METiledLayer_jm_paint_1(this, j_graphics)
    class(AllBinaryJ2METiledLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_tiledLayerP%jm_paint_1(j_graphics)
  end subroutine

  recursive subroutine AllBinaryJ2METiledLayer_jm_paintDebug_1(this, j_graphics)
    class(AllBinaryJ2METiledLayer), target :: this
    class(Graphics), target, optional :: j_graphics
    class(Font), pointer :: j_font
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_firstColumn
    integer(4) :: j_firstRow
    integer(4) :: j_totalColumns
    integer(4) :: j_totalRows
    integer(4) :: j_x0
    integer(4) :: j_tile
    integer(4) :: j_tileHeight
    integer(4) :: j_tileWidth
    class(CommonSeps), pointer :: j_commonSeps
    class(StringMaker), pointer :: j_stringMaker
    integer(4) :: j_columnIndex
    integer(4) :: j_rowIndex
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    logical :: jfirst1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_font => j_graphics%jm_getFont_0()
        call j_graphics%jm_setFont_1(this%f_font2)
        call j_graphics%jm_setColor_1(this%f_debugColor)
        j_x = this%f_tiledLayerP%jm_getX_0()
        j_y = this%f_tiledLayerP%jm_getY_0()
        j_firstColumn = 0
        j_firstRow = 0
        j_totalColumns = this%f_tiledLayerP%jm_getColumns_0()
        j_totalRows = this%f_tiledLayerP%jm_getRows_0()
        j_x0 = j_x
        j_tile = 0
        j_tileHeight = this%f_tiledLayerP%jm_getCellHeight_0()
        j_tileWidth = this%f_tiledLayerP%jm_getCellWidth_0()
        j_commonSeps => CommonSeps_jm_getInstance_0()
        j_stringMaker => StringMaker_jnew_0()
        j_rowIndex = j_firstRow
        do while ((j_rowIndex < j_totalRows))
            j_x = j_x0
            j_columnIndex = j_firstColumn
            jfirst1 = .true.
            do
                if (.not. jfirst1) then
                    j_columnIndex = j_columnIndex + 1
                    j_x = (j_x + j_tileWidth)
                end if
                jfirst1 = .false.
                if (.not. ((j_columnIndex < j_totalColumns))) exit
                j_tile = this%f_tiledLayerP%jm_getCell_2(j_columnIndex, j_rowIndex)
                if ((j_tile < 0)) then
                    j_tile = this%f_tiledLayerP%jm_getAnimatedTile_1(j_tile)
                end if
                if ((j_tile == 0)) then
                    cycle
                end if
                j_tile = j_tile - 1
                jdiscardRef => j_stringMaker%jm_delete_2(0, j_stringMaker%jm_length_0())
                jtemp5 => j_stringMaker%jm_appendint_1(j_columnIndex)
                jtemp4 => jtemp5%jm_append_1(j_commonSeps%f_COMMA)
                jtemp3 => jtemp4%jm_appendint_1(j_rowIndex)
                jtemp2 => jtemp3%jm_append_1(j_commonSeps%f_COLON)
                jtemp1 => jtemp2%jm_appendint_1(j_tile)
                call j_graphics%jm_drawString_4(jtemp1%jm_toString_0(), (j_x + 5), (j_y + 10), 0)
            end do
            j_rowIndex = j_rowIndex + 1
            j_y = (j_y + j_tileHeight)
        end do
        call j_graphics%jm_setFont_1(j_font)
  end subroutine

  recursive subroutine AllBinaryJ2METiledLayer_jm_moveDXY_2(this, j_dx, j_dy)
    class(AllBinaryJ2METiledLayer), target :: this
    integer(4), value :: j_dx
    integer(4), value :: j_dy
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_tiledLayerP%jm_move_2(j_dx, j_dy)
        call this%AllBinaryTiledLayer%jm_moveDXY_2((-j_dx), (-j_dy))
  end subroutine

  recursive subroutine AllBinaryJ2METiledLayer_jm_setPosition_3(this, j_x, j_y, j_z)
    class(AllBinaryJ2METiledLayer), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_tiledLayerP%jm_setPosition_2(j_x, j_y)
        call this%AllBinaryTiledLayer%jm_setPosition_3((-j_x), (-j_y), j_z)
  end subroutine

  recursive function AllBinaryJ2METiledLayer_jm_getTiledLayer_0(this) result(jresult)
    class(AllBinaryJ2METiledLayer), target :: this
    class(TiledLayer), pointer :: jresult
        jresult => this%f_tiledLayerP
        return
  end function

  recursive function AllBinaryJ2METiledLayer_jm_getCellWidth_0(this) result(jresult)
    class(AllBinaryJ2METiledLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_tiledLayerP%jm_getCellWidth_0()
        return
  end function

  recursive function AllBinaryJ2METiledLayer_jm_getCellHeight_0(this) result(jresult)
    class(AllBinaryJ2METiledLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_tiledLayerP%jm_getCellHeight_0()
        return
  end function

  recursive function AllBinaryJ2METiledLayer_jm_getCell_2(this, j_col, j_row) result(jresult)
    class(AllBinaryJ2METiledLayer), target :: this
    integer(4), value :: j_col
    integer(4), value :: j_row
    integer(4) :: jresult
        jresult = this%f_tiledLayerP%jm_getCell_2(j_col, j_row)
        return
  end function

  recursive function AllBinaryJ2METiledLayer_jm_getColumns_0(this) result(jresult)
    class(AllBinaryJ2METiledLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_tiledLayerP%jm_getColumns_0()
        return
  end function

  recursive function AllBinaryJ2METiledLayer_jm_getRows_0(this) result(jresult)
    class(AllBinaryJ2METiledLayer), target :: this
    integer(4) :: jresult
        jresult = this%f_tiledLayerP%jm_getRows_0()
        return
  end function

  recursive subroutine AllBinaryJ2METiledLayer_jm_setCell_3(this, j_col, j_row, j_tileIndex)
    class(AllBinaryJ2METiledLayer), target :: this
    integer(4), value :: j_col
    integer(4), value :: j_row
    integer(4), value :: j_tileIndex
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_tiledLayerP%jm_setCell_3(j_col, j_row, j_tileIndex)
  end subroutine

  recursive function AllBinaryJ2METiledLayer_jm_getAnimatedTile_1(this, j_animationTileIndex) result(jresult)
    class(AllBinaryJ2METiledLayer), target :: this
    integer(4), value :: j_animationTileIndex
    integer(4) :: jresult
        jresult = this%f_tiledLayerP%jm_getAnimatedTile_1(j_animationTileIndex)
        return
  end function
end module AllBinaryJ2METiledLayer_m

