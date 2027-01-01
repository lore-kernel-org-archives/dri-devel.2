Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F73606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbCEd5S/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EA6210EAE6;
	Sat,  2 Jan 2027 10:50:09 +0000 (UTC)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDF6A10E1B4
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 08:05:03 +0000 (UTC)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-ce3ef8368d2so4909760a12.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 00:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798790703; x=1799395503; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pZjQLYIF/I3Gct97SHpKNKbQqqdrMcu2Q1jstzOV9aM=;
 b=BbCEd5S/zMWY+FaYrGCZLhDA5qcFRjCRTFz+q1QogyzvUqfs1aj4dIH1RPohziP85K
 tjhTJDd7e3g8F2kwWUPzZ1nZniFiyT7r5G8SRx+ZlPlm+DUh7rJ+KAEbtqJjKC7qorYE
 6NLfxEIrXbDBoTTRQ61EVgTkyzv0O1ZtE81DipphkH0dSiW7pyr0uwwrSpS4NbmNcm/B
 DaoXn9V6+d+piqWeh7/3dfRYcl4bGdsxnRbsuVC6ZNoyOZttjdiIxMbzTIaL9TAYvbze
 oIAamQn3oY5HTqneoBHAw+ddBPcGNaMo3DsiylSPbZJ8Yv+zBqRNQItmx3fYRw3xcCNb
 Yuow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798790703; x=1799395503;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pZjQLYIF/I3Gct97SHpKNKbQqqdrMcu2Q1jstzOV9aM=;
 b=EsNBEoOs49hFSwmaP4jfx/NKky0xSkLKfqAehuau7Iqb1hiwEQD5pHY94kblK29OPr
 QV7hwRj/rH537yNyMhoy+Qsaidc6RLHYf06Oz1XcrjhRUa3FiEhz6tAeVYnw1wBQkZCg
 a1XrUnqYFU9ZnlltP0QjX5pk7BBLKkTmUYzjvlWuPUZh2uh7nF3qPvRJ58Vx9BvfsBpU
 m15LTmMJ6wQD0ES6ABWOgdSie3IBQJMqMDX21rZpTQGD8L8T8/BSpjDsyYmQ3uvvjXgL
 1DkP04UWduLEp7Hk029+ui4rvgUe4OByLgrnieEVQZ9euhqvaa9p/CzIHr2GyGwVOdmp
 tubw==
X-Forwarded-Encrypted: i=1;
 AL+hErGC+T0d2Wauq2R2w6322ZzJSA7y/1Aln0U9GuNjjAhnhFu5wKExrXT0i6WZfgqTWMs/Y+QnRF8tHLo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH4dIr1+xFNqmj43YW+kp/qfk4RvuarayS3zQKFQOZiPwvBCqdc
 uj65karzQMtE4y3u2ibzL1aVwTASwpDqDhKt3EqQFMb4zyEPEkn3xklX
X-Gm-Gg: AZFdTZfdeMtw5y72eCg8AtxaUbIXHz5VOgBPp1CQVDWOmmhya7rJKQWpNR0MaDiAjkd
 a7IrJuB846TSDyoBdR4j5qlJ0RiWTovt5XmyiuAzUxf04Wp6cKVxGQVH5+f9SoSmekAqqhwe7yr
 zB2Ues8mHV730rbPC99qCeRUDI9yJHQzT8/HAlFNmjkgWBGrquI6qb4WElX1PTB2zGq1FXtDoir
 +a/wnqpSqWvH+aSCuigZpFp3u36q/YU6D5lrbEIh7v2Bj6azaPXdrRcjFjxJHVdQ7R6SdBtVUc3
 PhzgLY2zIAYgiwhyltEJiBjJP/t91aPiw/elq7a9XTutHtG3SBnMOHV/AcWZI9EdEM9zns7tMKS
 N2Uglul3el6dVp5rnWFZ/5VrviQvvO0M18ynSegaOS5DMMTvv/B5dwz4o67FVCjEV59DUY1tTMC
 SVPrtImktN0GIaX5JqrNmYXyqD6TwW3KN7UbTS/Ov9YUrUj8CxD1ug+Tz5T7hgrc/g8WA0d2umM
 N/VZSmpoGXX0dAqrlQbUS43jw/5KklyWS4+175lo6abE6ZtvRWSKMafhRNvogc7frMJwbQHcTLa
 5kKcew3q8+ru//vzPJmrbQjFDWRfvULZhpkx7f1QptbExA7LfKCm39DRMYu6GI+PYX866Ud/yvB
 E/T1isfXQc+c/6Yva2RHBAer/UmaAyrWTxKcKBYPmrkB9Uq21zKZ8cMJuAZXJ/hrEI+d1w74hto
 3GqDEKBSiGSaLWYQ4Gcg==
X-Received: by 2002:a17:90a:6c96:b0:3bc:4f6f:e42 with SMTP id
 98e67ed59e1d1-3bc4f6f1496mr6211030a91.20.1798790702932; 
 Fri, 01 Jan 2027 00:05:02 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([89.167.172.7])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb815599a7sm60554951a91.5.2027.01.01.00.05.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 00:05:02 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: deller@gmx.de, mka@chromium.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org
Subject: [PATCH] backlight: pwm_bl: Use the interval count for the linearity
 check
Date: Fri,  1 Jan 2027 17:04:56 +0900
Message-ID: <20270101080456.2304-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pwm_backlight_is_linear() divides the difference between the last
and first brightness levels by the number of levels. This
underestimates the slope and can cause a linear table to be reported
as non-linear through the backlight scale attribute in sysfs.

For example, the AM3517 EVM has 11 levels from 0 to 100 in steps
of 10. At index 6 the driver predicts 54 instead of 60. The error
of 6 exceeds the allowed margin of 5.

Divide by the number of intervals instead. Use a divisor of one for
a single level, where there are no intervals to check.

Fixes: c0b64faf0fe6 ("backlight: pwm_bl: Set scale type for brightness curves specified in the DT")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
I used Coevon to trace the scale calculation and Codex to help find
the issue, prepare this patch, test it and write the description.

I cross-compiled pwm_bl.o for ARM and ran the extracted C function
before and after the change with brightness levels read from the
compiled DTBs. The AM3517 EVM and Dserve DSRV9703C tables changed
from non-linear to linear. The Anbernic RG Nano table remained
non-linear. A single-level test still returned linear.

No hardware testing.

 drivers/video/backlight/pwm_bl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/backlight/pwm_bl.c b/drivers/video/backlight/pwm_bl.c
index 3ad71ee36..8b2818eec 100644
--- a/drivers/video/backlight/pwm_bl.c
+++ b/drivers/video/backlight/pwm_bl.c
@@ -377,7 +377,7 @@ static bool pwm_backlight_is_linear(struct platform_pwm_backlight_data *data)
 	 * as (max_val - min_val) == nlevels the error at max_val is less
 	 * than 1%.
 	 */
-	unsigned int slope = (128 * (max_val - min_val)) / nlevels;
+	unsigned int slope = (128 * (max_val - min_val)) / (nlevels - 1 ?: 1);
 	unsigned int margin = (max_val - min_val) / 20; /* 5% */
 	int i;
 
