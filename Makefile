NAME = push_swap

CC = cc
CFLAGS = -Wall -Wextra -Werror -Iinclude

SRCS = src/core/main.c \
       src/core/push_swap.c \
       src/parsing/read_flags.c \
       src/parsing/str2int.c \
       src/parsing/check_dup_error.c \
       src/stack/stack_utils.c \
       src/stack/ranking.c \
       src/operations/move.c \
       src/operations/push.c \
       src/operations/Rotate.c \
       src/operations/R_rotate.c \
       src/algorithms/simple.c \
       src/algorithms/medium.c \
       src/algorithms/complex.c \
       src/algorithms/get_disorder.c \
       src/benchmark/bench.c \
       src/utils/ft_split.c \
       src/utils/ft_atoi.c \
       src/utils/ft_strncmp.c \
       src/utils/printf.c

OBJS = $(SRCS:.c=.o)

all: $(NAME)

$(NAME): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(NAME)

%.o: %.c include/push_swap.h
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS)

fclean: clean
	rm -f $(NAME)

re: fclean
	$(MAKE) all

.PHONY: all clean fclean re
