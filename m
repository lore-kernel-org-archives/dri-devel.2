Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0374A606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1oXsxG4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8193C10EC0B;
	Wed,  9 Dec 2026 15:51:57 +0000 (UTC)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A12210E4DA
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 02:50:59 +0000 (UTC)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f03eeda984so2711685ad.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 18:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796784659; x=1797389459; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Lp8S/7AAEn//zr9/EXv4nd1NBE8uVjCmH4mRTMZN9wY=;
 b=Z1oXsxG4Ie+FjLBVizR7EoZEq0ilmkwBVR7/nHWoQwNRNHEZ56BFHykx0Fm2VWNkFK
 D6Mf2CfcmWfxqs0+zL6ji09Xo0HxIuo/9h0xEdVQZoaDV4/sQ0bqUikH72+cN/LBjCOY
 eNd/ObC0iitRvj5CACrKeYrN7T3ozDDvD7u8MSi4qSfbIe4D92skmq2VUzWEldzlm7s4
 o7w16GtRDXrIcLOmoDCcSDLHvUQitmwX4PEeQtmzpj3xYVg2Ufls7UpwkesBgiJKiB0i
 iXohkPRvlBSoufBHQLKCklpW1upY25gJyro6XM9zVYHjW+W+y3sJd4JIzzvn/Tza3c29
 a97w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796784659; x=1797389459;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lp8S/7AAEn//zr9/EXv4nd1NBE8uVjCmH4mRTMZN9wY=;
 b=CTr5pZXJUGAmHgWaZJzHC1x6asU19Dzg6fSUkaX50kt4BZ0hXYJHxRkn/tvKsN1thy
 U5iG78Sbsb1nf2R2BW++pNzapbl/QJNQnoDVQc5B/4XMdxW99wFSog3mCGILb2+fgxLO
 KlrYZ9vhqrCELFJizRSN7s1MBygmCtUfp+xuoneWTtwyviQSapc3TyaaQiU9irvo0xxg
 bhLYITJ3C4o6HebJ3S1bDu3QEMDaRjijsbAVXNL8g8USFKroh+nGTdJAXyskMtfeeko2
 ymi/uzVbRqzX8Mi2b52EWzyQODwGmBCMZgSbFs9JdNu8mnXcqmj06w/KR8NvcstlKun9
 6Z7g==
X-Forwarded-Encrypted: i=1;
 AL+hErFv4w86fKjcawzO2PpfoVE7T3ZzXlmPDcY492QvSdDGoPOAz68JyQJwedroBd6Q7as66rjVHrQgZl4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGakY6r/tgr9/eRj8CPsSqg22BBYIRQSn6s6Eh/eiEf5VPHELUL
 Jza3EFSA6R5LEhJCBpVkJEab54TJDQFgSqrRy81/BCPyBs3+2TDZdm0H
X-Gm-Gg: AZFdTZeD7xG3DpOlKgNnT9vSUFbk+3nNvJwu8sbUDrmhiJwDk6Rvc507DEhm7uDYKS8
 jPo205IbSh4XuU0O/NK4DWLxZwo2nXmG49MZLWUByAoXjrejfrl90ONbmkZDxAP7P9SXyGrnWCq
 lljxxI36k0T2DFGGI95tP5fMOk0xyCRZmewidnUhIt1yrlXcCVUrCCONauJysWh/xOs9X7pg4mb
 03nh8hlLXzQ/EL8q/0B65I6msRXG1lqXRoaM2KM4L16Qq5BUagjbu8tETi3bp+m558SmsBTyAjG
 bwnvRSi9rjC8KOaiDMfoKBNS/A/ZC3wELyCIfAFHnpm5bUHhIpy3tGv68r6O4ozMXXFv6cBCxAU
 ZtPwQZw4f1EGzTu9WQipy2owWgtbiimePp0zPoj9hBmtMbiJ3EcHaYRiWuF0vMwAp+o5JCBcNK7
 bpPvxC8awkfR1+tLLKMXg7S8sjNp0KWy9iUWHDaIojNyCjm/5U8+7p35y0bfqxcbrdfl9Vp9+18
 uNoQKu6qWKtfWWbIqpfqoQ+k4XiWuTWR7JG0YrUfS0SMy6Fs26Oq6pJC5BGlv5zpvEcfw0jnWW+
 lmDsBFUuJX/eq3nJS1Grvn/AI9cgGCGLc7ex5NB+
X-Received: by 2002:a17:90b:5383:b0:3b5:3606:510d with SMTP id
 98e67ed59e1d1-3b86f0ef678mr1770353a91.4.1796784658815; 
 Tue, 08 Dec 2026 18:50:58 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b870ade415sm1541566a91.14.2026.12.08.18.50.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 18:50:58 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Liu Ying <victor.liu@nxp.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Dmitry Baryshkov <lumag@kernel.org>,
 dri-devel@lists.freedesktop.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev
Subject: [PATCH] drm/imx/dc: use raw spinlock for interrupt regmap
Date: Wed,  9 Dec 2026 10:50:46 +0800
Message-ID: <20261209025046.221514-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 15:51:55 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dc_ic_irq_handler() is installed as a chained interrupt handler with
irq_set_chained_handler_and_data(). Chained handlers run in hardirq
context. It reads interrupt status and enable registers through a
fast_io regmap.

Regmap implements fast_io with spinlock_t by default. On PREEMPT_RT,
spinlock_t is sleeping, so regmap_read() can sleep in this atomic
context.

Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
accesses are MMIO register reads and are atomic-safe. Behavior is
unchanged without PREEMPT_RT.

Fixes: 37571feb6c08 ("drm/imx: Add i.MX8qxp Display Controller interrupt controller")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/gpu/drm/imx/dc/dc-ic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/imx/dc/dc-ic.c b/drivers/gpu/drm/imx/dc/dc-ic.c
index 64f058a466e4..5357eed4cf3d 100644
--- a/drivers/gpu/drm/imx/dc/dc-ic.c
+++ b/drivers/gpu/drm/imx/dc/dc-ic.c
@@ -79,6 +79,7 @@ static const struct regmap_config dc_ic_regmap_config = {
 	.reg_stride = 4,
 	.val_bits = 32,
 	.fast_io = true,
+	.use_raw_spinlock = true,
 	.wr_table = &dc_ic_regmap_write_table,
 	.rd_table = &dc_ic_regmap_read_table,
 	.volatile_table = &dc_ic_regmap_volatile_table,
-- 
2.43.0

