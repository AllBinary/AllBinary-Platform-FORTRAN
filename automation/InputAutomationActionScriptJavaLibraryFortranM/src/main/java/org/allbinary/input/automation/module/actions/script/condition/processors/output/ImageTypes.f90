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
! package org.allbinary.input.automation.module.actions.script.condition.processors.output
module ImageTypes_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use DomNodeHelper_m
  use ModDomHelper_m
  use InputImageType_m
  use StringMaker_m
  use Document_m
  use Node_m
  use NodeList_m
  use ImageActionScriptOutputData_m
  implicit none

  type, extends(JObject) :: ImageTypes
    class(BasicArrayList), pointer :: f_vector => null()
  contains
    procedure :: jm_getVector_0 => ImageTypes_jm_getVector_0
    procedure :: jm_toXmlNode_1 => ImageTypes_jm_toXmlNode_1
    procedure :: jm_toString_0 => ImageTypes_jm_toString_0
  end type


contains

  function ImageTypes_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageTypes), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageTypes)
      jresult => object
    end select
  end function

  recursive function ImageTypes_jnew_0() result(this)
    class(ImageTypes), pointer :: this
    allocate(this)
    this%jclass = 'ImageTypes'
    this%f_vector => BasicArrayListD_jnew_0()
        continue
  end function

  recursive function ImageTypes_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(ImageTypes), pointer :: this
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_childNode
    character(len=:), allocatable :: j_nextImageTypeString
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(BasicArrayList), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageTypes'
    this%f_vector => BasicArrayListD_jnew_0()
        j_nodeList => j_node%jm_getChildNodes_0()
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_childNode => j_nodeList%jm_item_1(j_index)
            jtemp1 => j_childNode%jm_getNodeName_0()
            if ((jtemp1%jm_compareTo_1(ImageActionScriptOutputData_jstatic_TYPE()) == 0)) then
                j_nextImageTypeString = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                jtemp2 => this%jm_getVector_0()
                jdiscardBoolean = jtemp2%jm_add_1(InputImageType_jm_getInstance_1(j_nextImageTypeString))
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_index = j_index + 1
        end do
  end function

  recursive function ImageTypes_jm_valueOf_1(j_anyType) result(jresult)
    type(JRef) :: j_anyType(:)
    class(ImageTypes), pointer :: jresult
    class(ImageTypes), pointer :: j_imageTypes
    class(InputImageType), pointer :: j_imageType
    integer(4) :: j_index
    class(BasicArrayList), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_imageTypes => ImageTypes_jnew_0()
        j_index = 0
        do while ((j_index < size(j_anyType, 1)))
            j_imageType => InputImageType_jm_getInstance_1(JR_toString(j_anyType((j_index) + 1)%v))
            jtemp3 => j_imageTypes%jm_getVector_0()
            jdiscardBoolean = jtemp3%jm_add_1(j_imageType)
            j_index = j_index + 1
        end do
        jresult => j_imageTypes
        return
  end function

  recursive function ImageTypes_jm_getVector_0(this) result(jresult)
    class(ImageTypes), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_vector
        return
  end function

  recursive function ImageTypes_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ImageTypes), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_newNode
    integer(4) :: j_size
    class(InputImageType), pointer :: j_imageType
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_newNode => j_document%jm_createElement_1(ImageActionScriptOutputData_jstatic_TYPES())
        j_size = this%f_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_imageType => InputImageType_jcast(this%f_vector%jm_get_1(j_index))
            call j_newNode%jm_appendChild_1(ModDomHelper_jm_createTextNode_3(j_document, ImageActionScriptOutputData_jstatic_TYPE(), j_imageType%jm_getName_0()))
            j_index = j_index + 1
        end do
        jresult => j_newNode
        return
  end function

  recursive function ImageTypes_jm_toString_0(this) result(jresult)
    class(ImageTypes), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_size
    class(InputImageType), pointer :: j_imageType
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('ImageTypes: ')
        j_size = this%f_vector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_imageType => InputImageType_jcast(this%f_vector%jm_get_1(j_index))
            jdiscardRef => j_stringBuffer%jm_append_1(j_imageType%jm_getName_0())
            if ((j_index < (j_size - 1))) then
                jdiscardRef => j_stringBuffer%jm_append_1(', ')
            end if
            j_index = j_index + 1
        end do
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module ImageTypes_m

