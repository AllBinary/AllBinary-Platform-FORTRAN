! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
!  
! By agreeing to this license you and any business entity you represent are 
! legally bound to the AllBinary Open License Version 1 legal agreement. 
!  
! You may obtain the AllBinary Open License Version 1 legal agreement from 
! AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
!  
! Created By: Travis Berthelot  
! Generated Code Do Not Modify
! package org.allbinary.game.layer
module RTSLayerEvent_m
  use JR_m
  use StringMaker_m
  use AllBinaryEventObject_m
  use NullPathFindingLayer_m
  use PathFindingLayerInterface_m
  implicit none

  type, extends(AllBinaryEventObject) :: RTSLayerEvent
    class(PathFindingLayerInterface), pointer :: f_rtsLayer => null()
  contains
    procedure :: jm_toString_0 => RTSLayerEvent_jm_toString_0
    procedure :: jm_getRtsLayer_0 => RTSLayerEvent_jm_getRtsLayer_0
    procedure :: jm_setRtsLayer_1 => RTSLayerEvent_jm_setRtsLayer_1
  end type


contains

  function RTSLayerEvent_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayerEvent), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayerEvent)
      jresult => object
    end select
  end function

  recursive function RTSLayerEvent_jnew_1(j_rtsLayer) result(this)
    class(PathFindingLayerInterface), target, optional :: j_rtsLayer
    class(RTSLayerEvent), pointer :: this
    allocate(this)
    this%jclass = 'RTSLayerEvent'
    this%f_rtsLayer => NullPathFindingLayer_jstatic_NULL_PATH_FINDING_LAYER()
        continue ! super()
  end function

  recursive function RTSLayerEvent_jm_toString_0(this) result(jresult)
    class(RTSLayerEvent), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(PathFindingLayerInterface), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('RTSLayerEvent: \n'))
        jdiscardRef => j_stringBuffer%jm_append_1('RTSLayer: ')
        jtemp1 => this%jm_getRtsLayer_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp1%jm_toString_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function RTSLayerEvent_jm_getRtsLayer_0(this) result(jresult)
    class(RTSLayerEvent), target :: this
    class(PathFindingLayerInterface), pointer :: jresult
        jresult => this%f_rtsLayer
        return
  end function

  recursive subroutine RTSLayerEvent_jm_setRtsLayer_1(this, j_rtsLayer)
    class(RTSLayerEvent), target :: this
    class(PathFindingLayerInterface), target, optional :: j_rtsLayer
        this%f_rtsLayer => j_rtsLayer
  end subroutine
end module RTSLayerEvent_m

