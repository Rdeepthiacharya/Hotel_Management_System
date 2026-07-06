BEGIN TRANSACTION;

CREATE TABLE IF NOT EXISTS "admins" (
	"id"	INTEGER,
	"username"	TEXT,
	"email"	TEXT,
	"password"	INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "bdetails" (
	"id"	INTEGER,
	"name"	TEXT,
	"telphone"	NUMERIC,
	"address"	TEXT,
	"email"	TEXT,
	"room_type"	TEXT,
	"number_of_rooms"	int,
	"other_facilities"	TEXT,
	"arrival_date"	INTEGER,
	"departure_date"	INTEGER,
	"status"	TEXT DEFAULT 'active',
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "factdetails" (
	"name"	TEXT,
	"desc"	TEXT,
	"image"	BLOB,
	"total_slots"	INTEGER DEFAULT 1,
	"available_slots"	INTEGER DEFAULT 1,
	PRIMARY KEY("name")
);

CREATE TABLE IF NOT EXISTS "rdetails" (
	"name"	TEXT,
	"desc"	TEXT,
	"image"	BLOB,
	"total_rooms"	INTEGER DEFAULT 100,
	"available_rooms"	INTEGER DEFAULT 100,
	PRIMARY KEY("name")
);

CREATE TABLE IF NOT EXISTS "users" (
	"id"	INTEGER,
	"username"	TEXT,
	"password"	TEXT,
	"email"	TEXT,
	"mobileno"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT)
);


INSERT INTO "admins" VALUES (1,'admin','hotelelite01@gmail.com','admin@01');

INSERT INTO "factdetails" VALUES ('Unique Dining','Enjoy a unique regional home-style dining experience prepared with a local touch. Our menu includes South Indian, North Indian, Italian, and Chinese pure vegetarian dishes, giving guests a chance to enjoy a variety of flavours during their stay.<br><br>View our menu to explore the available dishes.','/static/image/imgd.jpg',80,71);
INSERT INTO "factdetails" VALUES ('Private theater','Spend quality time with family and friends in our private theater. Enjoy your favourite movies, TV shows, sports, and games in a comfortable and private setting without outside disturbances.','/static/image/imgpt.jpg',4,2);
INSERT INTO "factdetails" VALUES ('Event Spaces','Host weddings, conferences, meetings, and other special occasions in our event spaces. Our venues provide a comfortable setting for memorable celebrations and professional gatherings.','/static/image/event space.jpg',5,4);
INSERT INTO "factdetails" VALUES ('Aloka Spa','Relax your body and mind at Aloka Spa. Our spa offers a peaceful environment designed to promote relaxation and well-being. Available treatments include Ayurvedic massage, full-body massage, herbal body wraps, and full-body mud masks.','/static/image/imgspa.jpg',7,3);
INSERT INTO "factdetails" VALUES ('Swimming pool','Our swimming pool provides a refreshing space for both relaxation and exercise. Adults and children can enjoy recreational activities, and the pool is also available for pool party bookings.','/static/image/imgsp.jpg',2,2);
INSERT INTO "factdetails" VALUES ('Cab','Our cab service makes local travel more convenient during your stay. Guests can arrange transportation directly and spend more time enjoying their holiday without the need to book a separate cab.','/static/image/imgc.jpg',50,45);

INSERT INTO "rdetails" VALUES ('Superior','The Superior rooms at Hotel Elite, Bengaluru, offer a comfortable and elegant stay. Spread across 378 square feet, these rooms combine spacious interiors with modern comfort to create a relaxing experience for guests. Extra-person and roll-away bed charges may apply.<br><br>From ₹10,999 per night.','/static/image/r1.jpg',100,95);
INSERT INTO "rdetails" VALUES ('Deluxe','The Deluxe rooms at Hotel Elite, Bengaluru, are designed for both leisure and business stays. These rooms combine comfort with convenient facilities and offer views of the pool or the surrounding city. Extra-person and roll-away bed charges may apply.<br><br>From ₹12,999 per night.','/static/image/r2.jpg',100,94);
INSERT INTO "rdetails" VALUES ('Club','The Club rooms at Hotel Elite, Bengaluru, are spacious and comfortable, making them suitable for both business and leisure travellers. The rooms feature stylish interiors and convenient amenities. Guests receive complimentary access to the Hotel Elite lounge. Extra-person and roll-away bed charges may apply.<br><br>From ₹15,999 per night.','/static/image/r3.jpg',100,96);
INSERT INTO "rdetails" VALUES ('Suites','The Suites at Hotel Elite, Bengaluru, offer spacious accommodation with modern amenities. Suitable for family vacations and business stays, each suite spans 840 square feet and includes a separate living area for added comfort and privacy. The additional lounge space can also be used for informal meetings.<br><br>From ₹17,999 per night.','/static/image/r4.jpg',100,97);

COMMIT;
