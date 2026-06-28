from flask import Flask, render_template, request, render_template_string

app = Flask(__name__)

@app.route("/", methods=["GET", "POST"])
def index():
    user_input = request.form.get("user_input")
    
    HTML_TEMPLATE = f"""
    <!DOCTYPE html>
    <html>
    <form method="POST">
        <input type="text" name="user_input">
        <button type="submit">Submit</button>
    </form>


    <p>{user_input}</p>
    </body>
    </html>
    """

    return render_template_string(HTML_TEMPLATE)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=10000, debug=False)