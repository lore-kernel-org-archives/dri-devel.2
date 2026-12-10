Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB25606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 01:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VmlN8tYa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BEBE10E027;
	Thu, 10 Dec 2026 01:23:47 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1435B10E027
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 01:23:41 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-385d8a00598so2298870eec.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 17:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796865820; x=1797470620; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YQkI1CM3tCjF4Er3stj3oMGpbYjCTh3nE97ZhjespEU=;
 b=VmlN8tYa5tX10QaCnI03HHE4JjtCJ1y1qELzxu4B/lex3HshjBPLc6LAoeX1mXAUw4
 YqY9bOUDY9uBTNAfoNSia3orV61qoVto6+APHPEjnttxRtMYdwXD/epRQPTnH7IBoDWu
 ygxvJUNy1L1pM9s4XCPqWcEvvvn2MoHuS9ggpq4pAJ7FzZh1ie1/kqoljJ0SaSHLf7ef
 60y4cVxr9SJ0jP7PsKvvrv7LQo0OLkotql1Yt3v/tRcSw7VpOATVZsTAAJvQQb8VXzjc
 iA0caqI260+5FougHXwA37jmrwkbIU0ZZdTQkjweZd1vE1oERrJkIc2Ki/BRKa05tJxa
 Sd/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796865820; x=1797470620;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YQkI1CM3tCjF4Er3stj3oMGpbYjCTh3nE97ZhjespEU=;
 b=hE1G6vSQtqikcV6siWAIVt7eXBjptQHV+2uXs4IQhcYh7fgZvEBs9zk+P2ae9Gxjrk
 BMzCZybO80Auu8ghZVYWlUyHOSDgFcZVT2Lg/wp4CI3H8OedNd4GjFMLkRbGj2ZMEI8S
 KQSAGskztCXm2xKX8+IBvfjdLml+kxfk68yPloQWLn0EmOBIFQtzofgVvoroU1kcjE+L
 myP0WA8ljPb2rz6q2dAXmlg09Xp5S4OnYao5uvno0rZWb5EjUApPHcPjPHoecgYCVovr
 JkOKXDJdkUqVIrylSsEgL6P096f3F7/tv4Z8z/DqiyHDOu5V2T4jKWDER050kNnEY5lL
 qt0w==
X-Forwarded-Encrypted: i=1;
 AL+hErG3c35bJI/YXkii92ui44ZGu+Y5e5BqslYa5oJVGIi7asOrENPTrzwN3D3VB/8CSVAwvGtcCfye3hk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHRvq1bq7VOoWxSrqJyQu3Xp4zMuD1ScpJ/zFQKYDF2GIX9Sl9D
 2aXExzRZgWFkl838RxQHpRtDMopmw0WJDfYQk4/8A58cUrwiWldF3Weu
X-Gm-Gg: AZFdTZd1ydDU6YUAmEsx+zfAmEfwKUPIm2EmQdbbP73XCWGxWzbTkOJLl5f9qoVwz2V
 TX1Aq342XCqRhw9AJgrfjtqD7sNiTnTQx6iQXjj3PTv1Eh8CJ0RtUQ0jY/t1f6/4+xRwLCYIToe
 s2/dlWCp+XxH2jJzaU1KVrBTfc/5wAKHeImxtmG5zWA9mnlLkKE4JedeaTtUZdkU1FmUnvo023F
 LNUZ+/sAj/RJ3zNMHUaZ4q6OpT7TcSB6s1AuR+9Lp6ave+p+wbMArA8Du6/rUAd8+usmZB0Rmn8
 xk8XU+Qnt3CPltBC2w2a10BUxzP5+6hv9RR3ojG8f8Kl6zMXe2B1bZOKpesk6NCnnJGQgFWIteg
 MAnDheekjP7p86Ln6O9+pBsKiT9jid06nAj54tI5MyteP2iJTxT3gspc5yKkHYpxbZMZZ/3gI8p
 X+waHoxISRFyxvNwOwKgdH5CJioVqReJdCgrODI4z9zDUbTMSo831AvnOmrClz0sgPn4qUtQKJJ
 DlYkrch7oE3TiLNYHvTDhNqBTCJ0wvxUIuUdzye50n/OBjq02JgVB06RxRM2WFdERApwjk0tPbS
 Z6Edt62UW+Y6PNV/fijKNdfbmT7dTLo/nYBmU8W8enaqHGLrNXxypXEGkWgJbxWTwQug
X-Received: by 2002:a05:7300:c00f:10b0:375:e4de:96d3 with SMTP id
 5a478bee46e88-389bc39c3bbmr4881649eec.31.1796865820057; 
 Wed, 09 Dec 2026 17:23:40 -0800 (PST)
Received: from localhost.localdomain
 ([2804:1254:81d0:db00:35c2:f177:4d81:dec5])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef6b06bsm13763675eec.12.2026.12.09.17.23.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 17:23:39 -0800 (PST)
From: Gabriel Gama <operatingsystemsdepression@gmail.com>
To: patrik.r.jakobsson@gmail.com
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 Gabriel Gama <operatingsystemsdepression@gmail.com>
Subject: [PATCH] drm/gma500: Silence unnecessary backlight log
Date: Wed,  9 Dec 2026 22:22:54 -0300
Message-ID: <20261210012254.23577-1-operatingsystemsdepression@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LVDS backlight logs the PWM value every time brightness is set,
even if it hasn't changed

Move the message to debug level so routine brightness updates don't
fill dmesg

Signed-off-by: Gabriel Gama <operatingsystemsdepression@gmail.com>
---
 drivers/gpu/drm/gma500/psb_intel_lvds.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/gma500/psb_intel_lvds.c b/drivers/gpu/drm/gma500/psb_intel_lvds.c
index cd882786d946..a70d0373fac9 100644
--- a/drivers/gpu/drm/gma500/psb_intel_lvds.c
+++ b/drivers/gpu/drm/gma500/psb_intel_lvds.c
@@ -149,7 +149,7 @@
 		  (max_pwm_blc << PSB_BACKLIGHT_PWM_CTL_SHIFT) |
 		  (blc_pwm_duty_cycle));
 
-        dev_info(dev->dev, "Backlight lvds set brightness %08x\n",
+	dev_dbg(dev->dev, "Backlight lvds set brightness %08x\n",
 		  (max_pwm_blc << PSB_BACKLIGHT_PWM_CTL_SHIFT) |
 		  (blc_pwm_duty_cycle));
 
