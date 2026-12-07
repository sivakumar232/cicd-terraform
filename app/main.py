"""
Simple Python Backend - CI/CD Pipeline Demo

A minimal Flask web application with health check and API endpoints.
Designed to be containerized with Docker and deployed to AWS via Terraform + CI/CD.
"""

import os
from flask import Flask, jsonify, request

app = Flask(__name__)

# Configuration from environment variables
APP_NAME = os.getenv("APP_NAME", "ci-cd-demo-backend")
APP_VERSION = os.getenv("APP_VERSION", "1.0.0")
ENVIRONMENT = os.getenv("ENVIRONMENT", "dev")


@app.route("/", methods=["GET"])
def index():
    """Root endpoint - returns basic app info."""
    return jsonify({
        "app": APP_NAME,
        "version": APP_VERSION,
        "environment": ENVIRONMENT,
        "status": "running",
        "message": "CI/CD Pipeline with Terraform on AWS - Python Backend"
    }), 200


@app.route("/health", methods=["GET"])
def health():
    """Health check endpoint - used by load balancers and orchestrators."""
    return jsonify({
        "status": "healthy",
        "app": APP_NAME,
        "version": APP_VERSION,
        "environment": ENVIRONMENT
    }), 200


@app.route("/api/hello", methods=["GET"])
def hello():
    """Simple API endpoint."""
    name = request.args.get("name", "World")
    return jsonify({
        "message": f"Hello, {name}!",
        "app": APP_NAME,
        "version": APP_VERSION
    }), 200


@app.route("/api/echo", methods=["POST"])
def echo():
    """Echo endpoint - returns the request body."""
    data = request.get_json(silent=True) or {}
    return jsonify({
        "received": data,
        "app": APP_NAME,
        "version": APP_VERSION
    }), 200


if __name__ == "__main__":
    host = os.getenv("HOST", "0.0.0.0")
    port = int(os.getenv("PORT", "5000"))
    debug = os.getenv("FLASK_DEBUG", "false").lower() == "true"

    app.run(host=host, port=port, debug=debug)
