Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C88F606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMf+0pSV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EDEB10FFE6;
	Wed,  2 Dec 2026 09:30:33 +0000 (UTC)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A37010F7C3
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 11:04:58 +0000 (UTC)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f04fab527eso86901645ad.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 03:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796123098; x=1796727898; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tNzP2Cbz4pA3Ba7D8KwRcPS2uw0/kyffMbbVrdzRO2c=;
 b=AMf+0pSVACfTtAnW0mkY0bg0iRJbIDC+TkZAq1QpumLIuzW3+34ggYZdAeAaGYrwt6
 UYZhZtP5bLZz+NLO4uWw3NmCISdPOZQEV4Ym9mou2mX9fb0b2IDFbWsN6bQKkt9tTRRm
 TdPjuwPruERDBPE1V0JMn1rNVDaMTvJ/wEGOdOwLbmUTm2Jf6+YNbR2QojUj3B3/KUe0
 6pU2PblxdsELBk+CWNBHzfLpwvxkVHs5kyA2mGzvs+2TWMJ2ZVVGVNCdQ7kR4e/eFflR
 Bvm2RJPweKtgPvhEul1AFhZOHV/4AEGaDgzuhh4L4L4zntccrRvDfxO7Fkf42GHtA85Q
 UlRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796123098; x=1796727898;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tNzP2Cbz4pA3Ba7D8KwRcPS2uw0/kyffMbbVrdzRO2c=;
 b=qEnwvnx2w2ZxXh/t+h7+c71tK6u/HIzl3wIyPRj8/eGT6/04a1wI/b7ch24LZhivZc
 WVt2nfJKvwOgeYTyAII3pH/5mUBBsz51V4EAEi80rBziCe9nyUPTuJuLyQdnw5eUe88g
 zPy2uQsyMcZzCdyI5QOuZrhzWLnDzimbqJVLys4g4Gu25R4AiPTq/EHIgJ2Vsr3dKEQD
 pvrq9hihj2xC46EoNZYxgO49fg8DSweXi1FVkGS9BRIi9fDFAOCWZjHelBBuH+6LQVAW
 68bPSqEUv1+1FqisOozCHIikCndbLKV4oXymQtC6Di1zkmlzXmxqp5/Lwha1r5LekjXs
 3EXg==
X-Forwarded-Encrypted: i=1;
 AL+hErGTP83HlY6Foisfasj1uLMwrrsvCRboIscLfs96Udha6SUaRgsYQ2APM1qaiB4F6XAPa2bOmQI2EVA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9l8r/Tq3F/Zgjvn5gDrzDTngFc4PjPOzM8mU3bnuvxUBxAwc2U
 39jnbEW3/M7YPLSE9TKyGE66yHNxiMhdqKa/4h1FEMtGJeHT0T3Dwcv0
X-Gm-Gg: AZFdTZcY1YCaHzLy6/Jt2NG0ezpD3sfG/O0bsVzlHx0KaMnUJVLY3+7nStZjmknedhJ
 /T2q8L+gBSHxJ3/jYsnm7+WtWwPl/dLRWQAFJKl9WfxJCDjur6KdtQNGrmzHjWwcxI649vd5KKL
 pfl5T+pW6GwW07UM0GehtuiL47F2GKfZroivDcXMy7y+j1Z8ZRPR9rENP2qZDmwYMaat0Pnmqqc
 Qt74VAEPujm12hSgpt4+MUr8vkHwwN3EpwQNWELNrKUjGy1+gX2M+8MPkt9kNA9bQ8kxxTnySus
 JpPELRC256txf2HdloV9FocTB8laWOZPvUgt53JiLDQMv268XMYBoy2OTXAIvtj8fYB8iIx7IRO
 6ZgweJTkQloktzGSXA6VNV0KmpNOpTbdDcHMTS+DMKeFNMzbsXwBUQfEvdYZWqLEjath4aIoUYB
 5q8VvIOyRMd1nY605ukQkNqtD8pg7qQe6Lpsy3IviO7fPDeIZliCk+2PUwtZUUA9HSp3QCzJYs4
 wySW8bSkv1ACo7/jmo5pzaH08YSWi52SE5bptD/YPK8/IE5Kjy/vJtqeeKBcCDrqHaINYtaC/SK
 fXsQAvAdamUA+eMwK8aWO4XfrZpqVi/63uKzw+75GZ8MKs6T34iduJCFS0uxdh84qlCAmTOkew4
 5Ehr48hlsH+VYMMlTpvhcJgHIdeXl
X-Received: by 2002:a17:902:e847:b0:2ef:cf8a:622f with SMTP id
 d9443c01a7336-2f03f1cf5d7mr387205125ad.17.1796123097510; 
 Tue, 01 Dec 2026 03:04:57 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net.
 [36.226.254.86]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0b8a43768sm123705455ad.31.2026.12.01.03.04.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:04:57 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Melissa Wen <melissa.srw@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/client: limit cloned connectors per CRTC in
 drm_client_pick_crtcs()
Date: Tue,  1 Dec 2026 19:04:53 +0800
Message-ID: <20261201110454.893486-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
In-Reply-To: <20261201053831.878886-1-rongh7426@gmail.com>
References: <20261201053831.878886-1-rongh7426@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As Sashiko noted, the fixed limit of eight cloned connectors and the
warning came in with d81294afeecd; before that each CRTC's connector
array was sized by the max_conn_count the driver passed in. So this
should carry:

Fixes: d81294afeecd ("drm/fb-helper: Remove drm_fb_helper_crtc")
