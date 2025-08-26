CREATE TABLE tweets (
    tweet_id TEXT PRIMARY KEY,
    airline_sentiment VARCHAR(20),
    airline_sentiment_confidence NUMERIC(5,4),
    negativereason VARCHAR(100),
    negativereason_confidence NUMERIC(5,4),
    airline VARCHAR(50),
    airline_sentiment_gold VARCHAR(20),
    username VARCHAR(100),
    negativereason_gold VARCHAR(100),
    retweet_count INT,
    text TEXT,
    tweet_coord VARCHAR(100),
    tweet_created TIMESTAMP,
    tweet_location VARCHAR(200),
    user_timezone VARCHAR(100)
);
