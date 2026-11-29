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
! package org.allbinary.logic.visual.dhtml.style.css
module CssElementsValidationFactory_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use ValidationInterface_m
  use Node_m
  use CssElementValidationFactory_m
  implicit none

  type, extends(JObject) :: CssElementsValidationFactory
  end type


contains

  function CssElementsValidationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssElementsValidationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssElementsValidationFactory)
      jresult => object
    end select
  end function

  recursive function CssElementsValidationFactory_jnew_0() result(this)
    class(CssElementsValidationFactory), pointer :: this
    allocate(this)
    this%jclass = 'CssElementsValidationFactory'
        continue
  end function

  recursive function CssElementsValidationFactory_jm_getInstance_1(j_cssElementStyleNodeList) result(jresult)
    class(BasicArrayList), target, optional :: j_cssElementStyleNodeList
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_styles
    integer(4) :: j_size
    class(Node), pointer :: j_cssElementStyleNode
    class(ValidationInterface), pointer :: j_cssValidationInterface
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_styles => BasicArrayListD_jnew_0()
        j_size = j_cssElementStyleNodeList%jm_size_0()
        continue
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_cssElementStyleNode => Node_jcast(j_cssElementStyleNodeList%jm_get_1(j_index))
            j_cssValidationInterface => ValidationInterface_jcast(CssElementValidationFactory_jm_getInstance_1(j_cssElementStyleNode))
            jdiscardBoolean = j_styles%jm_add_1(j_cssValidationInterface)
            j_index = j_index + 1
        end do
        jresult => j_styles
        return
  end function

  recursive function CssElementsValidationFactory_jm_getInstance_1b(j_hashMap) result(jresult)
    class(HashMap), target, optional :: j_hashMap
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_styles
        j_styles => BasicArrayListD_jnew_0()
        jresult => j_styles
        return
  end function
end module CssElementsValidationFactory_m

