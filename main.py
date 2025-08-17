import tweepy

# Replace these with your X API credentials
consumer_key = "YOUR_CONSUMER_KEY"
consumer_secret = "YOUR_CONSUMER_SECRET"
access_token = "YOUR_ACCESS_TOKEN"
access_token_secret = "YOUR_ACCESS_TOKEN_SECRET"

# Authenticate with X API
client = tweepy.Client(
    consumer_key=consumer_key,
    consumer_secret=consumer_secret,
    access_token=access_token,
    access_token_secret=access_token_secret
)

# Specify the username of the account to fetch posts from (without @)
username = "example_user"  # Replace with the target username

try:
    # Get the user ID from the username
    user = client.get_user(username=username)
    user_id = user.data.id

    # Fetch recent posts (tweets) from the user
    tweets = client.get_users_tweets(id=user_id, max_results=10)  # Adjust max_results as needed

    # Print the text of each tweet
    for tweet in tweets.data:
        print(f"Post ID: {tweet.id}")
        print(f"Text: {tweet.text}")
        print("-" * 50)

except tweepy.TweepyException as e:
    print(f"Error: {str(e)}")