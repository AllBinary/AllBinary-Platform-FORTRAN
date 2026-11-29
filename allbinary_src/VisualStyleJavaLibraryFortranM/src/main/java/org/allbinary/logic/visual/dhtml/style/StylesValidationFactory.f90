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
! package org.allbinary.logic.visual.dhtml.style
module StylesValidationFactory_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DomSearchHelper_m
  use XmlDocumentHelper_m
  use NameSpaceRequestParamData_m
  use LogUtil_m
  use CssElementData_m
  use CssElementsValidationFactory_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use StylesData_m
  use StyleData_m
  implicit none

  type, extends(JObject) :: StylesValidationFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_1 => StylesValidationFactory_jm_getInstance_1
  end type

  class(StylesValidationFactory), pointer, save :: StylesValidationFactory_jcell_instance => null()
  logical, save :: StylesValidationFactory_jset_instance = .false.

contains

  function StylesValidationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StylesValidationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StylesValidationFactory)
      jresult => object
    end select
  end function

  function StylesValidationFactory_jstatic_instance() result(jresult)
    class(StylesValidationFactory), pointer :: jresult
    if (.not. StylesValidationFactory_jset_instance) then
      StylesValidationFactory_jset_instance = .true.
      StylesValidationFactory_jcell_instance => StylesValidationFactory_jnew_0()
    end if
    jresult => StylesValidationFactory_jcell_instance
  end function

  subroutine StylesValidationFactory_jsetstatic_instance(jvalue)
    class(StylesValidationFactory), target, optional :: jvalue
    StylesValidationFactory_jset_instance = .true.
    if (present(jvalue)) then
      StylesValidationFactory_jcell_instance => jvalue
    else
      StylesValidationFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function StylesValidationFactory_jnew_0() result(this)
    class(StylesValidationFactory), pointer :: this
    allocate(this)
    this%jclass = 'StylesValidationFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function StylesValidationFactory_jm_getInstance_0() result(jresult)
    class(StylesValidationFactory), pointer :: jresult
        jresult => StylesValidationFactory_jstatic_instance()
        return
  end function

  recursive function StylesValidationFactory_jm_getInstance_1(this, j_document) result(jresult)
    class(StylesValidationFactory), target :: this
    class(Document), target, optional :: j_document
    class(BasicArrayList), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_stylesNode
    class(BasicArrayList), pointer :: j_styleNodeList
    class(Node), pointer :: j_styleNode
    class(BasicArrayList), pointer :: j_cssElementStyleNodeList
    integer(4) :: j_styleNodesIndex
    integer(4) :: j_index
    class(StylesData), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(StyleData), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(CssElementData), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        jtemp1 => StylesData_jm_getInstance_0()
        j_nodeList => j_document%jm_getElementsByTagName_1(jtemp1%f_NAME)
        associate (jstatic_N69851 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69851%jm_contains_1(jtemp2%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Style Present: ' // XmlDocumentHelper_jm_toString_1(j_document)), this, j_commonStrings%f_GET_INSTANCE)
        end if
        end associate
        associate (jstatic_N69994 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69994%jm_contains_1(jtemp3%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Styles Present: ' // j_nodeList%jm_getLength_0()), this, j_commonStrings%f_GET_INSTANCE)
        end if
        end associate
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_stylesNode => j_nodeList%jm_item_1(j_index)
            jtemp4 => StyleData_jm_getInstance_0()
            j_styleNodeList => DomSearchHelper_jm_getAllNodes_2(jtemp4%f_NAME, j_stylesNode%jm_getChildNodes_0())
            associate (jstatic_N70278 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70278%jm_contains_1(jtemp5%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Number Of Style Nodes Present: ' // JR_intString(j_styleNodeList%jm_size_0())), this, j_commonStrings%f_GET_INSTANCE)
            end if
            end associate
            j_styleNodesIndex = 0
            do while ((j_styleNodesIndex < j_styleNodeList%jm_size_0()))
                j_styleNode => Node_jcast(j_styleNodeList%jm_get_1(j_styleNodesIndex))
                jtemp6 => CssElementData_jm_getInstance_0()
                j_cssElementStyleNodeList => DomSearchHelper_jm_getAllNodes_2(jtemp6%f_NAME, j_styleNode%jm_getChildNodes_0())
                associate (jstatic_N70578 => LogConfigTypes_jstatic_LOGGING())
                jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N70578%jm_contains_1(jtemp7%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3(('Number Of Element Nodes Present: ' // JR_intString(j_cssElementStyleNodeList%jm_size_0())), this, j_commonStrings%f_GET_INSTANCE)
                end if
                end associate
                jresult => CssElementsValidationFactory_jm_getInstance_1(j_cssElementStyleNodeList)
                return
                j_styleNodesIndex = j_styleNodesIndex + 1
            end do
            j_index = j_index + 1
        end do
        associate (jstatic_N70889 => LogConfigTypes_jstatic_LOGGING())
        jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70889%jm_contains_1(jtemp8%f_VIEW)) then
            call this%f_logUtil%jm_putF_3('No Style Present', this, j_commonStrings%f_GET_INSTANCE)
        end if
        end associate
        jresult => BasicArrayListD_jnew_0()
        return
  end function

  recursive function StylesValidationFactory_jm_getInstance_1b(j_hashMap) result(jresult)
    class(HashMap), target, optional :: j_hashMap
    class(BasicArrayList), pointer :: jresult
    class(Document), pointer :: j_stylesDocument
    class(StylesValidationFactory), pointer :: jtemp9
        j_stylesDocument => Document_jcast(j_hashMap%jm_get_1(NameSpaceRequestParamData_jstatic_DOCUMENT()))
        jtemp9 => StylesValidationFactory_jm_getInstance_0()
        jresult => jtemp9%jm_getInstance_1(j_stylesDocument)
        return
  end function
end module StylesValidationFactory_m

