import pygame

file_path = "output.txt"  
pixel_size = 2       
color_1 =  (0,0,0)      
color_0 =  (255, 255, 255)

with open(file_path) as f:
    lines = [line.strip() for line in f.readlines() if line.strip()]

height = len(lines)
width = len(lines[0]) if height > 0 else 0

pygame.init()
screen = pygame.display.set_mode((width * pixel_size, height * pixel_size))
pygame.display.set_caption("Binary Image Viewer")

for y, line in enumerate(lines):
    for x, char in enumerate(line):
        color = color_1 if char == '1' else color_0
        pygame.draw.rect(screen, color, (x * pixel_size, y * pixel_size, pixel_size, pixel_size))

pygame.display.flip()

running = True
while running:
    for event in pygame.event.get():
        if event.type == pygame.QUIT:
            running = False

pygame.quit()
