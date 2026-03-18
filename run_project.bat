@echo off
echo ===== Emotion-Based Music Recommendation System Setup =====
echo.

echo Step 1: Activating virtual environment...
call .\.venv\Scripts\activate

echo.
echo Step 2: Installing required dependencies...
pip install -r requirements.txt
pip install werkzeug==2.2.3
pip install pandastable

echo.
echo Step 3: Starting the application...
echo The application will be available at: http://127.0.0.1:5000
python app.py

echo.
echo If the application doesn't start, please check the error messages above.
pause