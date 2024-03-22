# Server Folder

Description of the contents of the folder:

| file/folder | purpose |
| --- | --- |
| DB | contains 2 scripts: one to create the sqlite file and tables, and the other defining the class that contains the function calls for the each operation performed with the database |
| Models | contains a python script with the classes for the specifying the JSON input for each request |
| TestData  | folder with the data used to test the database and server |
| main.py | the Fast API server |
| marble_db.db  | sqlite database file |
| setup.sh | bash script to install the modules needed and run the server in the background on the EC2 instance |
| openapi.json | open api specification for each api endpoint |
| openapi.html | a nice view of each api endpoint |