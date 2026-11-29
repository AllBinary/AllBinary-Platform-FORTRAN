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
module BasicGeographicMapCellPositionFactory_m
  use JR_m
  use LogUtil_m
  use AllBinaryTiledLayer_m
  use StringMaker_m
  use CommonSeps_m
  use GeographicMapCellPosition_m
  use BasicGeographicMap_m
  use GeographicMapCellPositionFactoryInterface_m
  use GeographicMapCellPositionFactoryInitVisitorInterface_m
  implicit none

  type, extends(JObject) :: BasicGeographicMapCellPositionFactory
    class(LogUtil), pointer :: f_logUtil => null()
    type(JRef), allocatable :: f_geographicMapCellPositionArray(:,:)
    class(BasicGeographicMap), pointer :: f_geographicMapInterface => null()
    class(GeographicMapCellPositionFactoryInterface), pointer :: f_geographicMapCellPositionFactoryInterface => null()
    integer(4) :: f_columns = 0
    integer(4) :: f_rows = 0
    class(AllBinaryTiledLayer), pointer :: f_tiledLayer => null()
  contains
    procedure :: jm_init_0 => BasicGeographicMapCellPositionFactory_jm_init_0
    procedure :: jm_visit_1 => BasicGeographicMapCellPositionFactory_jm_visit_1
    procedure :: jm_getAt_2 => BasicGeographicMapCellPositionFactory_jm_getAt_2
    procedure :: jm_getInstance_1 => BasicGeographicMapCellPositionFactory_jm_getInstance_1
    procedure :: jm_createInstance_4 => BasicGeographicMapCellPositionFactory_jm_createInstance_4
    procedure :: jm_getColumns_0 => BasicGeographicMapCellPositionFactory_jm_getColumns_0
    procedure :: jm_getRows_0 => BasicGeographicMapCellPositionFactory_jm_getRows_0
  end type


contains

  function BasicGeographicMapCellPositionFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGeographicMapCellPositionFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGeographicMapCellPositionFactory)
      jresult => object
    end select
  end function

  recursive function BasicGeographicMapCellPositionFactory_jnew_1(j_geographicMapInterface) result(this)
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(BasicGeographicMapCellPositionFactory), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicGeographicMapCellPositionFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    
        this%f_geographicMapInterface => j_geographicMapInterface
        this%f_geographicMapCellPositionFactoryInterface => this%f_geographicMapInterface%jm_getGeographicMapCellPositionFactoryInterface_0()
        this%f_tiledLayer => this%f_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        this%f_columns = this%f_tiledLayer%jm_getColumns_0()
        this%f_rows = this%f_tiledLayer%jm_getRows_0()
        this%f_geographicMapCellPositionArray = JR_newRefArray2(this%f_rows, this%f_columns)
        call this%jm_init_0()
  end function

  recursive subroutine BasicGeographicMapCellPositionFactory_jm_init_0(this)
    class(BasicGeographicMapCellPositionFactory), target :: this
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    integer(4) :: j_columns
    integer(4) :: j_rows
    integer(4) :: j_width
    integer(4) :: j_height
    integer(4) :: j_row
    integer(4) :: j_column
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_tiledLayer => this%f_tiledLayer
        j_columns = this%jm_getColumns_0()
        j_rows = this%jm_getRows_0()
        j_width = j_tiledLayer%jm_getCellWidth_0()
        j_height = j_tiledLayer%jm_getCellHeight_0()
        j_column = 0
        do while ((j_column < j_columns))
            j_row = 0
            do while ((j_row < j_rows))
                jdiscardRef => this%jm_createInstance_4(j_column, j_row, j_width, j_height)
                j_row = j_row + 1
            end do
            j_column = j_column + 1
        end do
  end subroutine

  recursive subroutine BasicGeographicMapCellPositionFactory_jm_visit_1(this, j_geographicMapCelPositionFactoryInitVisitorInterface)
    class(BasicGeographicMapCellPositionFactory), target :: this
    class(GeographicMapCellPositionFactoryInitVisitorInterface), target, optional :: j_geographicMapCelPositionFactoryInitVisitorInterface
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    integer(4) :: j_columns
    integer(4) :: j_rows
    class(GeographicMapCellPosition), pointer :: j_cellPosition
    integer(4) :: j_row
    integer(4) :: j_column
    class(CommonSeps), pointer :: j_commonSeps
    class(StringMaker), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_tiledLayer => this%f_tiledLayer
        j_columns = this%jm_getColumns_0()
        j_rows = this%jm_getRows_0()
        continue ! try
            continue
            j_column = 0
            do while ((j_column < j_columns))
                j_row = 0
                do while ((j_row < j_rows))
                    j_cellPosition => this%jm_getAt_2(j_column, j_row)
                    call j_geographicMapCelPositionFactoryInitVisitorInterface%jm_visit_2(j_tiledLayer, j_cellPosition)
                    j_row = j_row + 1
                end do
                j_column = j_column + 1
            end do
  end subroutine

  recursive function BasicGeographicMapCellPositionFactory_jm_getAt_2(this, j_i_column, j_i_row) result(jresult)
    class(BasicGeographicMapCellPositionFactory), target :: this
    integer(4), value :: j_i_column
    integer(4), value :: j_i_row
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => GeographicMapCellPosition_jcast(this%f_geographicMapCellPositionArray((j_i_row) + 1, (j_i_column) + 1)%v)
        return
  end function

  recursive function BasicGeographicMapCellPositionFactory_jm_getInstance_1(this, j_anotherMapGeographicMapCellPosition) result(jresult)
    class(BasicGeographicMapCellPositionFactory), target :: this
    class(GeographicMapCellPosition), target, optional :: j_anotherMapGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => this%jm_getAt_2(j_anotherMapGeographicMapCellPosition%jm_getColumn_0(), j_anotherMapGeographicMapCellPosition%jm_getRow_0())
        return
  end function

  recursive function BasicGeographicMapCellPositionFactory_jm_createInstance_4(this, j_i_column, j_i_row, j_width, j_height) result(jresult)
    class(BasicGeographicMapCellPositionFactory), target :: this
    integer(4), value :: j_i_column
    integer(4), value :: j_i_row
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(GeographicMapCellPosition), pointer :: jresult
    class(JObject), pointer :: j_cellPositionCanBeNull
        j_cellPositionCanBeNull => GeographicMapCellPosition_jcast(this%f_geographicMapCellPositionArray((j_i_row) + 1, (j_i_column) + 1)%v)
        if ((.not. associated(j_cellPositionCanBeNull))) then
            j_cellPositionCanBeNull => this%f_geographicMapCellPositionFactoryInterface%jm_getInstance_7(this%f_geographicMapInterface, j_i_column, j_i_row, this%f_columns, this%f_rows, j_width, j_height)
            this%f_geographicMapCellPositionArray((j_i_row) + 1, (j_i_column) + 1)%v => GeographicMapCellPosition_jcast(j_cellPositionCanBeNull)
        end if
        jresult => GeographicMapCellPosition_jcast(j_cellPositionCanBeNull)
        return
  end function

  recursive function BasicGeographicMapCellPositionFactory_jm_getColumns_0(this) result(jresult)
    class(BasicGeographicMapCellPositionFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_columns
        return
  end function

  recursive function BasicGeographicMapCellPositionFactory_jm_getRows_0(this) result(jresult)
    class(BasicGeographicMapCellPositionFactory), target :: this
    integer(4) :: jresult
        jresult = this%f_rows
        return
  end function
end module BasicGeographicMapCellPositionFactory_m

