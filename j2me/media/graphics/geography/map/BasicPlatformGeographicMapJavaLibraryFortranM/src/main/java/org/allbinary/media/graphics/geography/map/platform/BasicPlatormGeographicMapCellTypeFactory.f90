! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.media.graphics.geography.map.platform
module BasicPlatormGeographicMapCellTypeFactory_m
  use JR_m
  use Enumeration_m
  use CommonStrings_m
  use GeographicMapCellType_m
  use GeographicMapCellTypeFactory_m
  use ABHashtable_m
  use BasicArrayList_m
  use EnumerationUtil_m
  use BasicPlatormGeographicMapCellType_m
  implicit none

  type, extends(GeographicMapCellTypeFactory) :: BasicPlatormGeographicMapCellTypeFactory
    class(EnumerationUtil), pointer :: f_enumerationUtil => null()
    class(BasicPlatormGeographicMapCellType), pointer :: f_BLOCK_CELL_TYPE => null()
    class(BasicPlatormGeographicMapCellType), pointer :: f_JUMP_THRU_CELL_TYPE => null()
    class(BasicPlatormGeographicMapCellType), pointer :: f_LADDER_CELL_TYPE => null()
    integer(4) :: f_maxTileId = 0
  contains
    procedure :: jm_getStartType_0 => BasicPlatormGeographicMapCellTypeFactory_jm_getStartType_0
    procedure :: jm_getEndType_0 => BasicPlatormGeographicMapCellTypeFactory_jm_getEndType_0
    procedure :: jm_getEmptyType_0 => BasicPlatormGeographicMapCellTypeFactory_jm_getEmptyType_0
    procedure :: jm_isPath_1 => BasicPlatormGeographicMapCellTypeFactory_jm_isPath_1
  end type


contains

  function BasicPlatormGeographicMapCellTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicPlatormGeographicMapCellTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicPlatormGeographicMapCellTypeFactory)
      jresult => object
    end select
  end function

  recursive function BasicPlatormGeographicMapCellTypeFactory_jnew_2(j_tileTypeToTileIdsMap, j_maxTileId) result(this)
    class(ABHashtable), target, optional :: j_tileTypeToTileIdsMap
    integer(4), value :: j_maxTileId
    class(BasicPlatormGeographicMapCellTypeFactory), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(BasicPlatormGeographicMapCellType), pointer :: j_BLOCK_CELL_TYPE
    class(BasicPlatormGeographicMapCellType), pointer :: j_JUMP_THRU_CELL_TYPE
    class(BasicPlatormGeographicMapCellType), pointer :: j_LADDER_CELL_TYPE
    character(len=:), allocatable :: j_PLATFORM
    character(len=:), allocatable :: j_JUMP_TRHU
    character(len=:), allocatable :: j_LADDER
    class(Enumeration), pointer :: j_enumeration
    class(BasicArrayList), pointer :: j_idsWithTypeList
    character(len=:), allocatable :: j_key
    class(BasicPlatormGeographicMapCellType), pointer :: j_basicPlatormGeographicMapCellType
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicPlatormGeographicMapCellTypeFactory'
    this%f_enumerationUtil => EnumerationUtil_jm_getInstance_0()
    
    
    
    
        j_commonStrings => CommonStrings_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3(j_commonStrings%f_START, this, j_commonStrings%f_INIT)
        this%f_maxTileId = j_maxTileId
        GeographicMapCellType_jnew_2(0, 0)
        j_BLOCK_CELL_TYPE => BasicPlatormGeographicMapCellType_jm_createType_1(1)
        j_JUMP_THRU_CELL_TYPE => j_BLOCK_CELL_TYPE
        j_LADDER_CELL_TYPE => j_BLOCK_CELL_TYPE
        j_PLATFORM = 'Platform'
        j_JUMP_TRHU = 'JumpThru'
        j_LADDER = 'Ladder'
        j_enumeration => j_tileTypeToTileIdsMap%jm_keys_0()
        continue
        continue
        continue
        do while (this%f_enumerationUtil%jm_hasMoreElements_1(j_enumeration))
            j_key = JR_toString(this%f_enumerationUtil%jm_nextElement_1(j_enumeration))
            call this%f_logUtil%jm_putF_3(j_key, this, j_commonStrings%f_INIT)
            j_idsWithTypeList => BasicArrayList_jcast(j_tileTypeToTileIdsMap%jm_get_1(JR_boxString(j_key)))
            j_basicPlatormGeographicMapCellType => BasicPlatormGeographicMapCellType_jnew_1(j_idsWithTypeList)
            if (JR_strEquals(j_key, j_PLATFORM)) then
                j_BLOCK_CELL_TYPE => j_basicPlatormGeographicMapCellType
            end if
            if (JR_strEquals(j_key, j_JUMP_TRHU)) then
                j_JUMP_THRU_CELL_TYPE => j_basicPlatormGeographicMapCellType
            end if
            if (JR_strEquals(j_key, j_LADDER)) then
                j_LADDER_CELL_TYPE => j_basicPlatormGeographicMapCellType
            end if
        end do
        this%f_BLOCK_CELL_TYPE => j_BLOCK_CELL_TYPE
        this%f_JUMP_THRU_CELL_TYPE => j_JUMP_THRU_CELL_TYPE
        this%f_LADDER_CELL_TYPE => j_LADDER_CELL_TYPE
        GeographicMapCellType_jnew_2((this%f_maxTileId - 1), 0)
        GeographicMapCellType_jnew_2((this%f_maxTileId - 2), 0)
  end function

  recursive function BasicPlatormGeographicMapCellTypeFactory_jm_getStartType_0(this) result(jresult)
    class(BasicPlatormGeographicMapCellTypeFactory), target :: this
    integer(4) :: jresult
        jresult = (this%f_maxTileId - 1)
        return
  end function

  recursive function BasicPlatormGeographicMapCellTypeFactory_jm_getEndType_0(this) result(jresult)
    class(BasicPlatormGeographicMapCellTypeFactory), target :: this
    integer(4) :: jresult
        jresult = (this%f_maxTileId - 2)
        return
  end function

  recursive function BasicPlatormGeographicMapCellTypeFactory_jm_getEmptyType_0(this) result(jresult)
    class(BasicPlatormGeographicMapCellTypeFactory), target :: this
    integer(4) :: jresult
        jresult = 0
        return
  end function

  recursive function BasicPlatormGeographicMapCellTypeFactory_jm_isPath_1(this, j_cellType) result(jresult)
    class(BasicPlatormGeographicMapCellTypeFactory), target :: this
    class(GeographicMapCellType), target, optional :: j_cellType
    logical :: jresult
        if ((j_cellType%jm_getType_0() == 0)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function
end module BasicPlatormGeographicMapCellTypeFactory_m

