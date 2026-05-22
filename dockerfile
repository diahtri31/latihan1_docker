FROM python:3.10-slim

# Set working directory di kolom kontainer
WORKDIR /app

# Install HANYA dependensi yang dibutuhkan app.py
RUN pip install pandas

# Salin seluruh file proyek dari laptop ke kontainer
COPY . /app/

# Buat folder output di dalam kontainer agar pandas tidak error
RUN mkdir -p /app/output

# Jalankan 
CMD ["python", "app.py"]