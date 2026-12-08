from PIL import Image

img = Image.open("wallpaper_green.jpg")
r, g, b = img.split()
g = g.point(lambda v: min(v + 15, 255))
out = Image.merge("RGB", (g, r, b))
out.save("wallpaper.jpg", quality=100, subsampling=0)
