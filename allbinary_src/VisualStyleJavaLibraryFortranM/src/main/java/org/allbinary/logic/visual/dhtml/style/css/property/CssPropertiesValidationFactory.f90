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
! package org.allbinary.logic.visual.dhtml.style.css.property
module CssPropertiesValidationFactory_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use ValidationInterface_m
  use Node_m
  use NodeList_m
  use CssPropertyData_m
  use CssPropertyValidationFactory_m
  implicit none

  type, extends(JObject) :: CssPropertiesValidationFactory
  end type


contains

  function CssPropertiesValidationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssPropertiesValidationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssPropertiesValidationFactory)
      jresult => object
    end select
  end function

  recursive function CssPropertiesValidationFactory_jnew_0() result(this)
    class(CssPropertiesValidationFactory), pointer :: this
    allocate(this)
    this%jclass = 'CssPropertiesValidationFactory'
        continue
  end function

  recursive function CssPropertiesValidationFactory_jm_getInstance_1(j_nodeList) result(jresult)
    class(NodeList), target, optional :: j_nodeList
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_propertiesVector
    class(Node), pointer :: j_node
    class(ValidationInterface), pointer :: j_cssPropertyValidationInterface
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(CssPropertyData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_propertiesVector => BasicArrayListD_jnew_0()
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_node => j_nodeList%jm_item_1(j_index)
            jtemp2 => CssPropertyData_jm_getInstance_0()
            jtemp1 => j_node%jm_getNodeName_0()
            if ((jtemp1%jm_compareTo_1(jtemp2%f_NAME) == 0)) then
                j_cssPropertyValidationInterface => ValidationInterface_jcast(CssPropertyValidationFactory_jm_getInstance_1(j_node))
                jdiscardBoolean = j_propertiesVector%jm_add_1(j_cssPropertyValidationInterface)
            end if
            j_index = j_index + 1
        end do
        jresult => j_propertiesVector
        return
  end function

  recursive function CssPropertiesValidationFactory_jm_getInstance_1b(j_hashMap) result(jresult)
    class(HashMap), target, optional :: j_hashMap
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_styles
        j_styles => BasicArrayListD_jnew_0()
        jresult => j_styles
        return
  end function
end module CssPropertiesValidationFactory_m

