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
! package org.allbinary.game.behavior.topview
module TopViewCharacterInterface_m
  use JR_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  implicit none

  type, extends(JObject) :: TopViewCharacterInterface
  contains
    procedure :: jm_terrainMove_4 => TopViewCharacterInterface_jm_terrainMove_4
    procedure :: jm_terrainEvent_5 => TopViewCharacterInterface_jm_terrainEvent_5
    procedure :: jm_move_0 => TopViewCharacterInterface_jm_move_0
    procedure :: jm_upp_0 => TopViewCharacterInterface_jm_upp_0
    procedure :: jm_leftp_0 => TopViewCharacterInterface_jm_leftp_0
    procedure :: jm_rightp_0 => TopViewCharacterInterface_jm_rightp_0
    procedure :: jm_reset_0 => TopViewCharacterInterface_jm_reset_0
  end type


contains

  function TopViewCharacterInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TopViewCharacterInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TopViewCharacterInterface)
      jresult => object
    end select
  end function

  function TopViewCharacterInterface_jnew_0() result(this)
    class(TopViewCharacterInterface), pointer :: this
    allocate(this)
    this%jclass = 'TopViewCharacterInterface'
  end function

  recursive subroutine TopViewCharacterInterface_jm_terrainMove_4(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_x, j_y)
    class(TopViewCharacterInterface), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    integer(4), value :: j_x
    integer(4), value :: j_y
    error stop 'AbstractMethodError: TopViewCharacterInterface.terrainMove'
  end subroutine

  recursive subroutine TopViewCharacterInterface_jm_terrainEvent_5(this, j_x, j_y, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_geographicMapCellPosition)
    class(TopViewCharacterInterface), target :: this
    integer(4), value :: j_x
    integer(4), value :: j_y
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    error stop 'AbstractMethodError: TopViewCharacterInterface.terrainEvent'
  end subroutine

  recursive subroutine TopViewCharacterInterface_jm_move_0(this)
    class(TopViewCharacterInterface), target :: this
    error stop 'AbstractMethodError: TopViewCharacterInterface.move'
  end subroutine

  recursive subroutine TopViewCharacterInterface_jm_upp_0(this)
    class(TopViewCharacterInterface), target :: this
    error stop 'AbstractMethodError: TopViewCharacterInterface.upp'
  end subroutine

  recursive subroutine TopViewCharacterInterface_jm_leftp_0(this)
    class(TopViewCharacterInterface), target :: this
    error stop 'AbstractMethodError: TopViewCharacterInterface.leftp'
  end subroutine

  recursive subroutine TopViewCharacterInterface_jm_rightp_0(this)
    class(TopViewCharacterInterface), target :: this
    error stop 'AbstractMethodError: TopViewCharacterInterface.rightp'
  end subroutine

  recursive subroutine TopViewCharacterInterface_jm_reset_0(this)
    class(TopViewCharacterInterface), target :: this
    error stop 'AbstractMethodError: TopViewCharacterInterface.reset'
  end subroutine
end module TopViewCharacterInterface_m

