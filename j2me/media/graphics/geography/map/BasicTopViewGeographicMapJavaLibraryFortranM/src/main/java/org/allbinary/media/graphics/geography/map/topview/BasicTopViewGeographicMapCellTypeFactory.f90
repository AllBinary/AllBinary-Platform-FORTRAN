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
! package org.allbinary.media.graphics.geography.map.topview
module BasicTopViewGeographicMapCellTypeFactory_m
  use JR_m
  use CommonStrings_m
  use StringMaker_m
  use GeographicMapCellType_m
  use GeographicMapCellTypeFactory_m
  use RaceTrackGeographicMapCellType_m
  use ABHashtable_m
  use BasicArrayList_m
  use HashtableUtil_m
  use BasicTopViewGeographicMapCellType_m
  use BasicTopViewGeographicMapStrings_m
  implicit none

  type, extends(GeographicMapCellTypeFactory) :: BasicTopViewGeographicMapCellTypeFactory
    class(BasicTopViewGeographicMapCellType), pointer :: f_BLOCK_CELL_TYPE => null()
    class(BasicTopViewGeographicMapCellType), pointer :: f_OFF_MAP_CELL_TYPE => null()
    class(BasicTopViewGeographicMapCellType), pointer :: f_FLOOR_CELL_TYPE => null()
    class(BasicTopViewGeographicMapCellType), pointer :: f_DOOR_CELL_TYPE => null()
    class(BasicTopViewGeographicMapCellType), pointer :: f_STAIRS_UP_CELL_TYPE => null()
    class(BasicTopViewGeographicMapCellType), pointer :: f_STAIRS_DOWN_CELL_TYPE => null()
    class(BasicTopViewGeographicMapCellType), pointer :: f_OTHER_CELL_TYPE => null()
    integer(4) :: f_maxTileId = 0
  contains
    procedure :: jm_getStartType_0 => BasicTopViewGeographicMapCellTypeFactory_jm_getStartType_0
    procedure :: jm_getEndType_0 => BasicTopViewGeographicMapCellTypeFactory_jm_getEndType_0
    procedure :: jm_getEmptyType_0 => BasicTopViewGeographicMapCellTypeFactory_jm_getEmptyType_0
    procedure :: jm_isPath_1 => BasicTopViewGeographicMapCellTypeFactory_jm_isPath_1
    procedure :: jm_toString_0 => BasicTopViewGeographicMapCellTypeFactory_jm_toString_0
  end type


contains

  function BasicTopViewGeographicMapCellTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicTopViewGeographicMapCellTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicTopViewGeographicMapCellTypeFactory)
      jresult => object
    end select
  end function

  recursive function BasicTopViewGeographicMapCellTypeFactory_jnew_2(j_tileTypeToTileIdsMap, j_maxTileId) result(this)
    class(ABHashtable), target, optional :: j_tileTypeToTileIdsMap
    integer(4), value :: j_maxTileId
    class(BasicTopViewGeographicMapCellTypeFactory), pointer :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(BasicTopViewGeographicMapStrings), pointer :: j_basicTopViewGeographicMapStrings
    class(GeographicMapCellTypeFactory), pointer :: j_geographicMapCellTypeFactory
    type(JRef), allocatable :: j_geographicMapCellTypeArray(:)
    integer(4) :: j_type
    class(BasicTopViewGeographicMapCellType), pointer :: j_BLOCK_CELL_TYPE
    class(BasicTopViewGeographicMapCellType), pointer :: j_OFF_MAP_CELL_TYPE
    class(BasicTopViewGeographicMapCellType), pointer :: j_FLOOR_CELL_TYPE
    class(BasicTopViewGeographicMapCellType), pointer :: j_DOOR_CELL_TYPE
    class(BasicTopViewGeographicMapCellType), pointer :: j_STAIRS_UP_CELL_TYPE
    class(BasicTopViewGeographicMapCellType), pointer :: j_STAIRS_DOWN_CELL_TYPE
    class(BasicTopViewGeographicMapCellType), pointer :: j_OTHER_CELL_TYPE
    type(JRef), allocatable :: j_keyArray(:)
    integer(4) :: j_size
    class(BasicArrayList), pointer :: j_idsWithTypeList
    character(len=:), allocatable :: j_key
    class(BasicTopViewGeographicMapCellType), pointer :: j_basicPlatormGeographicMapCellType
    integer(4) :: j_index
    class(CommonStrings), pointer :: jtemp1
    class(HashtableUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicTopViewGeographicMapCellTypeFactory'
    
    
    
    
    
    
    
    
        j_commonStrings => CommonStrings_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3(j_commonStrings%f_START, this, j_commonStrings%f_CONSTRUCTOR)
        this%f_maxTileId = j_maxTileId
        j_basicTopViewGeographicMapStrings => BasicTopViewGeographicMapStrings_jm_getInstance_0()
        j_geographicMapCellTypeFactory => GeographicMapCellTypeFactory_jm_getInstance_0()
        j_geographicMapCellTypeArray = j_geographicMapCellTypeFactory%jm_getGeographicMapCellTypeArray_0()
        j_type = 0
        if ((.not. associated(GeographicMapCellType_jcast(j_geographicMapCellTypeArray((j_type) + 1)%v)))) then
            jtemp1 => CommonStrings_jm_getInstance_0()
            RaceTrackGeographicMapCellType_jnew_4(jtemp1%f_UNKNOWN, j_type, 999, 0)
        else
            continue
        end if
        j_BLOCK_CELL_TYPE => BasicTopViewGeographicMapCellType_jm_createType_3(j_basicTopViewGeographicMapStrings%f_DEFAULT, 1, 1)
        j_OFF_MAP_CELL_TYPE => j_BLOCK_CELL_TYPE
        j_FLOOR_CELL_TYPE => j_BLOCK_CELL_TYPE
        j_DOOR_CELL_TYPE => j_BLOCK_CELL_TYPE
        j_STAIRS_UP_CELL_TYPE => j_BLOCK_CELL_TYPE
        j_STAIRS_DOWN_CELL_TYPE => j_BLOCK_CELL_TYPE
        j_OTHER_CELL_TYPE => j_BLOCK_CELL_TYPE
        jtemp2 => HashtableUtil_jm_getInstance_0()
        j_keyArray = jtemp2%jm_getKeysAsArray_1(j_tileTypeToTileIdsMap)
        j_size = size(j_keyArray, 1)
        continue
        continue
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_key = JR_toString(j_keyArray((j_index) + 1)%v)
            j_idsWithTypeList => BasicArrayList_jcast(j_tileTypeToTileIdsMap%jm_get_1(JR_boxString(j_key)))
            if (JR_strEquals(j_key, j_basicTopViewGeographicMapStrings%f_WALL)) then
                j_basicPlatormGeographicMapCellType => BasicTopViewGeographicMapCellType_jnew_3(j_basicTopViewGeographicMapStrings%f_WALL, j_idsWithTypeList, 1000)
                j_BLOCK_CELL_TYPE => j_basicPlatormGeographicMapCellType
            else if (JR_strEquals(j_key, j_basicTopViewGeographicMapStrings%f_OFF_MAP)) then
                j_basicPlatormGeographicMapCellType => BasicTopViewGeographicMapCellType_jnew_3(j_basicTopViewGeographicMapStrings%f_OFF_MAP, j_idsWithTypeList, 1001)
                j_OFF_MAP_CELL_TYPE => j_basicPlatormGeographicMapCellType
            else if (JR_strEquals(j_key, j_basicTopViewGeographicMapStrings%f_FLOOR)) then
                j_basicPlatormGeographicMapCellType => BasicTopViewGeographicMapCellType_jnew_3(j_basicTopViewGeographicMapStrings%f_FLOOR, j_idsWithTypeList, 1)
                j_FLOOR_CELL_TYPE => j_basicPlatormGeographicMapCellType
            else if (JR_strEquals(j_key, j_basicTopViewGeographicMapStrings%f_DOOR)) then
                j_basicPlatormGeographicMapCellType => BasicTopViewGeographicMapCellType_jnew_3(j_basicTopViewGeographicMapStrings%f_DOOR, j_idsWithTypeList, 1)
                j_DOOR_CELL_TYPE => j_basicPlatormGeographicMapCellType
            else if (JR_strEquals(j_key, j_basicTopViewGeographicMapStrings%f_STAIRS_UP)) then
                j_basicPlatormGeographicMapCellType => BasicTopViewGeographicMapCellType_jnew_3(j_basicTopViewGeographicMapStrings%f_STAIRS_UP, j_idsWithTypeList, 1)
                j_STAIRS_UP_CELL_TYPE => j_basicPlatormGeographicMapCellType
            else if (JR_strEquals(j_key, j_basicTopViewGeographicMapStrings%f_STAIRS_DOWN)) then
                j_basicPlatormGeographicMapCellType => BasicTopViewGeographicMapCellType_jnew_3(j_basicTopViewGeographicMapStrings%f_STAIRS_DOWN, j_idsWithTypeList, 1)
                j_STAIRS_DOWN_CELL_TYPE => j_basicPlatormGeographicMapCellType
            else if (JR_strEquals(j_key, j_basicTopViewGeographicMapStrings%f_OTHER)) then
                j_basicPlatormGeographicMapCellType => BasicTopViewGeographicMapCellType_jnew_3(j_basicTopViewGeographicMapStrings%f_OTHER, j_idsWithTypeList, 1)
                j_OTHER_CELL_TYPE => j_basicPlatormGeographicMapCellType
            end if
            j_index = j_index + 1
        end do
        this%f_BLOCK_CELL_TYPE => j_BLOCK_CELL_TYPE
        this%f_OFF_MAP_CELL_TYPE => j_OFF_MAP_CELL_TYPE
        this%f_FLOOR_CELL_TYPE => j_FLOOR_CELL_TYPE
        this%f_DOOR_CELL_TYPE => j_DOOR_CELL_TYPE
        this%f_STAIRS_UP_CELL_TYPE => j_STAIRS_UP_CELL_TYPE
        this%f_STAIRS_DOWN_CELL_TYPE => j_STAIRS_DOWN_CELL_TYPE
        this%f_OTHER_CELL_TYPE => j_OTHER_CELL_TYPE
        j_type = (this%f_maxTileId - 1)
        if ((.not. associated(GeographicMapCellType_jcast(j_geographicMapCellTypeArray((j_type) + 1)%v)))) then
            RaceTrackGeographicMapCellType_jnew_4(j_commonStrings%f_START, j_type, 1, 0)
        else
            continue
        end if
        j_type = (this%f_maxTileId - 2)
        if ((.not. associated(GeographicMapCellType_jcast(j_geographicMapCellTypeArray((j_type) + 1)%v)))) then
            RaceTrackGeographicMapCellType_jnew_4(j_commonStrings%f_START, j_type, 1, 0)
        else
            continue
        end if
  end function

  recursive function BasicTopViewGeographicMapCellTypeFactory_jm_getStartType_0(this) result(jresult)
    class(BasicTopViewGeographicMapCellTypeFactory), target :: this
    integer(4) :: jresult
        jresult = (this%f_maxTileId - 1)
        return
  end function

  recursive function BasicTopViewGeographicMapCellTypeFactory_jm_getEndType_0(this) result(jresult)
    class(BasicTopViewGeographicMapCellTypeFactory), target :: this
    integer(4) :: jresult
        jresult = (this%f_maxTileId - 2)
        return
  end function

  recursive function BasicTopViewGeographicMapCellTypeFactory_jm_getEmptyType_0(this) result(jresult)
    class(BasicTopViewGeographicMapCellTypeFactory), target :: this
    integer(4) :: jresult
        associate (jstaticref1 => this%f_FLOOR_CELL_TYPE%jm_getTypes_0())
        jresult = jstaticref1((0) + 1)
        end associate
        return
  end function

  recursive function BasicTopViewGeographicMapCellTypeFactory_jm_isPath_1(this, j_cellType) result(jresult)
    class(BasicTopViewGeographicMapCellTypeFactory), target :: this
    class(GeographicMapCellType), target, optional :: j_cellType
    logical :: jresult
        if (this%f_FLOOR_CELL_TYPE%jm_isType_1(j_cellType)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function BasicTopViewGeographicMapCellTypeFactory_jm_toString_0(this) result(jresult)
    class(BasicTopViewGeographicMapCellTypeFactory), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
        jtemp17 => StringMaker_jnew_0()
        jtemp16 => jtemp17%jm_append_1('key: WALL/BLOCK_CELL_TYPE: ')
        jtemp15 => jtemp16%jm_append_1(this%f_BLOCK_CELL_TYPE%jm_toString_0())
        jtemp14 => jtemp15%jm_append_1('key: FLOOR_CELL_TYPE: ')
        jtemp13 => jtemp14%jm_append_1(this%f_FLOOR_CELL_TYPE%jm_toString_0())
        jtemp12 => jtemp13%jm_append_1('key: OTHER_CELL_TYPE: ')
        jtemp11 => jtemp12%jm_append_1(this%f_OTHER_CELL_TYPE%jm_toString_0())
        jtemp10 => jtemp11%jm_append_1('key: OFF_MAP_CELL_TYPE: ')
        jtemp9 => jtemp10%jm_append_1(this%f_OFF_MAP_CELL_TYPE%jm_toString_0())
        jtemp8 => jtemp9%jm_append_1('key: DOOR_CELL_TYPE: ')
        jtemp7 => jtemp8%jm_append_1(this%f_DOOR_CELL_TYPE%jm_toString_0())
        jtemp6 => jtemp7%jm_append_1('key: STAIRS_DOWN_CELL_TYPE: ')
        jtemp5 => jtemp6%jm_append_1(this%f_STAIRS_DOWN_CELL_TYPE%jm_toString_0())
        jtemp4 => jtemp5%jm_append_1('key: STAIRS_UP_CELL_TYPE: ')
        jtemp3 => jtemp4%jm_append_1(this%f_STAIRS_UP_CELL_TYPE%jm_toString_0())
        jresult = jtemp3%jm_toString_0()
        return
  end function
end module BasicTopViewGeographicMapCellTypeFactory_m

