Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BDE606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ypcrg3Rl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5B91112D12;
	Fri,  4 Dec 2026 07:59:52 +0000 (UTC)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0B4611244F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 19:16:01 +0000 (UTC)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so104031a91.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 11:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796238961; x=1796843761; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0KYRZFmFhSwTJP1LTEE6lbn/eZBNTHILT6+Vd37e/Z4=;
 b=Ypcrg3RlG5P3C0FYwmifGZqdzJ/1aGKUvL3yak7eeK34yPNP0639sbZrn+NAu9la44
 9Ltasecs5N1FuRUTEc/GSzW/OWwIR/VylOBpRTGU5ZJFburEpXMHZLN5HbWRLoAZfz0w
 nIQJ4TkZ7vNYN25xYC2p7vXlblwN3+Gp6OfvH5E6utDDQcZ8xlEZHcc3WUE6cH9kG+ts
 2mh8LTOWrDFiW1KDjdUbHmbPnsOAlnXlIlN/XDr59x4yB6tMbAsKJNsKhIJ8aYMfzGc1
 /ayAWf+OMMsu9fxjsIAqI5v7xixVgAPT2AeLXFWOOyG1QspSdETWpfJjIYYySE7kOEh2
 geSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796238961; x=1796843761;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0KYRZFmFhSwTJP1LTEE6lbn/eZBNTHILT6+Vd37e/Z4=;
 b=y5oed9O8HL0vFCN11AiBTwPeipsSpIULpqA4datPhq7lOgGHp3eBo6wRzhV3HAOnwI
 9cjs4lse8AZTsdDAU6Depey0xRCZtdm6ySk7MR7JcvHCJjIuulUPlIsDwDG9AhWb9Ezi
 pmxH5ErYlMHafNVMvhRIY5PAZbj/Js/J6ys6/BATE3xrTgooeGKd+oLbRsfc1kOE3JQB
 MUsVFUO2y9yZTvyG1jNQxmh0mXZRUb154r36EL5R20Zg4P/2laxuj3uN48+0D/HtgZrP
 0KOqbb2fi8emEP83YCgNq1zOz5QNu6IhAOg39wA9foTr/1xw/3xXuunuz7OHOZKxYM4h
 YECQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEwBQ/RcQPnHsU546FPCjU6CHPZeBJMPiB3alrBOKEtLx4aq/hf/MJkyAGvr+XAAop6TsSdz4netSI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8ySfey1pjtmpkTZ2weH1fn/pJRE4FfIrhJN8oxM/kaWvBSuLab
 X76uz9rkhIz8GvoDFrxhBwlZBKCiheSL0Oe9T/tBiL/Pez+4WDyIpS0=
X-Gm-Gg: AZFdTZeKfcnYgaOE57FmTtuNNkJvs6GU59HMJBa1ZCSomuz+I79ydPcmWWuIKTfnXxS
 M9eLY9oZ0E3pvcjuFmzpdlJIFkhTfxHx4KgZcvo7Px6m7OTj4cFtE/uh87flVPg4Q1TJt8a7b/R
 5U81DCzfN+arxX2B7GrFIl+BkLCOR6hJ1AzpA3rOfjiYW48KP/1NHWKae7XaLw5kQjLlRcfRlt/
 gBtBduZacq3ptvIILUEUid75VzE2b4mQ9BIw4WZz7CQK31HwHn5DcHBl32p2PAl90g0/Mk/zF0M
 9Y67W9d6Q/RSMLLaw9nQ3ORRclAEl06DTt/6MSm4qcVHjnLPXBntj8Uf8Oj3YGTlsXzoFolK43a
 6qT44NQFBTC6SviwI/PgMXPog/gYPhnRiOk9xiNjSGyVW+zroqIjYad3tZ/nSjNpk7kqA7033iZ
 Q+nEjdv+veJQGmnTDkj4PkDIJgpRjLnm9tG+JWdCKMzl4eXBTEGuGok5XQUS8rYJAB5MUH5QUOr
 9lWKTQ/67Pt9kTKF1nWUp9B0x1Z0bN/z85S1H/aq8YxLua+vHojGsYEq3M=
X-Received: by 2002:a17:90b:5887:b0:3ae:3e9b:5265 with SMTP id
 98e67ed59e1d1-3b41c93c24emr26877500a91.26.1796238961284; 
 Wed, 02 Dec 2026 11:16:01 -0800 (PST)
Received: from localhost.localdomain
 ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d10d06sm496084a91.3.2026.12.02.11.15.58
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 11:16:00 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sam Ravnborg <sam@ravnborg.org>,
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/ingenic: Unbind directly when the IPU port is missing
Date: Thu,  3 Dec 2026 03:15:55 +0800
Message-ID: <20261202233911.cc464592b027.ingenic-drm@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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

With CONFIG_DRM_INGENIC_IPU enabled but no IPU at port 8,
ingenic_drm_probe() calls ingenic_drm_bind() directly. The remove
callback chooses its cleanup using only the Kconfig symbol and calls
component_master_del(). No aggregate device was registered, so this
does not call ingenic_drm_unbind().

The clock notifier and DRM device remain registered while devres
releases the register mapping, clocks and DRM device reference. The
notifier can subsequently refer to freed driver data.

Tear down any aggregate device first. Its unbind callback clears the
driver data, as do failed bind attempts. If driver data remains after
component_master_del(), this was a successful direct bind and needs
to be unbound explicitly. This also handles an aggregate device whose
components have not bound or have already been removed.

Fixes: 3b5b005ef7d9 ("drm/ingenic: Fix driver not probing when IPU port is missing")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on drm-misc-fixes-2026-11-27.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1;
baseline and patched objects built without warnings.
Both CONFIG_DRM_INGENIC_IPU=y and =n were checked.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d8798d1946249bb3d1305817ff29e..cf7b0f914fc37bf7648d4d35c856911ab3c2e30c 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -1480,10 +1480,12 @@ static void ingenic_drm_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 
-	if (!IS_ENABLED(CONFIG_DRM_INGENIC_IPU))
-		ingenic_drm_unbind(dev);
-	else
+	if (IS_ENABLED(CONFIG_DRM_INGENIC_IPU))
 		component_master_del(dev, &ingenic_master_ops);
+
+	/* A direct bind is not torn down by the component framework. */
+	if (dev_get_drvdata(dev))
+		ingenic_drm_unbind(dev);
 }
 
 static void ingenic_drm_shutdown(struct platform_device *pdev)

base-commit: bf57105b00e32d37b666c029c8c6b8708391da20
