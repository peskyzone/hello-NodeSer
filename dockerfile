# Stage1    
FROM node:18-alpine

#set work directory
WORKDIR /app

# copy packages files
COPY package*.json ./

# IINSTALL Dependencies
RUN npm install 

# copy rest of files
COPY . .

# Expose port 
EXPOSE 3000

# start Command 
CMD ["npm", "start"]

# RUN node index.js