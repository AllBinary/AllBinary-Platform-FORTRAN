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
! package org.allbinary.business.category
module CategoryUtil_m
  use JR_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use AbPath_m
  use AbPathData_m
  use StringUtil_m
  use StringUtils_m
  use Attr_m
  use NamedNodeMap_m
  use Node_m
  use CategoryData_m
  implicit none

  type, extends(JObject) :: CategoryUtil
  end type


contains

  function CategoryUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryUtil)
      jresult => object
    end select
  end function

  recursive function CategoryUtil_jnew_0() result(this)
    class(CategoryUtil), pointer :: this
    allocate(this)
    this%jclass = 'CategoryUtil'
        continue
  end function

  recursive function CategoryUtil_jm_getPathLevel_1(j_categoryPath) result(jresult)
    class(AbPath), target, optional :: j_categoryPath
    integer(4) :: jresult
    integer(4) :: j_count
    class(AbPathData), pointer :: jtemp1
        jtemp1 => AbPathData_jm_getInstance_0()
        j_count = StringUtils_jm_countMatches_2(j_categoryPath%jm_toString_0(), jtemp1%f_SEPARATOR)
        jresult = j_count
        return
  end function

  recursive function CategoryUtil_jm_getNameFromNode_1(j_node) result(jresult)
    class(Node), target, optional :: j_node
    character(len=:), allocatable :: jresult
    class(NamedNodeMap), pointer :: j_attributes
    class(Attr), pointer :: j_attrNode
    class(Node), pointer :: j_labelNode
    class(CategoryData), pointer :: jtemp2
    class(CategoryData), pointer :: jtemp3
    class(StringUtil), pointer :: jtemp4
        j_attributes => j_node%jm_getAttributes_0()
        jtemp2 => CategoryData_jm_getInstance_0()
        j_attrNode => Attr_jcast(j_attributes%jm_getNamedItem_1(jtemp2%f_LABEL))
        if (associated(j_attrNode)) then
            jresult = j_attrNode%jm_getValue_0()
            return
        else
            jtemp3 => CategoryData_jm_getInstance_0()
            j_labelNode => DomSearchHelper_jm_getNodeNoThrow_2(jtemp3%f_LABEL, j_node%jm_getChildNodes_0())
            if (associated(j_labelNode)) then
                jresult = DomNodeHelper_jm_getTextNodeValue_1(j_labelNode)
                return
            end if
        end if
        jtemp4 => StringUtil_jm_getInstance_0()
        jresult = jtemp4%f_EMPTY_STRING
        return
  end function
end module CategoryUtil_m

