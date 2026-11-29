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
! package views.business.context.modules.storefront.customizer
module CustomizerUtil_m
  use JR_m
  use BasicArrayList_m
  use TransformInfoEntity_m
  use TransformInfoEntityBuilder_m
  use DomNodeInterface_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use LogUtil_m
  use StringMaker_m
  use TransformInfo_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use TransformInfoObjectConfigInterface_m
  use Document_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbPath_m
  implicit none

  type, extends(JObject) :: CustomizerUtil
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getTransformInfoInterfaceToCustomize_2 => CustomizerUtil_jm_getTransformInfoInterfaceToCustomize_2
    procedure :: jm_getTransformInfoObjectConfigComponentNodesToCustomize_2 => CustomizerUtil_jm_getTransformInfoObjectConfigComponen_905eb7d4
    procedure :: jm_getTransformInfoObjectConfigComponentNodes_1 => CustomizerUtil_jm_getTransformInfoObjectConfigComponentNodes_1
    procedure :: jm_getTransformInfoObjectConfigGroupComponentNodes_1 => CustomizerUtil_jm_getTransformInfoObjectConfigGroupCom_e1d55a32
    procedure :: jm_insert_2 => CustomizerUtil_jm_insert_2
    procedure :: jm_write_2 => CustomizerUtil_jm_write_2
    procedure :: jm_getViewDataForComponentsInObjectConfig_1 => CustomizerUtil_jm_getViewDataForComponentsInObjectConfig_1
  end type

  class(CustomizerUtil), pointer, save :: CustomizerUtil_jcell_instance => null()
  logical, save :: CustomizerUtil_jset_instance = .false.

contains

  function CustomizerUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomizerUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomizerUtil)
      jresult => object
    end select
  end function

  function CustomizerUtil_jstatic_instance() result(jresult)
    class(CustomizerUtil), pointer :: jresult
    if (.not. CustomizerUtil_jset_instance) then
      CustomizerUtil_jset_instance = .true.
      CustomizerUtil_jcell_instance => CustomizerUtil_jnew_0()
    end if
    jresult => CustomizerUtil_jcell_instance
  end function

  subroutine CustomizerUtil_jsetstatic_instance(jvalue)
    class(CustomizerUtil), target, optional :: jvalue
    CustomizerUtil_jset_instance = .true.
    if (present(jvalue)) then
      CustomizerUtil_jcell_instance => jvalue
    else
      CustomizerUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function CustomizerUtil_jnew_0() result(this)
    class(CustomizerUtil), pointer :: this
    allocate(this)
    this%jclass = 'CustomizerUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function CustomizerUtil_jm_getInstance_0() result(jresult)
    class(CustomizerUtil), pointer :: jresult
        jresult => CustomizerUtil_jstatic_instance()
        return
  end function

  recursive function CustomizerUtil_jm_getTransformInfoInterfaceToCustomize_2(this, j_customizerTransformInfoInterface, j_transformInfoInterface) result(jresult)
    class(CustomizerUtil), target :: this
    class(TransformInfoInterface), target, optional :: j_customizerTransformInfoInterface
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(TransformInfoInterface), pointer :: jresult
    class(TransformInfoEntity), pointer :: j_transformInfoEntityInterface
    character(len=:), allocatable :: j_viewName
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(TransformInfoInterface), pointer :: j_customizedTransformInfoInterface
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N73498 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N73498%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_customizerTransformInfoInterface%jm_getName_0()), this, 'getTransformInfoInterfaceToCustomize()')
        end if
        end associate
        j_transformInfoEntityInterface => TransformInfoEntityBuilder_jm_getInstance_0()
        j_viewName = j_transformInfoInterface%jm_getName_0()
        j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(j_customizerTransformInfoInterface)
        j_customizedTransformInfoInterface => j_transformInfoEntityInterface%jm_get_3(j_viewName, j_httpTransformInfoInterface%jm_getPropertiesHashMap_0(), j_httpTransformInfoInterface%jm_getPageContext_0())
        jresult => j_customizedTransformInfoInterface
        return
  end function

  recursive function CustomizerUtil_jm_getTransformInfoObjectConfigComponen_905eb7d4(this, j_customizerTransformInfoInterface, j_transformInfoInterface) result(jresult)
    class(CustomizerUtil), target :: this
    class(TransformInfoInterface), target, optional :: j_customizerTransformInfoInterface
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(BasicArrayList), pointer :: jresult
    class(TransformInfoEntity), pointer :: j_transformInfoEntityInterface
    character(len=:), allocatable :: j_viewName
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(TransformInfoInterface), pointer :: j_customizedTransformInfoInterface
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N73927 => LogConfigTypes_jstatic_LOGGING())
        jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N73927%jm_contains_1(jtemp2%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_customizerTransformInfoInterface%jm_getName_0()), this, 'getTransformInfoObjectConfigComponentNodesToCustomize()')
        end if
        end associate
        j_transformInfoEntityInterface => TransformInfoEntityBuilder_jm_getInstance_0()
        j_viewName = j_transformInfoInterface%jm_getName_0()
        j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(j_customizerTransformInfoInterface)
        j_customizedTransformInfoInterface => j_transformInfoEntityInterface%jm_get_3(j_viewName, j_httpTransformInfoInterface%jm_getPropertiesHashMap_0(), j_httpTransformInfoInterface%jm_getPageContext_0())
        jresult => this%jm_getTransformInfoObjectConfigComponentNodes_1(j_customizedTransformInfoInterface)
        return
  end function

  recursive function CustomizerUtil_jm_getTransformInfoObjectConfigComponentNodes_1(this, j_transformInfoInterface) result(jresult)
    class(CustomizerUtil), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(BasicArrayList), pointer :: jresult
    class(TransformInfoObjectConfigInterface), pointer :: j_transformInfoObjectConfigInterface
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N74374 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N74374%jm_contains_1(jtemp3%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, 'getTransformInfoObjectConfigComponentNodes()')
        end if
        end associate
        j_transformInfoObjectConfigInterface => j_transformInfoInterface%jm_getObjectConfigInterface_0()
        jresult => j_transformInfoObjectConfigInterface%jm_getTransforms_0()
        return
  end function

  recursive function CustomizerUtil_jm_getTransformInfoObjectConfigGroupCom_e1d55a32(this, j_transformInfoInterface) result(jresult)
    class(CustomizerUtil), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(BasicArrayList), pointer :: jresult
    class(TransformInfoObjectConfigInterface), pointer :: j_transformInfoObjectConfigInterface
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N74622 => LogConfigTypes_jstatic_LOGGING())
        jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N74622%jm_contains_1(jtemp4%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, 'getTransformInfoObjectConfigComponentNodes()')
        end if
        end associate
        j_transformInfoObjectConfigInterface => j_transformInfoInterface%jm_getObjectConfigInterface_0()
        jresult => j_transformInfoObjectConfigInterface%jm_getGroupTransforms_0()
        return
  end function

  recursive subroutine CustomizerUtil_jm_insert_2(this, j_transformInfoInterface, j_domNodeInterface)
    class(CustomizerUtil), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(DomNodeInterface), target, optional :: j_domNodeInterface
    class(TransformInfoEntity), pointer :: j_transformInfoEntityInterface
    class(BasicArrayList), pointer :: j_allViewsToBeModified
    class(Document), pointer :: j_document
    character(len=:), allocatable :: j_documentString
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_size
    class(TransformInfo), pointer :: j_transformInfo
    character(len=:), allocatable :: j_viewNameOfViewToBeModified
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(TransformInfoInterface), pointer :: j_specifiedTransformInfoInterface
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(AbPath), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N74866 => LogConfigTypes_jstatic_LOGGING())
        jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N74866%jm_contains_1(jtemp5%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, 'insert()')
        end if
        end associate
        j_transformInfoEntityInterface => TransformInfoEntityBuilder_jm_getInstance_0()
        j_allViewsToBeModified => this%jm_getTransformInfoObjectConfigGroupComponentNodes_1(j_transformInfoInterface)
        j_document => DomDocumentHelper_jm_create_0()
        call j_document%jm_appendChild_1(j_domNodeInterface%jm_toXmlNode_1(j_document))
        j_documentString = XmlDocumentHelper_jm_toString_1(j_document)
        j_stringBuffer => StringMaker_jnew_0()
        associate (jstatic_N75268 => LogConfigTypes_jstatic_LOGGING())
        jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N75268%jm_contains_1(jtemp6%f_VIEW)) then
            jdiscardRef => j_stringBuffer%jm_append_1('Total Views For Modification: ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_allViewsToBeModified%jm_size_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' New Xml/Data: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_documentString)
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'insert()')
        end if
        end associate
        call j_transformInfoInterface%jm_setData_1(j_documentString)
        j_size = j_allViewsToBeModified%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_transformInfo => TransformInfo_jcast(j_allViewsToBeModified%jm_get_1(j_index))
            j_viewNameOfViewToBeModified = j_transformInfo%jm_getName_0()
            associate (jstatic_N75701 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N75701%jm_contains_1(jtemp7%f_VIEW)) then
                jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoInterface%jm_getName_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' is modifying view: ')
                jdiscardRef => j_stringBuffer%jm_append_1(j_viewNameOfViewToBeModified)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'insert()')
            end if
            end associate
            j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(j_transformInfoInterface)
            j_specifiedTransformInfoInterface => j_transformInfoEntityInterface%jm_get_3(j_viewNameOfViewToBeModified, j_httpTransformInfoInterface%jm_getPropertiesHashMap_0(), j_httpTransformInfoInterface%jm_getPageContext_0())
            if ((.not. associated(j_specifiedTransformInfoInterface))) then
                associate (jstatic_N76604 => LogConfigTypes_jstatic_LOGGING())
                jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N76604%jm_contains_1(jtemp11%f_VIEW)) then
                    jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(j_transformInfoInterface%jm_getName_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(' is unable to add data to view: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_viewNameOfViewToBeModified)
                    jdiscardRef => j_stringBuffer%jm_append_1(' since it does not exist')
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'insert()')
                end if
                end associate
            else
                associate (jstatic_N76109 => LogConfigTypes_jstatic_LOGGING())
                jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N76109%jm_contains_1(jtemp8%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3(((j_transformInfoInterface%jm_getName_0() // ' is adding data to view: ') // j_viewNameOfViewToBeModified), this, 'insert()')
                end if
                end associate
                associate (jstatic_N76242 => LogConfigTypes_jstatic_LOGGING())
                jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N76242%jm_contains_1(jtemp9%f_VIEW)) then
                    jdiscardRef => j_stringBuffer%jm_delete_2(0, j_stringBuffer%jm_length_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(j_viewNameOfViewToBeModified)
                    jdiscardRef => j_stringBuffer%jm_append_1(' is changing data in ')
                    jtemp10 => j_specifiedTransformInfoInterface%jm_getDataFilePath_0()
                    jdiscardRef => j_stringBuffer%jm_append_1(jtemp10%jm_toString_0())
                    jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape(' to the following data:\n'))
                    jdiscardRef => j_stringBuffer%jm_append_1(j_documentString)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'insert()')
                end if
                end associate
                call this%jm_write_2(j_specifiedTransformInfoInterface, j_documentString)
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine CustomizerUtil_jm_write_2(this, j_specifiedTransformInfoInterface, j_documentString)
    class(CustomizerUtil), target :: this
    class(TransformInfoInterface), target, optional :: j_specifiedTransformInfoInterface
    character(len=*), intent(in) :: j_documentString
    class(TransformInfoEntity), pointer :: j_transformInfoEntityInterface
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N77028 => LogConfigTypes_jstatic_LOGGING())
        jtemp12 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N77028%jm_contains_1(jtemp12%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_specifiedTransformInfoInterface%jm_getName_0()), this, 'write()')
        end if
        end associate
        j_transformInfoEntityInterface => TransformInfoEntityBuilder_jm_getInstance_0()
        call j_specifiedTransformInfoInterface%jm_setData_1(j_documentString)
        call j_transformInfoEntityInterface%jm_update_1(j_specifiedTransformInfoInterface%jm_toHashMap_0())
  end subroutine

  recursive function CustomizerUtil_jm_getViewDataForComponentsInObjectConfig_1(this, j_transformInfoInterface) result(jresult)
    class(CustomizerUtil), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Document), pointer :: jresult
    class(TransformInfoObjectConfigInterface), pointer :: j_transformInfoObjectConfigInterface
    class(BasicArrayList), pointer :: j_allViewsToBeModified
    class(TransformInfoEntity), pointer :: j_transformInfoEntityInterface
    integer(4) :: j_size
    class(TransformInfo), pointer :: j_nextTransformInfoInterface
    character(len=:), allocatable :: j_viewNameOfViewToBeModified
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(TransformInfoInterface), pointer :: j_specifiedTransformInfoInterface
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        associate (jstatic_N77342 => LogConfigTypes_jstatic_LOGGING())
        jtemp13 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N77342%jm_contains_1(jtemp13%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('View Name: ' // j_transformInfoInterface%jm_getName_0()), this, 'getViewDataForComponentsInObjectConfig()')
        end if
        end associate
        j_transformInfoObjectConfigInterface => j_transformInfoInterface%jm_getObjectConfigInterface_0()
        j_allViewsToBeModified => j_transformInfoObjectConfigInterface%jm_getGroupTransforms_0()
        j_transformInfoEntityInterface => TransformInfoEntityBuilder_jm_getInstance_0()
        j_size = j_allViewsToBeModified%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_nextTransformInfoInterface => TransformInfo_jcast(j_allViewsToBeModified%jm_get_1(j_index))
            j_viewNameOfViewToBeModified = j_nextTransformInfoInterface%jm_getName_0()
            j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(j_transformInfoInterface)
            j_specifiedTransformInfoInterface => j_transformInfoEntityInterface%jm_get_3(j_viewNameOfViewToBeModified, j_httpTransformInfoInterface%jm_getPropertiesHashMap_0(), j_httpTransformInfoInterface%jm_getPageContext_0())
            jresult => j_specifiedTransformInfoInterface%jm_getDataDocument_0()
            return
            j_index = j_index + 1
        end do
        error stop JR_toString(JR_newJObject('Exception'))
  end function
end module CustomizerUtil_m

