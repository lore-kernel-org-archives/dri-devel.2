Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A299606A334
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mANLrFtD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BACF310E56B;
	Wed,  2 Dec 2026 10:12:23 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38A6B10E56B
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:12:17 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so161920755e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 02:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796206336; x=1796811136; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H1BJxdI+0Y7rJrWhOoBFtgephOUUHqYvwoG8/+PM3zI=;
 b=mANLrFtDXdTTa6U8nZok/IaSgVjiVC81H+i2sTWEepJNygxkxPQjn4EiLgvv+7nn8F
 FxVw/RENmeAUdwoeaatrs7UE71eG2/XqbRflNoDzbCh6mguYMI/0CzRe9x62sFbAPSOI
 U9tWqedzISd8CUi0dYPlOBkfo360lvd1lOMIpX4wNqCkQsyX2mAD9oJ5y0ZPh0Rv7nta
 c25ofXoIDKHepnl82sj7zpKP3Kg7pEUnJHVyonGE3h2fHJBOc4LSm3jtIOCULv26s4Kc
 6A09WZyY58GI3rYkv8grDtxKxPyjRgeWij3VK7+JyiHNGg3eEWWF1auEbt4EsFXJVk5B
 cetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796206336; x=1796811136;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=H1BJxdI+0Y7rJrWhOoBFtgephOUUHqYvwoG8/+PM3zI=;
 b=h012LgKfLD/JsL2gSqCekmBBWwrWl6Fssu68JvUUsYUf2K4OCHWzkdfs6oro4aKJDv
 N2Qwn8l7krPfxTaLHvfY3/xk45LjNENn27G0VGpI6nMM37sQMWU5c15l1js10WZKRCvg
 y6PUuJfw0nPhYPWia2bDEsJu6XlhsVehOMeo6QxIZ9mslOg2X8gGJpy8I/nFYSQMfW1I
 XvFI8bArooEoOutLP8kwjUldJ9/4TI9YcfEoY3KRA6VYW2ST1irLk0+fIOFLxb0uF3B2
 k7XUHUA0vAfHFNm6RP9uAU9JbGOSX95Su4lehKrP/zp/i1iU9mu6x2updsXKf2146pcR
 nUuQ==
X-Gm-Message-State: APuU4Z/XZi2Yy5DSPap+za/cKfoxhB6VACRvYnGsCFdqe5pthzxSH9kC
 MOXjY3IOAXBPqUiL3eMyDg3iKY7jEyUo1rQmAkkT9beYnSr4HHv/BYv1
X-Gm-Gg: AZFdTZdcpMkdlUK3adwb2RcxeDgRbR0kslWEaEWJ2KLm2829gyngcLCp7AsCoj0KL5x
 MvnFoys/tq6jaKeAXc2cbrFA6WcwUF5ZrLuhogVv3HwmuugnnhKcXLi2xy0MxZ7x4NfQoSe/Zys
 aoqThf/lQ0i7sXDoGTQb1aLeaMt8yjTqc5Cg61XqteBMFqQtDpdu1xsUUR+/oQgeFpIlKkozNkE
 yHpWoFpWNxexL0b9X3piPqK+yDGLdEiZ5nEcOdqwqnmPT6ldwK+/CgWYVlv/RKfVFewtMcMN8YX
 wD/cG8/E7qljR0rOi6UdgN2E29OZFaQ6cVUwEl4xA0OyIClmpFnFhcfb8NmNoL925JSRrNOKA9q
 yUeq9Se83bbZy9M5rgj42LruznQ0V7eEickyBlSAI8QlbNZCLcByg+QoeDMwRAvOOnX8sKOeb+R
 06U3MjhwaOq7z2wp2xks6Ga5bEYNFVBTD5ZfmKJJGJ+AkEBAUiGAB7aeImiNA3NdE6x/fAdat6c
 eyevMxE1hnvnHzZeaGYxEY+HSw296xZuxiYwxXMpa+++eWQjz7fRydSALRkU3Z7QEDcqJ5rkIRe
 2QalEku9tm+VWF7uDDPUlyVh5Xovb37T48us7g==
X-Received: by 2002:a05:600c:6749:b0:4bb:5d38:259f with SMTP id
 5b1f17b1804b1-4bb8881099cmr748240285e9.12.1796206335600; 
 Wed, 02 Dec 2026 02:12:15 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906cdcc1sm704114235e9.2.2026.12.02.02.12.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:12:15 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 02 Dec 2026 11:11:56 +0100
Subject: [PATCH 1/2] drm/ci: re-enable the vkms cursor CRC tests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-vkms-cursor-ci-v1-1-ff0140820268@gmail.com>
References: <20261202-vkms-cursor-ci-v1-0-ff0140820268@gmail.com>
In-Reply-To: <20261202-vkms-cursor-ci-v1-0-ff0140820268@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both 6.18.63 and drm-misc-next pass the three subtests now, so drop the
skip and the three expected failures.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt | 3 ---
 drivers/gpu/drm/ci/xfails/vkms-none-skips.txt | 1 -
 2 files changed, 4 deletions(-)

diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
index 029bd4956e85..83346e60e211 100644
--- a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
+++ b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
@@ -1,6 +1,3 @@
-kms_cursor_crc@cursor-rapid-movement-256x85,Fail
-kms_cursor_crc@cursor-rapid-movement-32x10,Fail
-kms_cursor_crc@cursor-rapid-movement-64x64,Fail
 kms_cursor_legacy@basic-flip-before-cursor-atomic,Fail
 kms_cursor_legacy@basic-flip-before-cursor-legacy,Fail
 kms_cursor_legacy@cursor-vs-flip-atomic,Fail
diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt b/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt
index afcc09d1683d..e44157445276 100644
--- a/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt
+++ b/drivers/gpu/drm/ci/xfails/vkms-none-skips.txt
@@ -3,7 +3,6 @@ kms_invalid_mode@int-max-clock
 kms_invalid_mode@overflow-vrefresh
 
 # kernel panic seen with kms_cursor_crc tests
-kms_cursor_crc.*
 # kms_cursor_crc@cursor-rapid-movement-32x10
 # Oops: 0000 [#1] PREEMPT SMP NOPTI
 # CPU: 0 PID: 2635 Comm: kworker/u8:13 Not tainted 6.9.0-rc7-g40935263a1fd #1

-- 
2.56.1

