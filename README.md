# Emotion-Based Music Recommendation System

## Overview
This innovative system combines computer vision, deep learning, and music streaming to create a personalized music recommendation experience based on facial expressions. The application uses real-time emotion detection through your webcam to suggest music that matches your current emotional state, integrating seamlessly with Spotify's extensive music library.

## Features
- Real-time facial emotion detection using deep learning
- Spotify integration for music playback and recommendations
- Emotion-based music recommendations from curated playlists
- Historical tracking of emotions and music recommendations
- Modern, responsive web interface with Spotify embedded player
- Database-backed emotion and recommendation logging

## Technology Stack
- **Backend**: Python, Flask
- **Frontend**: HTML, CSS, JavaScript
- **Machine Learning**: TensorFlow, Keras, OpenCV
- **Database**: SQLite
- **Music Integration**: Spotify Web API
- **Additional Libraries**: NumPy, Pandas

## System Architecture

### Core Components
1. **Emotion Detection Module** (`camera.py`)
   - Implements real-time facial detection using OpenCV
   - Uses a CNN model trained on the FER2013 dataset
   - Processes webcam feed to detect 7 emotions: Angry, Disgusted, Fearful, Happy, Neutral, Sad, Surprised

2. **Web Application** (`app.py`)
   - Flask-based server handling routes and API endpoints
   - Manages video streaming and emotion detection
   - Processes music recommendations based on detected emotions

3. **Database Management** (`database.py`)
   - SQLite database for storing emotion and recommendation history
   - Tracks user sessions and emotion statistics
   - Maintains recommendation logs with Spotify track information

4. **Music Recommendation System**
   - Curated playlists for each emotion (`songs/*.csv`)
   - Spotify integration for music playback
   - Real-time recommendation updates based on emotional state

## Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/Emotion-Music-Recommendation.git
cd Emotion-Music-Recommendation
```

2. Install required dependencies:
```bash
pip install -r requirements.txt
```

3. Set up the environment:
- Ensure you have a webcam connected to your system
- Make sure you have Python 3.6 or higher installed

4. Run the application:
```bash
python app.py
```

5. Access the web interface:
- Open your browser and navigate to `http://127.0.0.1:5000`
- Grant camera permissions when prompted

## Usage

1. **Emotion Detection**:
   - The system automatically detects your facial expression through the webcam
   - Current emotion is displayed on screen in real-time
   - Emotion data is logged to the database for tracking

2. **Music Recommendations**:
   - Based on detected emotion, relevant songs are recommended
   - Click the play button to listen to recommended tracks via Spotify's embedded player
   - Recommendations are personalized based on emotional state

3. **History and Statistics**:
   - View your emotion history and music recommendations
   - Access emotion statistics and trends
   - Track your emotional journey through music

## Project Structure
```
├── app.py                 # Main Flask application
├── camera.py              # Emotion detection and video processing
├── database.py            # Database management and queries
├── model.h5               # Trained emotion detection model
├── requirements.txt       # Project dependencies
├── songs/                 # Emotion-based music playlists
├── static/               # Static assets (CSS, images)
├── templates/            # HTML templates
└── README.md             # Project documentation
```

## Technical Details

### Emotion Detection Model
- CNN architecture with multiple convolutional and pooling layers
- Trained on FER2013 dataset
- Input: 48x48 grayscale images
- Output: 7 emotion classifications

### Database Schema
- **emotions**: Stores detected emotions with timestamps
- **recommendations**: Logs music recommendations and Spotify URLs
- **sessions**: Tracks user interaction sessions

### API Endpoints
- `/`: Main application interface
- `/video_feed`: Webcam video stream
- `/get_emotion`: Current emotion detection
- `/get_recommendations`: Music recommendations
- `/history`: Emotion and recommendation history

## Contributing
Contributions are welcome! Please feel free to submit a Pull Request.

## License
This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments
- FER2013 dataset for emotion recognition training
- Spotify Web API for music integration
- OpenCV and TensorFlow communities
