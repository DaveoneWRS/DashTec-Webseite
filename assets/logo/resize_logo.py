from PIL import Image
import os

def resize_logo(input_path, output_dir):
    try:
        with Image.open(input_path) as img:
            # Sizes: favicon (32x32), apple-touch-icon (180x180), header/nav (height 80px approx -> say 200x200 or similar aspect), social (1080x1080)
            # Since the generated image is likely square, we'll stick to square dimensions for simplicity, 
            # or maintain aspect ratio if it's not.
            
            sizes = {
                "favicon-32x32.png": (32, 32),
                "favicon-16x16.png": (16, 16),
                "apple-touch-icon.png": (180, 180),
                "logo-192x192.png": (192, 192),
                "logo-512x512.png": (512, 512),
                "social-1080x1080.png": (1080, 1080)
            }

            for name, size in sizes.items():
                # Use LANCZOS for high quality downsampling
                resized_img = img.resize(size, Image.Resampling.LANCZOS)
                output_path = os.path.join(output_dir, name)
                resized_img.save(output_path)
                print(f"Saved {name}")

    except Exception as e:
        print(f"Error resizing logo: {e}")

if __name__ == "__main__":
    input_file = "logo-original.png"
    output_directory = "."
    
    if os.path.exists(input_file):
        resize_logo(input_file, output_directory)
    else:
        print(f"Input file {input_file} not found.")
