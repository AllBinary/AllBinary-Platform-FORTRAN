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
! package org.allbinary.game.behavior.topview.placement
module PropsTileMapPlacementVisitor_m
  use JR_m
  use MyRandomFactory_m
  use LogUtil_m
  use CommonStrings_m
  use TileLayer_m
  use TiledMap_m
  use TileMapPlacementVisitor_m
  implicit none

  type, extends(TileMapPlacementVisitor) :: PropsTileMapPlacementVisitor
    class(LogUtil), pointer :: f_logUtil => null()
    class(MyRandomFactory), pointer :: f_randomFactory => null()
  contains
    procedure :: jm_visit_2 => PropsTileMapPlacementVisitor_jm_visit_2
    procedure :: jm_visit2_4 => PropsTileMapPlacementVisitor_jm_visit2_4
  end type


contains

  function PropsTileMapPlacementVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PropsTileMapPlacementVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PropsTileMapPlacementVisitor)
      jresult => object
    end select
  end function

  function PropsTileMapPlacementVisitor_jnew_0() result(this)
    class(PropsTileMapPlacementVisitor), pointer :: this
    allocate(this)
    this%jclass = 'PropsTileMapPlacementVisitor'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_randomFactory => MyRandomFactory_jm_getInstance_0()
  end function

  recursive subroutine PropsTileMapPlacementVisitor_jm_visit_2(this, j_lastMap, j_mapData)
    class(PropsTileMapPlacementVisitor), target :: this
    class(TiledMap), target, optional :: j_lastMap
    integer(4) :: j_mapData(:,:)
    integer(4) :: j_layerIndex
    class(TileLayer), pointer :: j_tileLayer
    integer(4), allocatable :: j_mapArray(:,:)
    integer(4) :: j_size
    integer(4) :: j_size2
    integer(4) :: j_randomInt
    integer(4) :: j_index2
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_layerIndex = 0
        j_tileLayer => TileLayer_jcast(j_lastMap%jm_getLayer_1(j_layerIndex))
        j_mapArray = j_tileLayer%jm_getMapArray_0()
        j_size = size(j_mapData, 1)
        j_size2 = size(j_mapData((0) + 1, :), 1)
        j_index = 0
        do while ((j_index < j_size))
            j_index2 = 0
            do while ((j_index2 < j_size2))
                if ((j_mapArray((j_index) + 1, (j_index2) + 1) == 14)) then
                    continue
                else
                    call this%jm_visit2_4(j_mapArray, j_mapData, j_index, j_index2)
                end if
                if ((mod(j_index, 7) == 0)) then
                    if ((j_mapArray((j_index) + 1, (j_index2) + 1) == 19)) then
                        j_randomInt = this%f_randomFactory%jm_getAbsoluteNextIntAllowZero_1(3)
                        if ((j_randomInt == 0)) then
                            j_mapData((j_index) + 1, (j_index2) + 1) = 1
                        else if ((j_randomInt == 1)) then
                            j_mapData((j_index) + 1, (j_index2) + 1) = 81
                        else if ((j_randomInt == 2)) then
                            j_mapData((j_index) + 1, (j_index2) + 1) = 97
                        end if
                    else if ((j_mapArray((j_index) + 1, (j_index2) + 1) == 17)) then
                        j_randomInt = this%f_randomFactory%jm_getAbsoluteNextIntAllowZero_1(3)
                        if ((j_randomInt == 0)) then
                            j_mapData((j_index) + 1, (j_index2) + 1) = 17
                        else if ((j_randomInt == 1)) then
                            j_mapData((j_index) + 1, (j_index2) + 1) = 81
                        else if ((j_randomInt == 2)) then
                            j_mapData((j_index) + 1, (j_index2) + 1) = 97
                        end if
                    end if
                end if
                if ((mod(j_index2, 7) == 0)) then
                    if ((j_mapArray((j_index) + 1, (j_index2) + 1) == 34)) then
                        j_randomInt = this%f_randomFactory%jm_getAbsoluteNextIntAllowZero_1(4)
                        if ((j_randomInt == 0)) then
                            j_mapData((j_index) + 1, (j_index2) + 1) = 33
                        else if ((j_randomInt == 1)) then
                            j_mapData((j_index) + 1, (j_index2) + 1) = 65
                        else if ((j_randomInt == 2)) then
                            j_mapData((j_index) + 1, (j_index2) + 1) = 81
                        else if ((j_randomInt == 3)) then
                            j_mapData((j_index) + 1, (j_index2) + 1) = 97
                        end if
                    end if
                end if
                j_index2 = j_index2 + 1
            end do
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine PropsTileMapPlacementVisitor_jm_visit2_4(this, j_mapArray, j_mapData, j_index, j_index2)
    class(PropsTileMapPlacementVisitor), target :: this
    integer(4) :: j_mapArray(:,:)
    integer(4) :: j_mapData(:,:)
    integer(4), value :: j_index
    integer(4), value :: j_index2
    class(CommonStrings), pointer :: j_commonStrings
    integer(4) :: j_countX
    integer(4) :: j_countY
    integer(4) :: j_index3
    integer(4) :: j_index6
    integer(4) :: j_index5
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_index4
    logical :: jsc_N72064
    logical :: jsc_N72222
    logical :: jsc_N72636
    logical :: jsc_N72640
        j_commonStrings => CommonStrings_jm_getInstance_0()
        j_countX = 0
        j_countY = 0
        j_index3 = (j_index - 1)
        j_index4 = (j_index2 - 1)
        do while ((j_index4 > 0))
            j_index3 = j_index3 - 1
            if (((j_index3 < 0) .or. (j_index4 < 0))) then
                return
            end if
            jsc_N72064 = (j_mapArray((j_index3) + 1, (j_index4) + 1) /= 14)
            if (.not. jsc_N72064) then
                jsc_N72064 = (j_mapData((j_index3) + 1, (j_index4) + 1) /= 0)
            end if
            if (jsc_N72064) then
                if (((j_countX > 10) .and. (j_countY > 10))) then
                    j_index5 = (j_index3 + 1)
                    do while ((j_index5 < (j_index - 1)))
                        j_index6 = (j_index4 + 1)
                        do while ((j_index6 < (j_index2 - 1)))
                            jsc_N72222 = (j_mapArray((j_index5) + 1, (j_index6) + 1) /= 14)
                            if (.not. jsc_N72222) then
                                jsc_N72222 = (j_mapData((j_index5) + 1, (j_index6) + 1) /= 0)
                            end if
                            if (jsc_N72222) then
                                return
                            end if
                            j_index6 = j_index6 + 1
                        end do
                        j_index5 = j_index5 + 1
                    end do
                    j_x = (j_index - ((j_countX / 2)))
                    j_y = (j_index2 - ((j_countY / 2)))
                    jsc_N72640 = ((j_x >= 0) .and. (j_y >= 0))
                    if (jsc_N72640) then
                        jsc_N72640 = (j_x < size(j_mapData, 1))
                    end if
                    jsc_N72636 = jsc_N72640
                    if (jsc_N72636) then
                        jsc_N72636 = (j_y < size(j_mapData((0) + 1, :), 1))
                    end if
                    if (jsc_N72636) then
                        continue
                    end if
                end if
                return
            end if
            j_countY = j_countY + 1
            j_countX = j_countX + 1
            j_index4 = j_index4 - 1
        end do
  end subroutine
end module PropsTileMapPlacementVisitor_m

function PropsTileMapPlacementVisitor_jnew_0_jext() result(this)
  use PropsTileMapPlacementVisitor_m, only: JObject, PropsTileMapPlacementVisitor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => PropsTileMapPlacementVisitor_jnew_0()
end function

