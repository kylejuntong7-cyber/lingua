#!/usr/bin/env python3
import subprocess
import json
import os
from PIL import Image
import shutil
import base64

def video_to_lottie(video_path, output_path, fps=24, quality='high'):
    """
    Convert MP4 video to Lottie JSON animation
    """
    
    print(f"🎬 Starting conversion: {video_path}")
    
    # Create temporary directory for frames
    frames_dir = "temp_frames"
    if os.path.exists(frames_dir):
        shutil.rmtree(frames_dir)
    os.makedirs(frames_dir)
    
    try:
        # Step 1: Extract frames using FFmpeg
        print("📹 Extracting frames from video...")
        cmd = [
            'ffmpeg',
            '-i', video_path,
            '-vf', f'fps={fps}',
            f'{frames_dir}/frame_%04d.png'
        ]
        
        result = subprocess.run(cmd, capture_output=True, text=True)
        if result.returncode not in [0, 1]:  # FFmpeg returns 1 for success with stderr messages
            print(f"Error: {result.stderr}")
            return False
        
        print("✅ Frames extracted successfully")
        
        # Step 2: Get video information
        print("📊 Analyzing video...")
        probe_cmd = [
            'ffprobe',
            '-v', 'error',
            '-show_entries', 'format=duration',
            '-of', 'csv=p=0',
            video_path
        ]
        
        result = subprocess.run(probe_cmd, capture_output=True, text=True)
        if result.returncode != 0:
            print(f"Error getting duration: {result.stderr}")
            return False
        
        try:
            duration = float(result.stdout.strip())
        except ValueError:
            print(f"Could not parse duration: {result.stdout}")
            return False
        total_frames = int(duration * fps)
        
        # Step 3: Get video dimensions
        first_frame_path = f'{frames_dir}/frame_0001.png'
        if not os.path.exists(first_frame_path):
            print("❌ Error: No frames were extracted")
            return False
        
        img = Image.open(first_frame_path)
        width, height = img.size
        
        # Apply quality scaling
        if quality == 'medium':
            width = int(width * 0.8)
            height = int(height * 0.8)
            print(f"🔄 Scaling to medium quality: {width}x{height}")
        elif quality == 'low':
            width = int(width * 0.6)
            height = int(height * 0.6)
            print(f"🔄 Scaling to low quality: {width}x{height}")
        
        print(f"📐 Video dimensions: {width}x{height}")
        print(f"⏱️  Duration: {duration:.2f}s ({total_frames} frames @ {fps}fps)")
        
        # Step 4: Create base64 encoded image assets
        print("🖼️  Creating image assets...")
        assets = []
        frame_files = sorted([f for f in os.listdir(frames_dir) if f.endswith('.png')])
        
        for i, frame_file in enumerate(frame_files[:total_frames]):
            frame_path = os.path.join(frames_dir, frame_file)
            
            # Convert image to base64
            with open(frame_path, 'rb') as f:
                b64_string = base64.b64encode(f.read()).decode('utf-8')
            
            asset = {
                "id": f"image_{i}",
                "w": width,
                "h": height,
                "u": "data:image/png;base64,",
                "p": f"data:image/png;base64,{b64_string}"
            }
            assets.append(asset)
            
            if (i + 1) % 10 == 0:
                print(f"  ⏳ Processed {i + 1}/{len(frame_files[:total_frames])} frames")
        
        # Step 5: Create layer with image sequences
        print("🎨 Creating animation layers...")
        
        # Create keyframes for each image
        keyframes = []
        for i in range(len(assets)):
            keyframe = {
                "i": {"x": [0.667], "y": [0]},
                "o": {"x": [0.333], "y": [1]},
                "t": i,
                "s": [f"image_{i}"],
                "e": [f"image_{i}"]
            }
            keyframes.append(keyframe)
        
        # Create image layer
        image_layer = {
            "ddd": 0,
            "ind": 1,
            "ty": 2,
            "nm": "Video Frames",
            "refId": "image_0",
            "sr": 1,
            "ks": {
                "o": {"a": 0, "k": 100},
                "r": {"a": 0, "k": 0},
                "p": {"a": 0, "k": [width/2, height/2, 0]},
                "a": {"a": 0, "k": [width/2, height/2]},
                "s": {"a": 0, "k": [100, 100, 100]}
            },
            "ao": 0,
            "ip": 0,
            "op": total_frames,
            "st": 0,
            "bm": 0,
            "ef": [],
            "t": {
                "d": {"k": keyframes},
                "m": {"a": 0},
                "a": []
            }
        }
        
        layers = [image_layer]
        
        # Step 6: Create Lottie JSON structure
        print("📝 Creating Lottie JSON...")
        lottie_json = {
            "v": "5.7.0",
            "meta": {
                "g": "FFmpeg Video to Lottie Converter",
                "a": "",
                "k": "",
                "d": "",
                "tc": ""
            },
            "fr": fps,
            "ip": 0,
            "op": total_frames,
            "w": width,
            "h": height,
            "nm": "Video Animation",
            "ddd": 0,
            "assets": assets,
            "layers": layers,
            "markers": []
        }
        
        # Step 7: Save JSON file
        print(f"💾 Saving to {output_path}...")
        with open(output_path, 'w') as f:
            json.dump(lottie_json, f)
        
        file_size = os.path.getsize(output_path) / (1024 * 1024)
        print(f"✅ Conversion complete!")
        print(f"📦 Output file size: {file_size:.2f} MB")
        print(f"📍 Location: {os.path.abspath(output_path)}")
        
        return True
        
    except Exception as e:
        print(f"❌ Error: {e}")
        import traceback
        traceback.print_exc()
        return False
    finally:
        # Cleanup temporary frames
        if os.path.exists(frames_dir):
            shutil.rmtree(frames_dir)
            print("🧹 Cleaned up temporary files")

if __name__ == "__main__":
    # Configuration
    VIDEO_FILE = "SplashScreen.mp4"  # Change to your video filename
    OUTPUT_FILE = "splash.json"
    FPS = 24  # Frames per second (lower = smaller file, less smooth)
    QUALITY = "high"  # 'high', 'medium', or 'low'
    
    # Run conversion
    success = video_to_lottie(VIDEO_FILE, OUTPUT_FILE, fps=FPS, quality=QUALITY)
    
    if success:
        print("\n🎉 Ready to use in Flutter!")
        print(f"Place '{OUTPUT_FILE}' in: assets/animations/splash.json")
    else:
        print("\n⚠️  Conversion failed.")