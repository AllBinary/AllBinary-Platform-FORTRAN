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
! package org.allbinary.data.tree.dom
module DomNodeListHelper_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use NodeList_m
  use DomNodeHelper_m
  implicit none

  type, extends(JObject) :: DomNodeListHelper
  end type


contains

  function DomNodeListHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DomNodeListHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DomNodeListHelper)
      jresult => object
    end select
  end function

  function DomNodeListHelper_jnew_0() result(this)
    class(DomNodeListHelper), pointer :: this
    allocate(this)
    this%jclass = 'DomNodeListHelper'
  end function

  recursive function DomNodeListHelper_jm_getVector_1(j_nodeList) result(jresult)
    class(NodeList), target, optional :: j_nodeList
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        j_size = j_nodeList%jm_getLength_0()
        j_index = 0
        do while ((j_index < j_size))
            jdiscardBoolean = j_vector%jm_add_1(JR_boxString(DomNodeHelper_jm_getTextNodeValue_1(j_nodeList%jm_item_1(j_index))))
            j_index = j_index + 1
        end do
        jresult => j_vector
        return
  end function
end module DomNodeListHelper_m

