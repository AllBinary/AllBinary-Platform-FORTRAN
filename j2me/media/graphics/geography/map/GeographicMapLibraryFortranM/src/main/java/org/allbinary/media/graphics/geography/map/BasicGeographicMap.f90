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
module BasicGeographicMap_m
  use JR_m
  use AllBinaryTiledLayer_m
  use BasicColor_m
  use ABLayer_m
  use MathUtil_m
  use BasicArrayList_m
  use Integer_m
  use SimpleGeographicMap_m
  use GeographicMapInterface_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellPositionFactoryInterface_m
  use GeographicMapCellTypeFactory_m
  use GeographicMapCellPositionBaseFactory_m
  use GeographicMapCellPosition_m
  use SimpleGeographicMapCellPositionFactory_m
  use GeographicMapCellType_m
  implicit none

  type, extends(SimpleGeographicMap) :: BasicGeographicMap
    class(MathUtil), pointer :: f_mathUtil => null()
    class(BasicGeographicMapCellPositionFactory), pointer :: f_geographicMapCellPositionFactory => null()
    class(GeographicMapCellPositionFactoryInterface), pointer :: f_geographicMapCellPositionFactoryInterface => null()
  contains
    procedure :: jm_getCellPosition_2 => BasicGeographicMap_jm_getCellPosition_2
    procedure :: jm_getCellPositionNoThrow_2 => BasicGeographicMap_jm_getCellPositionNoThrow_2
    procedure :: jm_isOfFourDirections_2 => BasicGeographicMap_jm_isOfFourDirections_2
    procedure :: jm_getCellPositionAtXY_2 => BasicGeographicMap_jm_getCellPositionAtXY_2
    procedure :: jm_getCellPositionAtXYNoThrow_2 => BasicGeographicMap_jm_getCellPositionAtXYNoThrow_2
    procedure :: jm_isOnMap_1 => BasicGeographicMap_jm_isOnMap_1
    procedure :: jm_getCellPositionAtNoThrow_5 => BasicGeographicMap_jm_getCellPositionAtNoThrow_5
    procedure :: jm_getCellPositionsAt_3 => BasicGeographicMap_jm_getCellPositionsAt_3
    procedure :: jm_getCellTypeAtXY_2 => BasicGeographicMap_jm_getCellTypeAtXY_2
    procedure :: jm_getGeographicMapCellPositionFactory_0 => BasicGeographicMap_jm_getGeographicMapCellPositionFactory_0
    procedure :: jm_getGeographicMapCellPositionFactoryInterface_0 => BasicGeographicMap_jm_getGeographicMapCellPositionFact_fd44410e
    procedure :: jm_getGeographicMapCellTypeFactory_0 => BasicGeographicMap_jm_getGeographicMapCellTypeFactory_0
    procedure :: jm_getId_0 => BasicGeographicMap_jm_getId_0
    procedure :: jm_getName_0 => BasicGeographicMap_jm_getName_0
    procedure :: jm_reset_0 => BasicGeographicMap_jm_reset_0
    procedure :: jm_getAllBinaryTiledLayer_0 => BasicGeographicMap_jm_getAllBinaryTiledLayer_0
    procedure :: jm_getCellTypeFromMapCellTypeInt_1 => BasicGeographicMap_jm_getCellTypeFromMapCellTypeInt_1
    procedure :: jm_getCellTypeAt_1 => BasicGeographicMap_jm_getCellTypeAt_1
    procedure :: jm_getForegroundBasicColor_0 => BasicGeographicMap_jm_getForegroundBasicColor_0
    procedure :: jm_getBackgroundBasicColor_0 => BasicGeographicMap_jm_getBackgroundBasicColor_0
  end type

  ! BasicGeographicMap used as a GeographicMapInterface
  type, extends(GeographicMapInterface) :: BasicGeographicMap_jas_GeographicMapInterface
    class(BasicGeographicMap), pointer :: jtarget => null()
  contains
    procedure :: jm_getCellPositionAtXY_2 => BasicGeographicMap_jas_GeographicMapInterface_jm_getCe_7dbe09ac
    procedure :: jm_getCellPositionAtXYNoThrow_2 => BasicGeographicMap_jas_GeographicMapInterface_jm_getCe_e1fa77df
    procedure :: jm_getCellPositionsAt_3 => BasicGeographicMap_jas_GeographicMapInterface_jm_getCe_c4a7b135
    procedure :: jm_getCellTypeAtXY_2 => BasicGeographicMap_jas_GeographicMapInterface_jm_getCe_601bccfd
    procedure :: jm_getGeographicMapCellPositionFactory_0 => BasicGeographicMap_jas_GeographicMapInterface_jm_getGe_694fcb65
    procedure :: jm_getGeographicMapCellPositionFactoryInterface_0 => BasicGeographicMap_jas_GeographicMapInterface_jm_getGe_08536156
    procedure :: jm_getId_0 => BasicGeographicMap_jas_GeographicMapInterface_jm_getId_0
    procedure :: jm_getName_0 => BasicGeographicMap_jas_GeographicMapInterface_jm_getName_0
    procedure :: jm_reset_0 => BasicGeographicMap_jas_GeographicMapInterface_jm_reset_0
    procedure :: jm_getAllBinaryTiledLayer_0 => BasicGeographicMap_jas_GeographicMapInterface_jm_getAl_f1946054
    procedure :: jm_getCellTypeFromMapCellTypeInt_1 => BasicGeographicMap_jas_GeographicMapInterface_jm_getCe_7aa98ea9
    procedure :: jm_getCellTypeAt_1 => BasicGeographicMap_jas_GeographicMapInterface_jm_getCe_95cf8c7b
    procedure :: jm_getForegroundBasicColor_0 => BasicGeographicMap_jas_GeographicMapInterface_jm_getFo_a5361623
    procedure :: jm_getBackgroundBasicColor_0 => BasicGeographicMap_jas_GeographicMapInterface_jm_getBa_1a44798e
  end type

  type(JRef), allocatable, save :: BasicGeographicMap_jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(:)
  logical, save :: BasicGeographicMap_jset_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = .false.

contains

  function BasicGeographicMap_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGeographicMap), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGeographicMap)
      jresult => object
    class is (BasicGeographicMap_jas_GeographicMapInterface)
      jresult => object%jtarget
    end select
  end function

  function BasicGeographicMap_jas_GeographicMapInterface_jnew(object) result(jresult)
    class(BasicGeographicMap), target :: object
    class(BasicGeographicMap_jas_GeographicMapInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BasicGeographicMap'
    jresult%jtarget => object
  end function

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getCe_7dbe09ac(this, j_x, j_y) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
    jresult => this%jtarget%jm_getCellPositionAtXY_2(j_x, j_y)
  end function

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getCe_e1fa77df(this, j_x, j_y) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
    jresult => this%jtarget%jm_getCellPositionAtXYNoThrow_2(j_x, j_y)
  end function

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getCe_c4a7b135(this, j_layer, j_currentCellPositionArray, j_cellPositionArray) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    class(ABLayer), target, optional :: j_layer
    type(JRef) :: j_currentCellPositionArray(:,:)
    type(JRef) :: j_cellPositionArray(:,:)
    logical :: jresult
    jresult = this%jtarget%jm_getCellPositionsAt_3(j_layer, j_currentCellPositionArray, j_cellPositionArray)
  end function

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getCe_601bccfd(this, j_x, j_y) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellType), pointer :: jresult
    jresult => this%jtarget%jm_getCellTypeAtXY_2(j_x, j_y)
  end function

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getGe_694fcb65(this) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    class(BasicGeographicMapCellPositionFactory), pointer :: jresult
    jresult => this%jtarget%jm_getGeographicMapCellPositionFactory_0()
  end function

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getGe_08536156(this) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    class(GeographicMapCellPositionFactoryInterface), pointer :: jresult
    jresult => this%jtarget%jm_getGeographicMapCellPositionFactoryInterface_0()
  end function

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getId_0(this) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    integer(4) :: jresult
    jresult = this%jtarget%jm_getId_0()
  end function

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getName_0(this) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getName_0()
  end function

  recursive subroutine BasicGeographicMap_jas_GeographicMapInterface_jm_reset_0(this)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    call this%jtarget%jm_reset_0()
  end subroutine

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getAl_f1946054(this) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    class(AllBinaryTiledLayer), pointer :: jresult
    jresult => this%jtarget%jm_getAllBinaryTiledLayer_0()
  end function

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getCe_7aa98ea9(this, j_cellTypeId) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    integer(4), value :: j_cellTypeId
    integer(4) :: jresult
    jresult = this%jtarget%jm_getCellTypeFromMapCellTypeInt_1(j_cellTypeId)
  end function

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getCe_95cf8c7b(this, j_geographicMapCellPosition) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(GeographicMapCellType), pointer :: jresult
    jresult => this%jtarget%jm_getCellTypeAt_1(j_geographicMapCellPosition)
  end function

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getFo_a5361623(this) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    class(BasicColor), pointer :: jresult
    jresult => this%jtarget%jm_getForegroundBasicColor_0()
  end function

  recursive function BasicGeographicMap_jas_GeographicMapInterface_jm_getBa_1a44798e(this) result(jresult)
    class(BasicGeographicMap_jas_GeographicMapInterface), target :: this
    class(BasicColor), pointer :: jresult
    jresult => this%jtarget%jm_getBackgroundBasicColor_0()
  end function

  function BasicGeographicMap_jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY() result(jresult)
    type(JRef), allocatable :: jresult(:)
    if (.not. BasicGeographicMap_jset_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY) then
      BasicGeographicMap_jset_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = .true.
      BasicGeographicMap_jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = JR_newRefArray(0)
    end if
    jresult = BasicGeographicMap_jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
  end function

  subroutine BasicGeographicMap_jsetstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(jvalue)
    type(JRef) :: jvalue(:)
    BasicGeographicMap_jset_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = .true.
    BasicGeographicMap_jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = jvalue
  end subroutine

  recursive function BasicGeographicMap_jnew_9(j_id, j_name, j_cellTypeIdToGeographicMapCellType, j_tiledLayer, j_foregroundBasicColor, j_backgroundBasicColor, j_geographicMapCellPositionFactoryInterface, j_geographicMapCellPositionBaseFactory, j_geographicMapCellTypeFactory) result(this)
    integer(4), value :: j_id
    character(len=*), intent(in) :: j_name
    integer(4) :: j_cellTypeIdToGeographicMapCellType(:)
    class(AllBinaryTiledLayer), target, optional :: j_tiledLayer
    class(BasicColor), target, optional :: j_foregroundBasicColor
    class(BasicColor), target, optional :: j_backgroundBasicColor
    class(GeographicMapCellPositionFactoryInterface), target, optional :: j_geographicMapCellPositionFactoryInterface
    class(GeographicMapCellPositionBaseFactory), target, optional :: j_geographicMapCellPositionBaseFactory
    class(GeographicMapCellTypeFactory), target, optional :: j_geographicMapCellTypeFactory
    class(BasicGeographicMap), pointer :: this
    allocate(this)
    this%jclass = 'BasicGeographicMap'
    this%f_mathUtil => MathUtil_jm_getInstance_0()
    
    
    
        continue ! super()
        this%f_geographicMapCellPositionFactoryInterface => j_geographicMapCellPositionFactoryInterface
        this%f_geographicMapCellPositionFactory => j_geographicMapCellPositionBaseFactory%jm_getInstance_1(this)
        this%f_geographicMapCellTypeFactory => j_geographicMapCellTypeFactory
  end function

  recursive function BasicGeographicMap_jm_getCellPosition_2(this, j_direction, j_oldGeographicMapCellPosition) result(jresult)
    class(BasicGeographicMap), target :: this
    integer(4), value :: j_direction
    class(GeographicMapCellPosition), target, optional :: j_oldGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: jresult
        select case (j_direction)
        case (0)
                jresult => this%f_geographicMapCellPositionFactory%jm_getAt_2((j_oldGeographicMapCellPosition%jm_getColumn_0() - 1), j_oldGeographicMapCellPosition%jm_getRow_0())
                return
        case (1)
                jresult => this%f_geographicMapCellPositionFactory%jm_getAt_2((j_oldGeographicMapCellPosition%jm_getColumn_0() + 1), j_oldGeographicMapCellPosition%jm_getRow_0())
                return
        case (2)
                jresult => this%f_geographicMapCellPositionFactory%jm_getAt_2(j_oldGeographicMapCellPosition%jm_getColumn_0(), (j_oldGeographicMapCellPosition%jm_getRow_0() - 1))
                return
        case (3)
                jresult => this%f_geographicMapCellPositionFactory%jm_getAt_2(j_oldGeographicMapCellPosition%jm_getColumn_0(), (j_oldGeographicMapCellPosition%jm_getRow_0() + 1))
                return
        case default
                error stop JR_toString(JR_newJObject('Exception'))
        end select
  end function

  recursive function BasicGeographicMap_jm_getCellPositionNoThrow_2(this, j_direction, j_oldGeographicMapCellPosition) result(jresult)
    class(BasicGeographicMap), target :: this
    integer(4), value :: j_direction
    class(GeographicMapCellPosition), target, optional :: j_oldGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: jresult
    class(AllBinaryTiledLayer), pointer :: jtemp1
    class(AllBinaryTiledLayer), pointer :: jtemp2
        select case (j_direction)
        case (0)
                if (((j_oldGeographicMapCellPosition%jm_getColumn_0() - 1) >= 0)) then
                    jresult => this%f_geographicMapCellPositionFactory%jm_getAt_2((j_oldGeographicMapCellPosition%jm_getColumn_0() - 1), j_oldGeographicMapCellPosition%jm_getRow_0())
                    return
                else
                    jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
                    return
                end if
        case (1)
                jtemp1 => this%jm_getAllBinaryTiledLayer_0()
                if (((j_oldGeographicMapCellPosition%jm_getColumn_0() + 1) < jtemp1%jm_getColumns_0())) then
                    jresult => this%f_geographicMapCellPositionFactory%jm_getAt_2((j_oldGeographicMapCellPosition%jm_getColumn_0() + 1), j_oldGeographicMapCellPosition%jm_getRow_0())
                    return
                else
                    jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
                    return
                end if
        case (2)
                if (((j_oldGeographicMapCellPosition%jm_getRow_0() - 1) >= 0)) then
                    jresult => this%f_geographicMapCellPositionFactory%jm_getAt_2(j_oldGeographicMapCellPosition%jm_getColumn_0(), (j_oldGeographicMapCellPosition%jm_getRow_0() - 1))
                    return
                else
                    jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
                    return
                end if
        case (3)
                jtemp2 => this%jm_getAllBinaryTiledLayer_0()
                if (((j_oldGeographicMapCellPosition%jm_getRow_0() + 1) < jtemp2%jm_getRows_0())) then
                    jresult => this%f_geographicMapCellPositionFactory%jm_getAt_2(j_oldGeographicMapCellPosition%jm_getColumn_0(), (j_oldGeographicMapCellPosition%jm_getRow_0() + 1))
                    return
                else
                    jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
                    return
                end if
        case default
                jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
                return
        end select
  end function

  recursive function BasicGeographicMap_jm_isOfFourDirections_2(this, j_oldGeographicMapCellPosition, j_newGeographicMapCellPosition) result(jresult)
    class(BasicGeographicMap), target :: this
    class(GeographicMapCellPosition), target, optional :: j_oldGeographicMapCellPosition
    class(GeographicMapCellPosition), target, optional :: j_newGeographicMapCellPosition
    logical :: jresult
    integer(4) :: j_index
        j_index = 0
        do while ((j_index < 4))
            if (JR_same(j_newGeographicMapCellPosition, this%jm_getCellPositionNoThrow_2(j_index, j_oldGeographicMapCellPosition))) then
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function

  recursive function BasicGeographicMap_jm_getCellPositionAtXY_2(this, j_x, j_y) result(jresult)
    class(BasicGeographicMap), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
    class(AllBinaryTiledLayer), pointer :: j_allBinaryTiledLayer
    integer(4) :: j_i_column
    integer(4) :: j_i_row
        j_allBinaryTiledLayer => this%jm_getAllBinaryTiledLayer_0()
        j_i_column = this%f_mathUtil%jm_abs_1((j_x / j_allBinaryTiledLayer%jm_getCellHeight_0()))
        j_i_row = this%f_mathUtil%jm_abs_1((j_y / j_allBinaryTiledLayer%jm_getCellWidth_0()))
        jresult => this%f_geographicMapCellPositionFactory%jm_getAt_2(j_i_column, j_i_row)
        return
  end function

  recursive function BasicGeographicMap_jm_getCellPositionAtXYNoThrow_2(this, j_x, j_y) result(jresult)
    class(BasicGeographicMap), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
    class(AllBinaryTiledLayer), pointer :: j_allBinaryTiledLayer
    integer(4) :: j_i_column
    integer(4) :: j_i_row
    logical :: jsc_N71818
        j_allBinaryTiledLayer => this%jm_getAllBinaryTiledLayer_0()
        j_i_column = this%f_mathUtil%jm_abs_1((j_x / j_allBinaryTiledLayer%jm_getCellHeight_0()))
        j_i_row = this%f_mathUtil%jm_abs_1((j_y / j_allBinaryTiledLayer%jm_getCellWidth_0()))
        jsc_N71818 = (j_allBinaryTiledLayer%jm_getColumns_0() > j_i_column)
        if (jsc_N71818) then
            jsc_N71818 = (j_allBinaryTiledLayer%jm_getRows_0() > j_i_row)
        end if
        if (jsc_N71818) then
            continue ! try
                jresult => this%f_geographicMapCellPositionFactory%jm_getAt_2(j_i_column, j_i_row)
                return
        else
            jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
            return
        end if
  end function

  recursive function BasicGeographicMap_jm_isOnMap_1(this, j_geographicMapCellPosition) result(jresult)
    class(BasicGeographicMap), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    logical :: jresult
    class(AllBinaryTiledLayer), pointer :: j_allBinaryTiledLayer
    integer(4) :: j_i_column
    integer(4) :: j_i_row
    logical :: jsc_N72244
        j_allBinaryTiledLayer => this%jm_getAllBinaryTiledLayer_0()
        j_i_column = j_geographicMapCellPosition%jm_getColumn_0()
        j_i_row = j_geographicMapCellPosition%jm_getRow_0()
        jsc_N72244 = (j_allBinaryTiledLayer%jm_getColumns_0() > j_i_column)
        if (jsc_N72244) then
            jsc_N72244 = (j_allBinaryTiledLayer%jm_getRows_0() > j_i_row)
        end if
        if (jsc_N72244) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function BasicGeographicMap_jm_getCellPositionAtNoThrow_5(this, j_x, j_y, j_x2, j_y2, j_geographicMapCellPositionList) result(jresult)
    class(BasicGeographicMap), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_x2
    integer(4), value :: j_y2
    class(BasicArrayList), target, optional :: j_geographicMapCellPositionList
    class(BasicArrayList), pointer :: jresult
    class(AllBinaryTiledLayer), pointer :: j_allBinaryTiledLayer
    integer(4) :: j_i_columnMin
    integer(4) :: j_i_rowMin
    integer(4) :: j_i_columnMax
    integer(4) :: j_i_rowMax
    integer(4) :: j_rowIndex
    integer(4) :: j_columnIndex
    logical :: jsc_N72828
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_geographicMapCellPositionList%jm_clear_0()
        j_allBinaryTiledLayer => this%jm_getAllBinaryTiledLayer_0()
        j_i_columnMin = this%f_mathUtil%jm_abs_1((j_x / j_allBinaryTiledLayer%jm_getCellHeight_0()))
        j_i_rowMin = this%f_mathUtil%jm_abs_1((j_y / j_allBinaryTiledLayer%jm_getCellWidth_0()))
        j_i_columnMax = (this%f_mathUtil%jm_abs_1((j_x2 / j_allBinaryTiledLayer%jm_getCellHeight_0())) + 1)
        j_i_rowMax = (this%f_mathUtil%jm_abs_1((j_y2 / j_allBinaryTiledLayer%jm_getCellWidth_0())) + 1)
        j_columnIndex = j_i_columnMin
        do while ((j_columnIndex < j_i_columnMax))
            j_rowIndex = j_i_rowMin
            do while ((j_rowIndex < j_i_rowMax))
                jsc_N72828 = (j_allBinaryTiledLayer%jm_getColumns_0() > j_columnIndex)
                if (jsc_N72828) then
                    jsc_N72828 = (j_allBinaryTiledLayer%jm_getRows_0() > j_rowIndex)
                end if
                if (jsc_N72828) then
                    jdiscardBoolean = j_geographicMapCellPositionList%jm_add_1(this%f_geographicMapCellPositionFactory%jm_getAt_2(j_columnIndex, j_rowIndex))
                end if
                j_rowIndex = j_rowIndex + 1
            end do
            j_columnIndex = j_columnIndex + 1
        end do
        jresult => j_geographicMapCellPositionList
        return
  end function

  recursive function BasicGeographicMap_jm_getCellPositionsAt_3(this, j_layer, j_currentCellPositionArray, j_cellPositionArray) result(jresult)
    class(BasicGeographicMap), target :: this
    class(ABLayer), target, optional :: j_layer
    type(JRef) :: j_currentCellPositionArray(:,:)
    type(JRef) :: j_cellPositionArray(:,:)
    logical :: jresult
    logical :: j_hasChanged
    integer(4) :: j_size
    integer(4) :: j_size2
    integer(4) :: j_xPortion
    integer(4) :: j_yPortion
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_index2
    integer(4) :: j_index
        j_hasChanged = .false.
        j_size = size(j_cellPositionArray, 1)
        j_size2 = size(j_cellPositionArray((0) + 1, :), 1)
        j_xPortion = (j_layer%jm_getXP_0() / ((j_size - 1)))
        j_yPortion = (j_layer%jm_getYP_0() / ((j_size - 1)))
        j_index = 0
        do while ((j_index < j_size))
            j_index2 = 0
            do while ((j_index2 < j_size2))
                j_x = (j_xPortion * j_index)
                j_y = (j_yPortion * j_index)
                j_cellPositionArray((j_index) + 1, (j_index2) + 1)%v => this%jm_getCellPositionAtXY_2(j_x, j_y)
                if ((GeographicMapCellPosition_jcast(j_currentCellPositionArray((j_index) + 1, (j_index2) + 1)%v) /= GeographicMapCellPosition_jcast(j_cellPositionArray((j_index) + 1, (j_index2) + 1)%v))) then
                    j_hasChanged = .true.
                end if
                j_index2 = j_index2 + 1
            end do
            j_index = j_index + 1
        end do
        jresult = j_hasChanged
        return
  end function

  recursive function BasicGeographicMap_jm_getCellTypeAtXY_2(this, j_x, j_y) result(jresult)
    class(BasicGeographicMap), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellType), pointer :: jresult
    class(GeographicMapCellPosition), pointer :: j_cellPosition
        j_cellPosition => this%jm_getCellPositionAtXY_2(j_x, j_y)
        jresult => this%jm_getCellTypeAt_1(j_cellPosition)
        return
  end function

  recursive function BasicGeographicMap_jm_getGeographicMapCellPositionFactory_0(this) result(jresult)
    class(BasicGeographicMap), target :: this
    class(BasicGeographicMapCellPositionFactory), pointer :: jresult
        jresult => this%f_geographicMapCellPositionFactory
        return
  end function

  recursive function BasicGeographicMap_jm_getGeographicMapCellPositionFact_fd44410e(this) result(jresult)
    class(BasicGeographicMap), target :: this
    class(GeographicMapCellPositionFactoryInterface), pointer :: jresult
        jresult => this%f_geographicMapCellPositionFactoryInterface
        return
  end function

  recursive function BasicGeographicMap_jm_getGeographicMapCellTypeFactory_0(this) result(jresult)
    class(BasicGeographicMap), target :: this
    class(GeographicMapCellTypeFactory), pointer :: jresult
        jresult => this%f_geographicMapCellTypeFactory
        return
  end function

  recursive function BasicGeographicMap_jm_getId_0(this) result(jresult)
    class(BasicGeographicMap), target :: this
    integer(4) :: jresult
        jresult = this%SimpleGeographicMap%jm_getId_0()
        return
  end function

  recursive function BasicGeographicMap_jm_getName_0(this) result(jresult)
    class(BasicGeographicMap), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%SimpleGeographicMap%jm_getName_0()
        return
  end function

  recursive subroutine BasicGeographicMap_jm_reset_0(this)
    class(BasicGeographicMap), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%SimpleGeographicMap%jm_reset_0()
  end subroutine

  recursive function BasicGeographicMap_jm_getAllBinaryTiledLayer_0(this) result(jresult)
    class(BasicGeographicMap), target :: this
    class(AllBinaryTiledLayer), pointer :: jresult
        jresult => this%SimpleGeographicMap%jm_getAllBinaryTiledLayer_0()
        return
  end function

  recursive function BasicGeographicMap_jm_getCellTypeFromMapCellTypeInt_1(this, j_cellTypeId) result(jresult)
    class(BasicGeographicMap), target :: this
    integer(4), value :: j_cellTypeId
    integer(4) :: jresult
        jresult = this%SimpleGeographicMap%jm_getCellTypeFromMapCellTypeInt_1(j_cellTypeId)
        return
  end function

  recursive function BasicGeographicMap_jm_getCellTypeAt_1(this, j_cellPosition) result(jresult)
    class(BasicGeographicMap), target :: this
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    class(GeographicMapCellType), pointer :: jresult
        jresult => this%SimpleGeographicMap%jm_getCellTypeAt_1(j_cellPosition)
        return
  end function

  recursive function BasicGeographicMap_jm_getForegroundBasicColor_0(this) result(jresult)
    class(BasicGeographicMap), target :: this
    class(BasicColor), pointer :: jresult
        jresult => this%SimpleGeographicMap%jm_getForegroundBasicColor_0()
        return
  end function

  recursive function BasicGeographicMap_jm_getBackgroundBasicColor_0(this) result(jresult)
    class(BasicGeographicMap), target :: this
    class(BasicColor), pointer :: jresult
        jresult => this%SimpleGeographicMap%jm_getBackgroundBasicColor_0()
        return
  end function
end module BasicGeographicMap_m

