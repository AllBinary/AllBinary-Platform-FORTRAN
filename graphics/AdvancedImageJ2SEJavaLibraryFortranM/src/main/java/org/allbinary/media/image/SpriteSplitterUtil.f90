! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.media.image
module SpriteSplitterUtil_m
  use JR_m
  use BufferedImage_m
  use LogUtil_m
  use StringMaker_m
  use CommonSeps_m
  use CommonStrings_m
  use Integer_m
  use ImageUtil_m
  use ImageUnifierProperties_m
  use ImageUnifierCell_m
  use ImageUnifierUtil_m
  use ImageProcessorInput_m
  use ImageProcessedVisitor_m
  implicit none

  type, extends(JObject) :: SpriteSplitterUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    type(JString), allocatable :: f_ANIMATIONS_LABELS(:)
    character(len=:), allocatable :: f_DIRECTIONAL_ANIMATIONS
    character(len=:), allocatable :: f_HORIZONTAL_ANIMATIONS
    character(len=:), allocatable :: f_HORIZONTAL_SPRITE
    type(JString), allocatable :: f_ROW_NAME(:)
    character(len=:), allocatable :: f__ROW
  contains
    procedure :: jm_process_9 => SpriteSplitterUtil_jm_process_9
  end type

  class(SpriteSplitterUtil), pointer, save :: SpriteSplitterUtil_jcell_instance => null()
  logical, save :: SpriteSplitterUtil_jset_instance = .false.

contains

  function SpriteSplitterUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SpriteSplitterUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SpriteSplitterUtil)
      jresult => object
    end select
  end function

  function SpriteSplitterUtil_jstatic_instance() result(jresult)
    class(SpriteSplitterUtil), pointer :: jresult
    if (.not. SpriteSplitterUtil_jset_instance) then
      SpriteSplitterUtil_jset_instance = .true.
      SpriteSplitterUtil_jcell_instance => SpriteSplitterUtil_jnew_0()
    end if
    jresult => SpriteSplitterUtil_jcell_instance
  end function

  subroutine SpriteSplitterUtil_jsetstatic_instance(jvalue)
    class(SpriteSplitterUtil), target, optional :: jvalue
    SpriteSplitterUtil_jset_instance = .true.
    if (present(jvalue)) then
      SpriteSplitterUtil_jcell_instance => jvalue
    else
      SpriteSplitterUtil_jcell_instance => null()
    end if
  end subroutine

  function SpriteSplitterUtil_jnew_0() result(this)
    class(SpriteSplitterUtil), pointer :: this
    allocate(this)
    this%jclass = 'SpriteSplitterUtil'
    this%f_DIRECTIONAL_ANIMATIONS = ''
    this%f_HORIZONTAL_ANIMATIONS = ''
    this%f_HORIZONTAL_SPRITE = ''
    this%f__ROW = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_ANIMATIONS_LABELS = [JString :: JString('Row Total:'), JString('Column Total:'), JString('Column Total:'), JString('Row Total:'), JString('Column Total:'), JString('Row Total:')]
    this%f_DIRECTIONAL_ANIMATIONS = 'Directional DLRU'
    this%f_HORIZONTAL_ANIMATIONS = 'Horizontal Animations'
    this%f_HORIZONTAL_SPRITE = 'Horizontal A=R=Y F=C=X'
    this%f_ROW_NAME = [JString :: JString('idle'), JString('walk'), JString('attack'), JString('defeat')]
    this%f__ROW = '_row'
  end function

  recursive function SpriteSplitterUtil_jm_getInstance_0() result(jresult)
    class(SpriteSplitterUtil), pointer :: jresult
        jresult => SpriteSplitterUtil_jstatic_instance()
        return
  end function

  recursive subroutine SpriteSplitterUtil_jm_process_9(this, j_imageProcessorInput, j_totalFrames, j_totalAnimations, j_widthReduction, j_heightReduction, j_increaseWidth, j_increaseHeight, j_spriteType, j_visitor)
    class(SpriteSplitterUtil), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    integer(4), value :: j_totalFrames
    integer(4), value :: j_totalAnimations
    integer(4), value :: j_widthReduction
    integer(4), value :: j_heightReduction
    integer(4), value :: j_increaseWidth
    integer(4), value :: j_increaseHeight
    character(len=*), intent(in) :: j_spriteType
    class(ImageProcessedVisitor), target, optional :: j_visitor
    class(BufferedImage), pointer :: j_bufferedImage
    type(JRef), allocatable :: j_generatedBufferedImageArray(:,:)
    type(JRef), allocatable :: j_bufferedImageArray(:)
    integer(4) :: j_totalFrames2
    integer(4) :: j_cellHeight
    integer(4) :: j_cellWidth
    integer(4) :: j_columns
    integer(4) :: j_rows
    character(len=:), allocatable :: j_nameEnding
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_index3
    integer(4) :: j_index2
    class(ImageUnifierProperties), pointer :: j_imageUnifierProperties
    class(ImageUnifierCell), pointer :: j_imageUnifierCell
    type(JRef), allocatable :: j_tempBufferedImageArray(:)
    class(BufferedImage), pointer :: j_generatedBufferedImage
    class(ImageUtil), pointer :: j_imageUtil
    integer(4) :: j_index
    class(ImageUtil), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(ImageUnifierUtil), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(StringMaker), pointer :: jtemp15
    class(StringMaker), pointer :: jtemp16
    class(StringMaker), pointer :: jtemp17
    class(StringMaker), pointer :: jtemp18
    class(StringMaker), pointer :: jtemp19
    class(StringMaker), pointer :: jtemp20
    class(ImageUnifierUtil), pointer :: jtemp21
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue
        continue
        j_bufferedImageArray = j_imageProcessorInput%jm_getBufferedImageArray_0()
        j_index = 0
        do while ((j_index < size(j_bufferedImageArray, 1)))
            j_bufferedImage => BufferedImage_jcast(j_bufferedImageArray((j_index) + 1)%v)
            call this%f_logUtil%jm_putF_3(j_spriteType, this, this%f_commonStrings%f_RUN)
            if (JR_strEquals(j_spriteType, this%f_HORIZONTAL_SPRITE)) then
                j_cellHeight = (j_bufferedImage%jm_getHeight_0() / j_totalAnimations)
                j_cellWidth = (j_bufferedImage%jm_getWidth_0() / j_totalFrames)
                j_columns = j_totalFrames
                j_rows = j_totalAnimations
                j_generatedBufferedImageArray = JR_newRefArray2(j_rows, j_columns)
                call this%f_logUtil%jm_putF_3(((('Processing Individual Cells columns: ' // JR_intString(j_columns)) // ' rows: ') // JR_intString(j_rows)), this, this%f_commonStrings%f_RUN)
                call this%f_logUtil%jm_putF_3(((('Processing Individual Cells cellHeight: ' // JR_intString(j_cellHeight)) // ' cellWidth: ') // JR_intString(j_cellWidth)), this, this%f_commonStrings%f_RUN)
                j_imageUtil => ImageUtil_jm_getInstance_0()
                j_nameEnding = null()
                j_x = 0
                j_y = 0
                j_index2 = 0
                do while ((j_index2 < j_rows))
                    j_y = (j_cellHeight * j_index2)
                    j_index3 = 0
                    do while ((j_index3 < j_columns))
                        j_x = (j_cellWidth * j_index3)
                        j_generatedBufferedImageArray((j_index2) + 1, (j_index3) + 1)%v => j_bufferedImage%jm_getSubimage_4((j_x + j_widthReduction), (j_y + j_heightReduction), (j_cellWidth - ((j_widthReduction * 2))), (j_cellHeight - ((j_heightReduction * 2))))
                        if (((j_increaseWidth /= 0) .or. (j_increaseHeight /= 0))) then
                            j_generatedBufferedImageArray((j_index2) + 1, (j_index3) + 1)%v => j_imageUtil%jm_createBufferedImageAllowTranslate_5(BufferedImage_jcast(j_generatedBufferedImageArray((j_index2) + 1, (j_index3) + 1)%v), (j_cellWidth + j_increaseWidth), (j_cellHeight + j_increaseHeight), .false., .true.)
                        end if
                        jtemp15 => StringMaker_jnew_0()
                        jtemp14 => jtemp15%jm_appendint_1(j_index2)
                        jtemp13 => jtemp14%jm_append_1(this%f_commonSeps%f_UNDERSCORE)
                        jtemp12 => jtemp13%jm_appendint_1(j_index3)
                        j_nameEnding = jtemp12%jm_toString_0()
                        call j_visitor%jm_visit_3(BufferedImage_jcast(j_generatedBufferedImageArray((j_index2) + 1, (j_index3) + 1)%v), j_nameEnding, j_index)
                        j_index3 = j_index3 + 1
                    end do
                    j_index2 = j_index2 + 1
                end do
                call this%f_logUtil%jm_putF_3('Processing Rows from Cells', this, this%f_commonStrings%f_RUN)
                j_imageUnifierProperties => ImageUnifierProperties_jnew_0()
                call j_imageUnifierProperties%jm_setRows_1(JR_intString(1))
                call j_imageUnifierProperties%jm_setColumns_1(JR_intString(j_columns))
                j_imageUnifierCell => ImageUnifierCell_jnew_2(JR_intString((j_cellWidth - ((2 * j_widthReduction)))), JR_intString((j_cellHeight - ((2 * j_heightReduction)))))
                call j_imageUnifierProperties%jm_setImageUnifierCell_1(j_imageUnifierCell)
                j_index2 = 0
                do while ((j_index2 < j_rows))
                    j_y = (j_cellHeight * j_index2)
                    j_tempBufferedImageArray = JR_newRefArray(j_columns)
                    j_index3 = 0
                    do while ((j_index3 < j_columns))
                        j_tempBufferedImageArray((j_index3) + 1)%v => BufferedImage_jcast(j_generatedBufferedImageArray((j_index2) + 1, (j_index3) + 1)%v)
                        jtemp20 => StringMaker_jnew_0()
                        jtemp19 => jtemp20%jm_appendint_1(j_index2)
                        jtemp18 => jtemp19%jm_append_1(this%f_commonSeps%f_UNDERSCORE)
                        jtemp17 => jtemp18%jm_appendint_1(1)
                        jtemp16 => jtemp17%jm_append_1(this%f__ROW)
                        j_nameEnding = jtemp16%jm_toString_0()
                        j_index3 = j_index3 + 1
                    end do
                    jtemp21 => ImageUnifierUtil_jm_getInstance_0()
                    j_generatedBufferedImage => jtemp21%jm_getImage_2(j_tempBufferedImageArray, j_imageUnifierProperties)
                    call j_visitor%jm_visit_3(j_generatedBufferedImage, j_nameEnding, j_index)
                    j_index2 = j_index2 + 1
                end do
            else if (JR_strEquals(j_spriteType, this%f_HORIZONTAL_ANIMATIONS)) then
                continue
            else if (JR_strEquals(j_spriteType, this%f_DIRECTIONAL_ANIMATIONS)) then
                j_totalFrames2 = 4
                j_cellHeight = (j_bufferedImage%jm_getHeight_0() / j_totalFrames2)
                j_cellWidth = (j_bufferedImage%jm_getWidth_0() / j_totalAnimations)
                j_columns = j_totalAnimations
                j_rows = j_totalFrames2
                j_generatedBufferedImageArray = JR_newRefArray2(j_rows, j_columns)
                call this%f_logUtil%jm_putF_3('Processing Individual Cells for each Direction', this, this%f_commonStrings%f_RUN)
                j_nameEnding = null()
                j_x = 0
                j_y = 0
                j_index2 = 0
                do while ((j_index2 < j_rows))
                    j_y = (j_cellHeight * j_index2)
                    j_index3 = 0
                    do while ((j_index3 < j_columns))
                        j_x = (j_cellWidth * j_index3)
                        j_generatedBufferedImageArray((j_index2) + 1, (j_index3) + 1)%v => j_bufferedImage%jm_getSubimage_4((j_x + j_widthReduction), (j_y + j_heightReduction), (j_cellWidth - ((j_widthReduction * 2))), (j_cellHeight - ((j_heightReduction * 2))))
                        if (((j_increaseWidth /= 0) .or. (j_increaseHeight /= 0))) then
                            jtemp1 => ImageUtil_jm_getInstance_0()
                            j_generatedBufferedImageArray((j_index2) + 1, (j_index3) + 1)%v => jtemp1%jm_createBufferedImageAllowTranslate_5(BufferedImage_jcast(j_generatedBufferedImageArray((j_index2) + 1, (j_index3) + 1)%v), (j_cellWidth + j_increaseWidth), (j_cellHeight + j_increaseHeight), .false., .true.)
                        end if
                        jtemp5 => StringMaker_jnew_0()
                        jtemp4 => jtemp5%jm_append_1(this%f_commonStrings%f_DIRECTION_NAME((j_index2) + 1)%v)
                        jtemp3 => jtemp4%jm_append_1(this%f_commonSeps%f_UNDERSCORE)
                        jtemp2 => jtemp3%jm_appendint_1(j_index3)
                        j_nameEnding = jtemp2%jm_toString_0()
                        call j_visitor%jm_visit_3(BufferedImage_jcast(j_generatedBufferedImageArray((j_index2) + 1, (j_index3) + 1)%v), j_nameEnding, j_index)
                        j_index3 = j_index3 + 1
                    end do
                    j_index2 = j_index2 + 1
                end do
                j_imageUnifierProperties => ImageUnifierProperties_jnew_0()
                call j_imageUnifierProperties%jm_setRows_1(JR_intString(1))
                call j_imageUnifierProperties%jm_setColumns_1(JR_intString(j_columns))
                j_imageUnifierCell => ImageUnifierCell_jnew_2((JR_intString((j_cellWidth - ((2 * j_widthReduction)))) + j_increaseWidth), JR_intString(((j_cellHeight - ((2 * j_heightReduction))) + j_increaseHeight)))
                call j_imageUnifierProperties%jm_setImageUnifierCell_1(j_imageUnifierCell)
                call this%f_logUtil%jm_putF_3('Processing Rows from Cells for each Direction', this, this%f_commonStrings%f_RUN)
                j_index2 = 0
                do while ((j_index2 < j_rows))
                    j_y = (j_cellHeight * j_index2)
                    j_tempBufferedImageArray = JR_newRefArray(j_columns)
                    j_index3 = 0
                    do while ((j_index3 < j_columns))
                        j_tempBufferedImageArray((j_index3) + 1)%v => BufferedImage_jcast(j_generatedBufferedImageArray((j_index2) + 1, (j_index3) + 1)%v)
                        jtemp10 => StringMaker_jnew_0()
                        jtemp9 => jtemp10%jm_append_1(this%f_commonStrings%f_DIRECTION_NAME((j_index2) + 1)%v)
                        jtemp8 => jtemp9%jm_append_1(this%f_commonSeps%f_UNDERSCORE)
                        jtemp7 => jtemp8%jm_appendint_1(1)
                        jtemp6 => jtemp7%jm_append_1(this%f__ROW)
                        j_nameEnding = jtemp6%jm_toString_0()
                        j_index3 = j_index3 + 1
                    end do
                    jtemp11 => ImageUnifierUtil_jm_getInstance_0()
                    j_generatedBufferedImage => jtemp11%jm_getImage_2(j_tempBufferedImageArray, j_imageUnifierProperties)
                    call j_visitor%jm_visit_3(j_generatedBufferedImage, j_nameEnding, j_index)
                    j_index2 = j_index2 + 1
                end do
            end if
            j_index = j_index + 1
        end do
  end subroutine
end module SpriteSplitterUtil_m

