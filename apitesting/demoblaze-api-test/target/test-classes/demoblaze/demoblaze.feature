Feature: Demoblaze API Tests

  Background:
    * url 'https://api.demoblaze.com'
    * def randomString =
      """
      function(s) {
        var text = "";
        var possible = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        for (var i = 0; i < s; i++)
          text += possible.charAt(Math.floor(Math.random() * possible.length));
        return text;
      }
      """
    * def setup =
      """
      function() {
        return {
          username: 'karate_user_' + randomString(8),
          password: 'password123'
        };
      }
      """
    * def testUser = callonce setup

  Scenario: Create a new user in signup
    * def newUsername = 'new_user_' + randomString(8)
    Given path 'signup'
    And request { username: '#(newUsername)', password: 'password123' }
    When method post
    Then status 200
    * print 'Response new user signup:', response

  Scenario: Try to create an existing user
    # First we ensure the user is created
    Given path 'signup'
    And request { username: '#(testUser.username)', password: '#(testUser.password)' }
    When method post

    # Then we try again with the same username
    Given path 'signup'
    And request { username: '#(testUser.username)', password: '#(testUser.password)' }
    When method post
    Then status 200
    * def resStr = karate.asString(response)
    And match resStr contains 'This user already exist.'

  Scenario: Correct user and password in login
    # Create the user first just in case
    Given path 'signup'
    And request { username: '#(testUser.username)', password: '#(testUser.password)' }
    When method post
    
    Given path 'login'
    And request { username: '#(testUser.username)', password: '#(testUser.password)' }
    When method post
    Then status 200
    * def resStr = karate.asString(response)
    And match resStr contains 'Auth_token'
    * print 'Response successful login:', response

  Scenario: Incorrect user and password in login
    Given path 'login'
    And request { username: '#(testUser.username)', password: 'wrongpassword' }
    When method post
    Then status 200
    * def resStr = karate.asString(response)
    And match resStr contains 'Wrong password.'
    * print 'Response incorrect login:', response
