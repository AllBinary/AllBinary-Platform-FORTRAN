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
! package org.allbinary.media.graphics.geography.map.event
module GeographicMapCellPositionEventHandler_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use MiniMapLayer_m
  use AllBinaryEventObject_m
  use EventListenerInterface_m
  use EventStrings_m
  use BasicEventHandler_m
  use GeographicMapCellPositionEvent_m
  use GeographicMapCellPositionEventListenerInterface_m
  implicit none

  type, extends(BasicEventHandler) :: GeographicMapCellPositionEventHandler
    class(BasicArrayList), pointer :: f_list => null()
  contains
    procedure :: jm_addListener_1 => GeographicMapCellPositionEventHandler_jm_addListener_1
    procedure :: jm_removeAllListeners_0 => GeographicMapCellPositionEventHandler_jm_removeAllListeners_0
    procedure :: jm_removeListener_1 => GeographicMapCellPositionEventHandler_jm_removeListener_1
    procedure :: jm_fireEvent_1 => GeographicMapCellPositionEventHandler_jm_fireEvent_1
    procedure :: jm_fireRemoveEvent_1 => GeographicMapCellPositionEventHandler_jm_fireRemoveEvent_1
    procedure :: jm_process_2 => GeographicMapCellPositionEventHandler_jm_process_2
  end type

  class(GeographicMapCellPositionEventHandler), pointer, save :: GeographicMapCellPositionEventHandler_jcell_instance => null()
  logical, save :: GeographicMapCellPositionEventHandler_jset_instance = .false.

contains

  function GeographicMapCellPositionEventHandler_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapCellPositionEventHandler), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapCellPositionEventHandler)
      jresult => object
    end select
  end function

  function GeographicMapCellPositionEventHandler_jstatic_instance() result(jresult)
    class(GeographicMapCellPositionEventHandler), pointer :: jresult
    if (.not. GeographicMapCellPositionEventHandler_jset_instance) then
      GeographicMapCellPositionEventHandler_jset_instance = .true.
      GeographicMapCellPositionEventHandler_jcell_instance => GeographicMapCellPositionEventHandler_jnew_0()
    end if
    jresult => GeographicMapCellPositionEventHandler_jcell_instance
  end function

  subroutine GeographicMapCellPositionEventHandler_jsetstatic_instance(jvalue)
    class(GeographicMapCellPositionEventHandler), target, optional :: jvalue
    GeographicMapCellPositionEventHandler_jset_instance = .true.
    if (present(jvalue)) then
      GeographicMapCellPositionEventHandler_jcell_instance => jvalue
    else
      GeographicMapCellPositionEventHandler_jcell_instance => null()
    end if
  end subroutine

  recursive function GeographicMapCellPositionEventHandler_jnew_0() result(this)
    class(GeographicMapCellPositionEventHandler), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapCellPositionEventHandler'
    this%f_list => BasicArrayListD_jnew_0()
        continue
  end function

  recursive function GeographicMapCellPositionEventHandler_jm_getInstance_0() result(jresult)
    class(GeographicMapCellPositionEventHandler), pointer :: jresult
        jresult => GeographicMapCellPositionEventHandler_jstatic_instance()
        return
  end function

  recursive subroutine GeographicMapCellPositionEventHandler_jm_addListener_1(this, j_miniMapLayer)
    class(GeographicMapCellPositionEventHandler), target :: this
    class(MiniMapLayer), target, optional :: j_miniMapLayer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. this%f_list%jm_contains_1(j_miniMapLayer))) then
            jdiscardBoolean = this%f_list%jm_add_1(j_miniMapLayer)
        end if
  end subroutine

  recursive subroutine GeographicMapCellPositionEventHandler_jm_removeAllListeners_0(this)
    class(GeographicMapCellPositionEventHandler), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_list%jm_clear_0()
        call this%BasicEventHandler%jm_removeAllListeners_0()
  end subroutine

  recursive subroutine GeographicMapCellPositionEventHandler_jm_removeListener_1(this, j_eventListenerInterface)
    class(GeographicMapCellPositionEventHandler), target :: this
    class(EventListenerInterface), target, optional :: j_eventListenerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_list%jm_remove_1(j_eventListenerInterface)
        call this%BasicEventHandler%jm_removeListener_1(j_eventListenerInterface)
  end subroutine

  recursive subroutine GeographicMapCellPositionEventHandler_jm_fireEvent_1(this, j_eventObject)
    class(GeographicMapCellPositionEventHandler), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(MiniMapLayer), pointer :: j_miniMapLayer
    integer(4) :: j_index
    class(EventStrings), pointer :: jtemp1
    integer(4) :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = this%f_list%jm_size_0()
        do
            j_index = j_index - 1
        jtemp2 = j_index
            if (.not. ((jtemp2 >= 0))) exit
            continue ! try
                j_miniMapLayer => MiniMapLayer_jcast(this%f_list%jm_get_1(j_index))
                call j_miniMapLayer%jm_onGeographicMapCellPositionEvent_1(GeographicMapCellPositionEvent_jcast(j_eventObject))
        end do
        call this%BasicEventHandler%jm_fireEvent_1(j_eventObject)
  end subroutine

  recursive subroutine GeographicMapCellPositionEventHandler_jm_fireRemoveEvent_1(this, j_eventObject)
    class(GeographicMapCellPositionEventHandler), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(BasicArrayList), pointer :: j_list
    class(MiniMapLayer), pointer :: j_miniMapLayer
    integer(4) :: j_index
    class(EventListenerInterface), pointer :: j_eventListenerInterface
    class(GeographicMapCellPositionEventListenerInterface), pointer :: j_geographicMapCellPositionEventListenerInterface
    integer(4) :: j_size
    class(EventStrings), pointer :: jtemp3
    integer(4) :: jtemp4
    class(EventStrings), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_list => this%f_eventListenerInterfaceList
        j_index = this%f_list%jm_size_0()
        do
            j_index = j_index - 1
        jtemp4 = j_index
            if (.not. ((jtemp4 >= 0))) exit
            continue ! try
                j_miniMapLayer => MiniMapLayer_jcast(this%f_list%jm_get_1(j_index))
                call j_miniMapLayer%jm_onRemoveGeographicMapCellPositionEvent_1(GeographicMapCellPositionEvent_jcast(j_eventObject))
        end do
        continue
        continue
        j_size = j_list%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            continue ! try
                j_eventListenerInterface => EventListenerInterface_jcast(j_list%jm_get_1(j_index))
                j_geographicMapCellPositionEventListenerInterface => GeographicMapCellPositionEventListenerInterface_jcast(j_eventListenerInterface)
                call j_geographicMapCellPositionEventListenerInterface%jm_onRemoveGeographicMapCellPositionEvent_1(GeographicMapCellPositionEvent_jcast(j_eventObject))
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine GeographicMapCellPositionEventHandler_jm_process_2(this, j_eventObject, j_eventListenerInterface)
    class(GeographicMapCellPositionEventHandler), target :: this
    class(AllBinaryEventObject), target, optional :: j_eventObject
    class(EventListenerInterface), target, optional :: j_eventListenerInterface
    class(GeographicMapCellPositionEventListenerInterface), pointer :: j_geographicMapCellPositionEventListenerInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_geographicMapCellPositionEventListenerInterface => GeographicMapCellPositionEventListenerInterface_jcast(j_eventListenerInterface)
        call j_geographicMapCellPositionEventListenerInterface%jm_onGeographicMapCellPositionEvent_1(GeographicMapCellPositionEvent_jcast(j_eventObject))
  end subroutine
end module GeographicMapCellPositionEventHandler_m

function GeographicMapCellPositionEventHandler_jnew_0_jext() result(this)
  use GeographicMapCellPositionEventHandler_m, only: JObject, GeographicMapCellPositionEventHandler_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => GeographicMapCellPositionEventHandler_jnew_0()
end function

