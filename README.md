# OncoVista Deployment on Render

This directory contains the complete OncoVista breast cancer classification application packaged for deployment on Render using Docker.

## Files Included

- `OncoVista_Hybrif_HF.py`: Main Streamlit application
- `requirements.txt`: Python dependencies
- `Dockerfile`: Docker configuration for containerization
- `.dockerignore`: Files to exclude from Docker build context

## Deployment Instructions

1. **Fork/Clone this repository** to your GitHub account

2. **Connect to Render**:
   - Go to [Render Dashboard](https://dashboard.render.com)
   - Click "New +" and select "Web Service"
   - Connect your GitHub repository

3. **Configure the Service**:
   - **Name**: OncoVista (or your preferred name)
   - **Environment**: Docker
   - **Region**: Choose the closest region (e.g., Oregon, Frankfurt)
   - **Branch**: main (or your deployment branch)
   - **Build Command**: (leave empty, Docker handles it)
   - **Start Command**: (leave empty, Dockerfile defines it)

4. **Environment Variables** (Optional):
   - No specific environment variables required
   - Render automatically provides `$PORT`

5. **Deploy**:
   - Click "Create Web Service"
   - Wait for the build and deployment to complete

## Application Features

- **Multi-Modal Classification**: Supports both Ultrasound and Mammogram images
- **Interactive ROI Selection**: Rectangle selection with zoom/pan
- **AI Analysis**: Multi-Expert EfficientNet with 4 heterogeneous experts
- **Explainable AI**: GradCAM and Feature Attention visualizations
- **Professional UI**: Confidence scoring and expert analysis

## Model Loading

Models are automatically downloaded from Hugging Face on first run:
- Ultrasound: `kateikyoushi/OncoVistaXAI-UltraSound`
- Mammogram: `kateikyoushi/OncoVistaXAI-Mammogram`

## Resource Requirements

- **Memory**: At least 2GB RAM recommended
- **CPU**: Standard instance should suffice
- **Storage**: Minimal, models cached in container

## Usage

Once deployed, access the application URL provided by Render. Upload medical images and analyze them using the interactive interface.

## Important Notes

- This is a research tool, not for clinical diagnosis
- Always consult healthcare professionals for medical decisions
- Models run on CPU (no GPU required)

## Support

For issues or questions, please check the application logs in Render dashboard or contact the development team.