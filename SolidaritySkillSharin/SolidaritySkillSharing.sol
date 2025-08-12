// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title SolidaritySkillSharing
 * @dev A decentralized skill-sharing network where people teach each other
 * @author Solidarity Network
 */
contract SolidaritySkillSharing {
    
    struct Skill {
        uint256 id;
        address teacher;
        string skillName;
        string description;
        uint256 timeCredits; // Credits earned for teaching
        bool isActive;
        uint256 createdAt;
    }
    
    struct Session {
        uint256 id;
        uint256 skillId;
        address teacher;
        address learner;
        uint256 scheduledTime;
        bool isCompleted;
        bool isConfirmed;
        uint256 creditsAwarded;
    }
    
    // State variables
    mapping(address => uint256) public timeCreditsBalance;
    mapping(uint256 => Skill) public skills;
    mapping(uint256 => Session) public sessions;
    mapping(address => uint256[]) public userSkills;
    mapping(address => uint256[]) public userSessions;
    
    uint256 public nextSkillId = 1;
    uint256 public nextSessionId = 1;
    uint256 public constant INITIAL_CREDITS = 10; // Credits given to new users
    
    // Events
    event SkillRegistered(uint256 indexed skillId, address indexed teacher, string skillName);
    event SessionBooked(uint256 indexed sessionId, uint256 indexed skillId, address indexed learner);
    event SessionCompleted(uint256 indexed sessionId, uint256 creditsAwarded);
    event CreditsEarned(address indexed user, uint256 credits);
    
    /**
     * @dev Register a new skill that you can teach
     * @param _skillName Name of the skill
     * @param _description Description of what will be taught
     * @param _timeCredits Credits to be earned per session
     */
    function registerSkill(
        string memory _skillName,
        string memory _description,
        uint256 _timeCredits
    ) external {
        require(bytes(_skillName).length > 0, "Skill name cannot be empty");
        require(_timeCredits > 0, "Time credits must be positive");
        
        // Give initial credits to new users
        if (timeCreditsBalance[msg.sender] == 0) {
            timeCreditsBalance[msg.sender] = INITIAL_CREDITS;
        }
        
        skills[nextSkillId] = Skill({
            id: nextSkillId,
            teacher: msg.sender,
            skillName: _skillName,
            description: _description,
            timeCredits: _timeCredits,
            isActive: true,
            createdAt: block.timestamp
        });
        
        userSkills[msg.sender].push(nextSkillId);
        
        emit SkillRegistered(nextSkillId, msg.sender, _skillName);
        nextSkillId++;
    }
    
    /**
     * @dev Book a learning session with a skill teacher
     * @param _skillId ID of the skill to learn
     * @param _scheduledTime Timestamp when the session is scheduled
     */
    function bookSession(uint256 _skillId, uint256 _scheduledTime) external {
        require(skills[_skillId].isActive, "Skill not available");
        require(skills[_skillId].teacher != msg.sender, "Cannot book your own skill");
        require(_scheduledTime > block.timestamp, "Cannot schedule in the past");
        require(timeCreditsBalance[msg.sender] >= skills[_skillId].timeCredits, "Insufficient credits");
        
        // Give initial credits to new users
        if (timeCreditsBalance[msg.sender] == INITIAL_CREDITS && userSessions[msg.sender].length == 0) {
            // First session for new user, credits already allocated
        }
        
        sessions[nextSessionId] = Session({
            id: nextSessionId,
            skillId: _skillId,
            teacher: skills[_skillId].teacher,
            learner: msg.sender,
            scheduledTime: _scheduledTime,
            isCompleted: false,
            isConfirmed: false,
            creditsAwarded: 0
        });
        
        userSessions[msg.sender].push(nextSessionId);
        userSessions[skills[_skillId].teacher].push(nextSessionId);
        
        emit SessionBooked(nextSessionId, _skillId, msg.sender);
        nextSessionId++;
    }
    
    /**
     * @dev Complete a learning session and transfer credits
     * @param _sessionId ID of the session to complete
     */
    function completeSession(uint256 _sessionId) external {
        Session storage session = sessions[_sessionId];
        require(session.teacher == msg.sender, "Only teacher can complete session");
        require(!session.isCompleted, "Session already completed");
        require(block.timestamp >= session.scheduledTime, "Session not yet scheduled");
        
        Skill memory skill = skills[session.skillId];
        
        // Transfer credits from learner to teacher
        timeCreditsBalance[session.learner] -= skill.timeCredits;
        timeCreditsBalance[session.teacher] += skill.timeCredits;
        
        session.isCompleted = true;
        session.creditsAwarded = skill.timeCredits;
        
        emit SessionCompleted(_sessionId, skill.timeCredits);
        emit CreditsEarned(session.teacher, skill.timeCredits);
    }
    
    /**
     * @dev Get all skills registered by a user
     * @param _user Address of the user
     * @return Array of skill IDs
     */
    function getUserSkills(address _user) external view returns (uint256[] memory) {
        return userSkills[_user];
    }
    
    /**
     * @dev Get all sessions involving a user (as teacher or learner)
     * @param _user Address of the user
     * @return Array of session IDs
     */
    function getUserSessions(address _user) external view returns (uint256[] memory) {
        return userSessions[_user];
    }
    
    // View functions for getting credit balance
    function getCreditBalance(address _user) external view returns (uint256) {
        return timeCreditsBalance[_user];
    }
    
    // View function to get skill details
    function getSkillDetails(uint256 _skillId) external view returns (
        address teacher,
        string memory skillName,
        string memory description,
        uint256 timeCredits,
        bool isActive,
        uint256 createdAt
    ) {
        Skill memory skill = skills[_skillId];
        return (
            skill.teacher,
            skill.skillName,
            skill.description,
            skill.timeCredits,
            skill.isActive,
            skill.createdAt
        );
    }
}/
