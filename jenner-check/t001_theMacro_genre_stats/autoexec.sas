/* cap input rows for the captured run */
options obs=100;

/* stand-in for tmdb_5000_movies.csv: same columns the macro reads (id, popularity, runtime, vote_average, genres) */
filename tmdbcsv "./tmdb_5000_movies.csv";
data _null_;
    file tmdbcsv;
    length line $300;
    input;
    line = _infile_;
    put line;
    datalines;
id,popularity,runtime,vote_average,genres
1,150.4,162,7.2,"[{""id"": 28, ""name"": ""Action""}, {""id"": 12, ""name"": ""Adventure""}]"
2,98.1,120,6.8,"[{""id"": 28, ""name"": ""Action""}]"
3,45.3,98,5.9,"[{""id"": 12, ""name"": ""Adventure""}, {""id"": 35, ""name"": ""Comedy""}]"
4,12.7,105,6.1,"[{""id"": 35, ""name"": ""Comedy""}]"
5,8.2,88,7.5,"[{""id"": 10769, ""name"": ""Foreign""}]"
6,60.9,140,7.9,"[{""id"": 28, ""name"": ""Action""}, {""id"": 18, ""name"": ""Drama""}]"
7,33.0,110,6.4,"[{""id"": 18, ""name"": ""Drama""}, {""id"": 10769, ""name"": ""Foreign""}]"
8,120.6,150,7.0,"[{""id"": 12, ""name"": ""Adventure""}, {""id"": 28, ""name"": ""Action""}]"
;
run;
