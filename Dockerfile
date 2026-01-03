# Use Python 3.9 slim image as base
FROM python:3.9-slim

# Set working directory
WORKDIR /app

# Copy requirements first for better caching
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code
COPY OncoVista_Hybrif_HF.py .

# Expose the port that Streamlit will run on (Render will override)
EXPOSE 8501

# Set environment variables for Streamlit
ENV STREAMLIT_SERVER_HEADLESS=true
ENV STREAMLIT_SERVER_ADDRESS=0.0.0.0

# Command to run the application (use $PORT for Render)
CMD streamlit run OncoVista_Hybrif_HF.py --server.port $PORT --server.address 0.0.0.0