NAME      = des.exe

AS        = ml
LD        = link

ASFLAGS   = -nologo -Sn -Sa -Zi -c -coff -Fl -I"Irvine"
LDFLAGS   = -SUBSYSTEM:CONSOLE -LIBPATH:"Irvine" -OPT:NOREF -OPT:NOICF -DEBUG -NOLOGO

SRCS      = main.asm key_schedule.asm des_core.asm utils.asm
OBJS      = main.obj key_schedule.obj des_core.obj utils.obj
INCS      = des.inc

RM        = rm -f

all: $(NAME)

$(NAME): $(OBJS)
	$(LD) $(LDFLAGS) -OUT:$(NAME) $(OBJS)

%.obj: %.asm $(INCS)
	$(AS) $(ASFLAGS) $<

clean:
	-$(RM) *.obj *.lst *.pdb *.ilk

fclean: clean
	-$(RM) $(NAME)

re: fclean all

.PHONY: all clean fclean re
