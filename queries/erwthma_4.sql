CREATE INDEX t_lon_lat ON positions(t,lon,lat);

CREATE INDEX flag_type ON vessels(flag,type);

CREATE INDEX speed ON positions(speed);