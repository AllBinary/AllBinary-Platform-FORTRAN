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
! package org.allbinary.logic.visual.transform.info.dom
module TransformInfoPropertiesDocument_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use DomSearchHelper_m
  use DomDocumentFileHelper_m
  use StdUtil_m
  use LogUtil_m
  use AbFile_m
  use TransformInfoData_m
  use TransformInfoProperties_m
  use TransformInfoPropertiesFactory_m
  use TransformInfosData_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: TransformInfoPropertiesDocument
    class(LogUtil), pointer :: f_logUtil => null()
    class(Document), pointer :: f_document => null()
  contains
    procedure :: jm_toTransformInfoPropertiesHashMap_0 => TransformInfoPropertiesDocument_jm_toTransformInfoProp_3f7ec452
  end type


contains

  function TransformInfoPropertiesDocument_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoPropertiesDocument), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoPropertiesDocument)
      jresult => object
    end select
  end function

  recursive function TransformInfoPropertiesDocument_jnew_1(j_filePath) result(this)
    character(len=*), intent(in) :: j_filePath
    class(TransformInfoPropertiesDocument), pointer :: this
    class(AbFile), pointer :: j_xmlFile
    allocate(this)
    this%jclass = 'TransformInfoPropertiesDocument'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        j_xmlFile => AbFile_jm_createAbFile_1(j_filePath)
        this%f_document => DomDocumentFileHelper_jm_createDocument_1(j_xmlFile)
  end function

  recursive function TransformInfoPropertiesDocument_jm_toTransformInfoProp_3f7ec452(this) result(jresult)
    class(TransformInfoPropertiesDocument), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_transformInfoPropertiesHashMap
    class(Node), pointer :: j_transformInfosNode
    class(NodeList), pointer :: j_transformInfosChildNodeList
    class(BasicArrayList), pointer :: j_transformInfoNodeVector
    integer(4) :: j_size
    class(Node), pointer :: j_node
    class(TransformInfoProperties), pointer :: j_transformInfoProperties
    integer(4) :: j_index
    class(CommonStrings), pointer :: j_commonStrings
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(TransformInfosData), pointer :: jtemp3
    class(TransformInfoData), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(TransformInfoPropertiesFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => StdUtil_jm_getInstance_0()
            j_transformInfoPropertiesHashMap => jtemp1%jm_createHashMap_0()
            jtemp3 => TransformInfosData_jm_getInstance_0()
            jtemp2 => this%f_document%jm_getElementsByTagName_1(jtemp3%f_NAME)
            j_transformInfosNode => jtemp2%jm_item_1(0)
            j_transformInfosChildNodeList => j_transformInfosNode%jm_getChildNodes_0()
            jtemp4 => TransformInfoData_jm_getInstance_0()
            j_transformInfoNodeVector => DomSearchHelper_jm_getAllNodes_2(jtemp4%f_NAME, j_transformInfosChildNodeList)
            associate (jstatic_N71656 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71656%jm_contains_1(jtemp5%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Size: ' // JR_intString(j_transformInfoNodeVector%jm_size_0())), this, 'toTransformInfoPropertiesHashMap()')
            end if
            end associate
            j_size = j_transformInfoNodeVector%jm_size_0()
            continue
            continue
            j_index = 0
            do while ((j_index < j_size))
                j_node => Node_jcast(j_transformInfoNodeVector%jm_get_1(j_index))
                jtemp6 => TransformInfoPropertiesFactory_jm_getInstance_0()
                j_transformInfoProperties => jtemp6%jm_getInstance_1(j_node)
                jdiscardRef => j_transformInfoPropertiesHashMap%jm_put_2(j_transformInfoProperties%jm_getName_0(), j_transformInfoProperties)
                j_index = j_index + 1
            end do
            jresult => j_transformInfoPropertiesHashMap
            return
  end function
end module TransformInfoPropertiesDocument_m

