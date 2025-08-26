-- Sentiment distribution
SELECT airline_sentiment, COUNT(*) AS total
FROM tweets
GROUP BY airline_sentiment;

-- Airline sentiment breakdown
SELECT airline, airline_sentiment, COUNT(*) AS total
FROM tweets
GROUP BY airline, airline_sentiment
ORDER BY airline, total DESC;

-- Top complaint reasons
SELECT negativereason, COUNT(*) AS total
FROM tweets
WHERE airline_sentiment = 'negative'
GROUP BY negativereason
ORDER BY total DESC;

-- Top influencers by retweets
SELECT username, SUM(retweet_count) AS total_retweets
FROM tweets
GROUP BY username
ORDER BY total_retweets DESC
LIMIT 10;

-- Sentiment trend over time
SELECT DATE(tweet_created) AS day, airline_sentiment, COUNT(*) AS total
FROM tweets
GROUP BY day, airline_sentiment
ORDER BY day ASC;
