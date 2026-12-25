; Bounce a doubled 5x7 "rutrapc" bitmap around the 160x120 screen.
; Assemble with: python python/assembler.py python/dvdlogo.asm

        LOAD_IMMEDIATE r1, 0
        STORE r1, xpos
        STORE r1, ypos
        LOAD_IMMEDIATE r1, 1
        STORE r1, xstep
        STORE r1, ystep

frame:
        LOAD_IMMEDIATE r1, 0
        GPU_CLEAR r1
        LOAD r1, ypos
        STORE r1, draw_y
        LOAD_IMMEDIATE r1, bitmap
        STORE r1, data_ptr
        LOAD_IMMEDIATE r1, 7
        STORE r1, rows_left

row_loop:
        LOAD r1, rows_left
        JUMP_IF_ZERO r1, present
        LOAD r1, data_ptr
        MOVE r2, r1
        LOAD_INDIRECT r1, r2
        STORE r1, points_left
        LOAD r1, data_ptr
        ADD_IMMEDIATE r1, 1
        STORE r1, data_ptr

pixel_loop:
        LOAD r1, points_left
        JUMP_IF_ZERO r1, next_row
        LOAD r1, data_ptr
        MOVE r2, r1
        LOAD_INDIRECT r1, r2
        STORE r1, x_offset
        LOAD r1, data_ptr
        ADD_IMMEDIATE r1, 1
        STORE r1, data_ptr

        LOAD r1, xpos
        LOAD r2, x_offset
        ADD r1, r2
        GPU_SETX r1
        LOAD r1, draw_y
        GPU_SETY r1
        LOAD_IMMEDIATE r1, 255
        GPU_PLOT r1
        LOAD r1, draw_y
        ADD_IMMEDIATE r1, 1
        GPU_SETY r1
        LOAD_IMMEDIATE r1, 255
        GPU_PLOT r1

        LOAD r1, points_left
        SUBTRACT_IMMEDIATE r1, 1
        STORE r1, points_left
        JUMP pixel_loop

next_row:
        LOAD r1, draw_y
        ADD_IMMEDIATE r1, 2
        STORE r1, draw_y
        LOAD r1, rows_left
        SUBTRACT_IMMEDIATE r1, 1
        STORE r1, rows_left
        JUMP row_loop

present:
        GPU_PRESENT

        LOAD r1, xpos
        SUBTRACT_IMMEDIATE r1, 78
        JUMP_IF_ZERO r1, right_edge
        LOAD r1, xpos
        JUMP_IF_ZERO r1, left_edge
        LOAD r1, xpos
        LOAD r2, xstep
        ADD r1, r2
        STORE r1, xpos
        JUMP move_y

right_edge:
        LOAD_IMMEDIATE r1, 0xFFFF
        STORE r1, xstep
        LOAD_IMMEDIATE r1, 77
        STORE r1, xpos
        JUMP move_y

left_edge:
        LOAD_IMMEDIATE r1, 1
        STORE r1, xstep
        LOAD_IMMEDIATE r1, 1
        STORE r1, xpos

move_y:
        LOAD r1, ypos
        SUBTRACT_IMMEDIATE r1, 106
        JUMP_IF_ZERO r1, bottom_edge
        LOAD r1, ypos
        JUMP_IF_ZERO r1, top_edge
        LOAD r1, ypos
        LOAD r2, ystep
        ADD r1, r2
        STORE r1, ypos
        JUMP frame

bottom_edge:
        LOAD_IMMEDIATE r1, 0xFFFF
        STORE r1, ystep
        LOAD_IMMEDIATE r1, 105
        STORE r1, ypos
        JUMP frame

top_edge:
        LOAD_IMMEDIATE r1, 1
        STORE r1, ystep
        LOAD_IMMEDIATE r1, 1
        STORE r1, ypos
        JUMP frame

xpos:       .word 0
ypos:       .word 0
xstep:      .word 0
ystep:      .word 0
draw_y:     .word 0
data_ptr:   .word 0
rows_left:  .word 0
points_left:.word 0
x_offset:   .word 0

; For each font row: number of horizontal pixels, then their X offsets.
; Font cells are 2x2 pixels; each offset is plotted at draw_y and draw_y+1.
bitmap:
        .word 2, 28, 29
        .word 40, 0, 1, 4, 5, 6, 7, 12, 13, 20, 21, 28, 29, 36, 37, 40, 41, 42, 43, 50, 51, 52, 53, 54, 55, 60, 61, 62, 63, 64, 65, 66, 67, 74, 75, 76, 77, 78, 79, 80, 81
        .word 30, 0, 1, 2, 3, 8, 9, 12, 13, 20, 21, 26, 27, 28, 29, 30, 31, 36, 37, 38, 39, 44, 45, 56, 57, 60, 61, 68, 69, 72, 73
        .word 28, 0, 1, 12, 13, 20, 21, 28, 29, 36, 37, 50, 51, 52, 53, 54, 55, 56, 57, 60, 61, 62, 63, 64, 65, 66, 67, 72, 73
        .word 18, 0, 1, 12, 13, 20, 21, 28, 29, 36, 37, 48, 49, 56, 57, 60, 61, 72, 73
        .word 24, 0, 1, 12, 13, 18, 19, 20, 21, 28, 29, 32, 33, 36, 37, 48, 49, 54, 55, 56, 57, 60, 61, 72, 73
        .word 28, 0, 1, 14, 15, 16, 17, 20, 21, 30, 31, 36, 37, 50, 51, 52, 53, 56, 57, 60, 61, 74, 75, 76, 77, 78, 79, 80, 81
