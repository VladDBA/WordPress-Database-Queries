SELECT
    CASE
        WHEN LEFT(IP, 12) = X'00000000000000000000FFFF'
            THEN INET6_NTOA(RIGHT(IP, 4))
        ELSE INET6_NTOA(IP)
    END AS ip_address,
    UA,
    username,
    COUNT(*) AS login_attempts,
    FROM_UNIXTIME(MAX(ctime)) AS most_recent_attempt
FROM wpkx_wflogins
WHERE action LIKE 'login%'
GROUP BY IP, UA, username
ORDER BY login_attempts DESC, most_recent_attempt DESC;