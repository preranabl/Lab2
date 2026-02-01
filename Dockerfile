
#Use official Node.js runtime as the base image
FROM node:18-alpine

#Create app directory
WORKDIR /usr/src/app

#Copy package.json first (takes advantage of Docker cache)
COPY package.json ./

#Install dependencies
RUN npm install --production

#Copy app source code
COPY . .

#Environment variable (optional)
ENV PORT=3000

#Expose port (documentation only)
EXPOSE 3000

#Command to run the app
CMD ["npm", "start"]