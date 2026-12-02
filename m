Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3925C606A32E
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=c8CKvu19
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1322C10E452;
	Wed,  2 Dec 2026 10:04:59 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D436E112077
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:04:52 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so65140145e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 02:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796205891; x=1796810691;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8oA2xoEvuXrGHU98UfwVV/Lgag46kmukunR9dTr/sK0=;
 b=c8CKvu190hJ8tBb+7sptMjtmKHOMQeqc1VFcr2v5ZVMoO6foQ1Qq8rxv7tnRZokszY
 W8g3rSScgOFPnVc1qUP4yQ6eBklbaV5Ojob18mQ/CGULm6wPp2nm/WkYaRB5wSUB/gRl
 oUm1urxD9c6XA7FoEwtzjJBOwWmJ8bje83Luw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205891; x=1796810691;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8oA2xoEvuXrGHU98UfwVV/Lgag46kmukunR9dTr/sK0=;
 b=rbhcRGdsjDNlYjEVOwYayPoxaPTTLOhttBKanPCXIpYpR4cNcqWHIMYWA4hP9V2jZI
 ztQKdQVs37g4CYPOgLHoaI78FUiTekHSE23Vy9FfYkE0HroB2gw79wNpxEZnefOveFEx
 UUc2KGOpe4fyt+LFMQT2yIkdAKkunTydIh5SaoeiT2SK3DnnfiDx4Ff0/4WG83HsX87+
 D7frHcqz9/K9MZvqQcfTI+TjwbbGeNdJDgSitE2HXFNd28cpkySWQNd7r+L7xaQp2OW8
 i6S0zEGqNow8oJNMhXAyqhmttQGpohtZXtXqfSYaz6tkZeq+3K7fXIvOw3OfbivS727T
 +2PQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHyMESdagX80SnLdafCE+KPoTiYJ6GuhCH48hG1J8Tp5eKDsnYYhf+Pru+dnAxFy6al3jKxjPUMDM0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+sD5gMlnzWTQyLCOtMSv/RJF1JMqW9rzYhP2VjxdB/e9u5zXtI
 9ZpYV0LiVnWgOEdnuwnjq3ygtT18w4GWeaxAor7/hQpY9HMdsmNfkL4jdDU9Ri5FLDI=
X-Gm-Gg: AZFdTZf575K0kTo0DtbDF8vQnFgKSfMwOZZVxxUq2w/hB9kiytrCyUlU90SIcfXczZf
 mTVyBxehYte1wLlHwZCpAQafNWL0kUnbtSJcOJ9g3nRZHvCdoIxcBtdlwONGYJl/qCa2f2PSpQw
 UiXqq5/5lkYWN2ngP/6bu4oJNOXB9HIhSNoOcz6r+G105+uOqnNPjy2s1udX0GY/M4t9T0hG7zQ
 TEU5pxWVXlc9iTcv+zkagJ0wy/USr4dNrBvMlCwM2YJ51ac66aj8u/+sZH1Z42zLbVXTZkOxxl+
 +spQ38eczZbgyjVSTZVpiMPrQ5Lf4bitx9lO3v1mOS/eCyF90b2kFEgsU1jakxgZx5+ldVQFuir
 XXBeLqkaq1koDo/kEjZgkmn/CFsqUXu3H3dETTyzdJWywjwcAjez/pTRvbVhdKoklTMMT5afunA
 YG84YYLKGMjX/+3Y8qwZgdE+pskeFoa4vNhI7tvL46gv+CUVqg98vnrQ/34Yx6Q9XpMIlXUVely
 14Qt2pliAS0Wo13+3v3yAwlGEa87xNucrtKMXpIlUXCLqx2a5fXsjDl/q7FuwYIw130SNbMUKOd
 VLfF7xD2paRN73FqWTQche8FEzEXNjWumKydv4i/O4FhhthYb8J3uXNUfA6feW6Zi9ZSGD8Gm09
 j8c9//VuF8q7gmDW001ZJ
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id
 5b1f17b1804b1-4bb88934652mr777367945e9.27.1796205891161; 
 Wed, 02 Dec 2026 02:04:51 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884911e3sm1337258585e9.6.2026.12.02.02.04.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:04:50 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
 Leonhard Hesse <leonhard.hesse@bshg.com>, simon.holesch@bshg.com,
 Valeriy.Yatsenko@bshg.com, linux-amarula@amarulasolutions.com,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] drm/panel: synaptics-r63353: Set the refresh rate to 60 Hz
Date: Wed,  2 Dec 2026 11:04:22 +0100
Message-ID: <20261202100443.565075-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
References: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Leonhard Hesse <leonhard.hesse@bshg.com>

With the current timings the refresh rate of the Sharp LS068B3SX02
is 65.77 Hz. Adjust the pixel clock to get 60 Hz.

Signed-off-by: Leonhard Hesse <leonhard.hesse@bshg.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index 685ffb2df37c..8c545e822296 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -182,7 +182,7 @@ static int r63353_panel_unprepare(struct drm_panel *panel)
 }
 
 static const struct drm_display_mode sharp_ls068b3sx02_timing = {
-	.clock = 70000,
+	.clock = 63861,
 	.hdisplay = 640,
 	.hsync_start = 640 + 35,
 	.hsync_end = 640 + 35 + 2,
-- 
2.43.0

