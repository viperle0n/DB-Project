CREATE TABLE positions(
	id integer,
	vessel_id text,
	t timestamp,
	lon float8, 
	lat float8,
	heading integer,
	course float8,
	speed float8,
	PRIMARY KEY (id)
);

COPY positions(id, vessel_id,t,lon,lat,heading,course,speed) FROM 'C:\Program Files\PostgreSQL\16\data\ERGASIA\Positions.csv' WITH CSV HEADER;


CREATE TABLE vessels(
	id text,
	type integer,
	flag text,
	PRIMARY KEY (id)
);

COPY vessels(id, type, flag) FROM 'C:\Program Files\PostgreSQL\16\data\ERGASIA\Vessels.csv' WITH CSV HEADER;


CREATE TABLE vessel_types(
	code integer,
	description text
);

COPY vessel_types(code, description) FROM 'C:\Program Files\PostgreSQL\16\data\ERGASIA\VesselTypes.csv' WITH CSV HEADER;

VACUUM FULL positions;
VACUUM FULL vessel_types;
VACUUM FULL vessels;