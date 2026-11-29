! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.input
module SelectRTSLayerVisitor_m
  use JR_m
  use Visitor_m
  implicit none

  type, extends(Visitor) :: SelectRTSLayerVisitor
  end type


contains

  function SelectRTSLayerVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SelectRTSLayerVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SelectRTSLayerVisitor)
      jresult => object
    end select
  end function

  recursive function SelectRTSLayerVisitor_jnew_0() result(this)
    class(SelectRTSLayerVisitor), pointer :: this
    allocate(this)
    this%jclass = 'SelectRTSLayerVisitor'
        continue
  end function
end module SelectRTSLayerVisitor_m

function SelectRTSLayerVisitor_jnew_0_jext() result(this)
  use SelectRTSLayerVisitor_m, only: JObject, SelectRTSLayerVisitor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => SelectRTSLayerVisitor_jnew_0()
end function

