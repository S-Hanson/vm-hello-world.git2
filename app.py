from flask import Flask
# Create an instance of the Flask application
app = Flask(__name__)

# Define the route for the homepage ("/")
@app.route('/')
def hello_world():
    # This is the message the VM will display in your browser
    return 'Hello, World! I was successfully deployed from GitHub to your VM. NUMBER 2!'

# Run the application when the script is executed
if __name__ == '__main__':
    # '0.0.0.0' makes the app accessible from outside the container
    # Port 5000 is the default Flask port
    app.run(debug=True, host='0.0.0.0', port=5000)
