# Computer Architecture — Assembly Semester Code

Full standalone examples organized by section from the **eight supplied Computer Architecture / Assembly language PDFs**: Sections **1, 2, 3, 4, 5, 8, 9, 10**. Sections 6 and 7 were not provided, so no examples are claimed for them.

## Layout

Each `section-XX/` directory contains **independently named source files**. All assembly programs are complete (not slide fragments) with their own `org 100h`, `.data`, `.code`, and DOS termination (`int 21h`, `AH=4Ch`). When an example spans two or more slides, the pieces are combined into **one `.asm` file** instead of submitting incomplete halves.

All `.cpp` comparisons are **separate, meaningfully named files** alongside the relevant section, as requested. Compile C++ samples separately using `g++ -std=c++17 filename.cpp -o example`.

### Running Assembly

Open a single `.asm` file in **EMU8086** on Windows, then **Compile → Emulate → Run**. These programs target the **16-bit 8086 DOS environment**, not native Windows/Linux x86-64, and are not expected to compile directly using a modern C++ compiler.

### Source fidelity and limitations

- Each assembly file cites the section and slide/page range in comments.
- Many source snippets appear **only as low-resolution screenshots** and/or contain teaching shortcuts. Code here is a **transcription/reconstruction** into a complete standalone program; small fixes were made where appropriate for safer execution, and the files should not be treated as pixel-exact copies of screenshots.
- `addition_two_digits` and `subtraction_two_digits` in Section 2 retain the **single-digit output limitation** of the introductory exercises. Prefer Section 3's AAA example or Section 10's addition function for a two-character sum.
- The Section 9 calculator supports single-digit operands and whole-number division results. It does not implement decimal fractions.
- Section 9's `print_even_numbers_2_to_10.asm` prints the final `10` correctly (some lecture screenshot snippets used a one-character print that could not show ten).
- Input routines assume digit characters `0..9`, unless otherwise noted. This is an introductory 8086 code archive, not hardened input validation.
- **Validation**: source files were checked for presence and structure; **no EMU8086 runtime was available** in this environment, so execution has not been confirmed in that emulator.

## Index

### Section 1

- [`section-01/expression_y_plus_4_times_3.asm`](section-01/expression_y_plus_4_times_3.asm)
- [`section-01/expression_y_plus_4_times_3_cpp.cpp`](section-01/expression_y_plus_4_times_3_cpp.cpp)
- [`section-01/hello_world.asm`](section-01/hello_world.asm)

### Section 2

- [`section-02/addition_two_digits.asm`](section-02/addition_two_digits.asm)
- [`section-02/addition_two_numbers_cpp.cpp`](section-02/addition_two_numbers_cpp.cpp)
- [`section-02/division_two_digits.asm`](section-02/division_two_digits.asm)
- [`section-02/increment_and_decrement.asm`](section-02/increment_and_decrement.asm)
- [`section-02/multiplication_two_digits.asm`](section-02/multiplication_two_digits.asm)
- [`section-02/subtraction_two_digits.asm`](section-02/subtraction_two_digits.asm)

### Section 3

- [`section-03/addition_using_aaa.asm`](section-03/addition_using_aaa.asm)
- [`section-03/two_digit_input_separate_lines.asm`](section-03/two_digit_input_separate_lines.asm)

### Section 4

- [`section-04/compare_digit_to_five.asm`](section-04/compare_digit_to_five.asm)
- [`section-04/zero_or_nonzero_assignment.asm`](section-04/zero_or_nonzero_assignment.asm)

### Section 5

- [`section-05/count_up_from_user_five_times.asm`](section-05/count_up_from_user_five_times.asm)
- [`section-05/custom_loop_count.asm`](section-05/custom_loop_count.asm)
- [`section-05/loop_until_limit.asm`](section-05/loop_until_limit.asm)
- [`section-05/repeat_number_seven_five_times.asm`](section-05/repeat_number_seven_five_times.asm)

### Section 8

- [`section-08/dynamic_array.asm`](section-08/dynamic_array.asm)
- [`section-08/initialized_array.asm`](section-08/initialized_array.asm)
- [`section-08/input_three_numbers_array.asm`](section-08/input_three_numbers_array.asm)

### Section 9

- [`section-09/calculator_four_operations.asm`](section-09/calculator_four_operations.asm)
- [`section-09/counter_based_input_repeat.asm`](section-09/counter_based_input_repeat.asm)
- [`section-09/print_even_numbers_2_to_10.asm`](section-09/print_even_numbers_2_to_10.asm)
- [`section-09/sum_odd_numbers_1_to_9.asm`](section-09/sum_odd_numbers_1_to_9.asm)
- [`section-09/while_loop_equivalent_cpp.cpp`](section-09/while_loop_equivalent_cpp.cpp)

### Section 10

- [`section-10/add_two_digits_function.asm`](section-10/add_two_digits_function.asm)
- [`section-10/double_a_digit_function.asm`](section-10/double_a_digit_function.asm)
- [`section-10/hello_function_cpp.cpp`](section-10/hello_function_cpp.cpp)
- [`section-10/hello_function_twice.asm`](section-10/hello_function_twice.asm)
- [`section-10/print_stars_function.asm`](section-10/print_stars_function.asm)

