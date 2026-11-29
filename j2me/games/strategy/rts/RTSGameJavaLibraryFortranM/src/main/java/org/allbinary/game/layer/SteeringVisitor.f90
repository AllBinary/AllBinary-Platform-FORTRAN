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
! package org.allbinary.game.layer
module SteeringVisitor_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Visitor_m
  implicit none

  type, extends(Visitor) :: SteeringVisitor
    class(BasicArrayList), pointer :: f_list => null()
  contains
    procedure :: jm_getList_0 => SteeringVisitor_jm_getList_0
  end type


contains

  function SteeringVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SteeringVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SteeringVisitor)
      jresult => object
    end select
  end function

  function SteeringVisitor_jnew_0() result(this)
    class(SteeringVisitor), pointer :: this
    allocate(this)
    this%jclass = 'SteeringVisitor'
    this%f_list => BasicArrayListD_jnew_0()
  end function

  recursive function SteeringVisitor_jm_getList_0(this) result(jresult)
    class(SteeringVisitor), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_list
        return
  end function
end module SteeringVisitor_m

function SteeringVisitor_jnew_0_jext() result(this)
  use SteeringVisitor_m, only: JObject, SteeringVisitor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => SteeringVisitor_jnew_0()
end function

