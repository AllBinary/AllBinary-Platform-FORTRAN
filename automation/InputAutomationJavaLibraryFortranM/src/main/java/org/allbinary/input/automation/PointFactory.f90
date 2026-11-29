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
! package org.allbinary.input.automation
module PointFactory_m
  use JR_m
  use Point_m
  implicit none

  type, extends(JObject) :: PointFactory
  end type

  type(JRef), allocatable, save :: PointFactory_jcell_pointArray(:,:)
  logical, save :: PointFactory_jset_pointArray = .false.

contains

  function PointFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PointFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PointFactory)
      jresult => object
    end select
  end function

  function PointFactory_jstatic_pointArray() result(jresult)
    type(JRef), allocatable :: jresult(:,:)
    if (.not. PointFactory_jset_pointArray) then
      PointFactory_jset_pointArray = .true.
      PointFactory_jcell_pointArray = JR_newRefArray2(3000, 3000)
    end if
    jresult = PointFactory_jcell_pointArray
  end function

  subroutine PointFactory_jsetstatic_pointArray(jvalue)
    type(JRef) :: jvalue(:,:)
    PointFactory_jset_pointArray = .true.
    PointFactory_jcell_pointArray = jvalue
  end subroutine

  recursive function PointFactory_jnew_0() result(this)
    class(PointFactory), pointer :: this
    allocate(this)
    this%jclass = 'PointFactory'
        continue
  end function

  recursive function PointFactory_jm_getInstance_2(j_x, j_y) result(jresult)
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(Point), pointer :: jresult
    class(Point), pointer :: j_point
        associate (jstaticref1 => PointFactory_jstatic_pointArray())
        j_point => jstaticref1((j_x) + 1, (j_y) + 1)%v
        end associate
        if ((.not. associated(j_point))) then
            if (.not. PointFactory_jset_pointArray) PointFactory_jcell_pointArray = PointFactory_jstatic_pointArray()
            PointFactory_jcell_pointArray((j_x) + 1, (j_y) + 1)%v => Point_jnew_2(j_x, j_y)
            associate (jstaticref2 => PointFactory_jstatic_pointArray())
            j_point => jstaticref2((j_x) + 1, (j_y) + 1)%v
            end associate
        end if
        jresult => j_point
        return
  end function
end module PointFactory_m

