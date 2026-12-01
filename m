Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E99A606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HbrwjleF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67D1B10F695;
	Tue,  1 Dec 2026 09:10:47 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF43E10E90E
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:10:40 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so55123465e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 01:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796116239; x=1796721039; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jtZf1I3dOhANNN6uCJa5hvEKLnpI6AQWpL4vAAFIpdE=;
 b=HbrwjleFGerMvrn0wCIPfh6o1PUPcsICga40oPqqiRYX2QRjATUxjUZRX2gYlfDVtT
 Mujb3udlmB6QiuhzERx1pxGqSZoKFUlO54Nvx+qKPro86xuo/Yopwe/mkGkAoTRAvSNo
 aZ7xZIUK6Fh8t8a92WucbQRaE3QRe7aUoDG82JI25BHkO5d+EqpkyYCUzmpckX2fq+u6
 jOMsblQ90bgx+WvwTJovjabcQ/VIpiPpB6EvBPQFXKXYoTTnSqQcXvQEkRYNm5EKRoJb
 ilpBIvCcWloMpFzOZvGvdvL+Lref8Eyd7jwoV9KmZ3LFR2vWSpUyAk7USnxCTuc2qa1s
 WjLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796116239; x=1796721039;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jtZf1I3dOhANNN6uCJa5hvEKLnpI6AQWpL4vAAFIpdE=;
 b=OFuReN37lnlJFgvpmhyS9yspVlWxPXbOn7VyBk+wzTDfK177Lsg8pDkQID/vplEFfa
 7aa7uuYPGa60cSKXWLjqAbR4jJNzrwz3CQ1m2zvbYexGI1WSE4qJZCnofZTkUd3Dg2NV
 qnBIayfe0C+nE80YqHxe9hq6z8dKvi/pC1PE+7nh/Z0pNnzwkm8YkK1d3D9B4x9AWt7L
 g/ULkVP4kkz3W9n8XIDg/0hZYiBZ53v2GRdUENZ5pXwt/ubnjee9Eeo1amvThf3vulfi
 Y8tzBbCQ1grjCggpv60zIRnndLV20OMkjdcdIP7sjZ6xDYmt+b1MIHcV897AV2P4qdM5
 GUTA==
X-Forwarded-Encrypted: i=1;
 AL+hErE5pOQw3r6MEY5NEM9gnFNrgOVLGwoy/FQTU6ZNNS53ZDQrybmMpujPUZML2+LJpK0QhjgXjOp22V4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/nAkuDkC7sLeYLgdUdOuvSnb3FpTZQfJP8kaWZDKZQCE4ODrUw
 fy2lcgafhbs73S2q2mjRFRGAmh7dm0IkduimXRwjfNx8fcWlHc3Dw0PD
X-Gm-Gg: AZFdTZd8b8JKxkS5GYxog50FD15ONE2gKpME396RulvIaS4KvJpdjGRrrfZIuPu0KP7
 8YK+fqdSuR5qmPot8XndLBHcaQfxLQUzII63FNoxFJCf3rb3fXCCZOf/o2cxZorc5yIR29ag/v0
 eU5zuveAXCorRxFCuCMuZ3KvzO1qp9GF93OQ2Xq48IojA9EmVTOPgnMfvD0A4dmXKPQywJ7HRZg
 KwVODTxz1g8ipXP9HfxRMKG9rEUYZo8enFIzoQQzbQsqYKJoOk1oFn1VmaK68TaCT5V7P85q7jl
 qkzKucDlIsaczIXFa3ZLgfJqOd3y6P6hn7aoh9/xplgzMemSXO3l0Lt6aqZBygJetjotJBe6diL
 9CHhpiiVL8TZWoTbSiwOHrepp+fqj/ktR+npVaFArU7mAwhJjw90/QpILDgUWzw7b5fmLmSc2w9
 VibivoH03D6b/QhgHGOcPRHgO8atLfwv0h43tl/IUYLfDRAx/u4k+NoeNOGhWWd6UYtT2Q9HUIN
 9A9puxVCqMXeT9iLJTLqMs2pEsI5eR2GHSUGH2uz1WPGZa+hbihst8Ios3gaO1+1fBl+EgsaVo9
 PJk/5o568Aq3C66JeVteM1skHvc5W+VPKZFK9LuMsipMRfUXSBJnFq4c
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id
 5b1f17b1804b1-4bb8881dd02mr756341205e9.35.1796116238612; 
 Tue, 01 Dec 2026 01:10:38 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.116.4.158])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8533579csm846922165e9.2.2026.12.01.01.10.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 01:10:38 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Jyri Sarha <jyri.sarha@iki.fi>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/tilcdc: Fix the driver data used in suspend and resume
Date: Tue,  1 Dec 2026 10:10:36 +0100
Message-Id: <20261201091036.230021-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The probe stores the driver private structure as driver data, but the
suspend and resume callbacks read it back as a struct drm_device. Since
the DRM device is embedded in the private structure, but not at its
start, they pass a wrong pointer to drm_mode_config_helper_suspend() and
drm_mode_config_helper_resume(), and suspend oopses:

  Unable to handle kernel paging request at virtual address 3bd8be0c

Get the private structure and use the DRM device embedded in it.

Fixes: 3301302060da ("drm/tilcdc: Modernize driver initialization and cleanup paths")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/tilcdc/tilcdc_drv.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tilcdc/tilcdc_drv.c b/drivers/gpu/drm/tilcdc/tilcdc_drv.c
index 1d6c9a423a41..e82cb2686c5f 100644
--- a/drivers/gpu/drm/tilcdc/tilcdc_drv.c
+++ b/drivers/gpu/drm/tilcdc/tilcdc_drv.c
@@ -235,7 +235,8 @@ static const struct drm_driver tilcdc_driver = {
 
 static int tilcdc_pm_suspend(struct device *dev)
 {
-	struct drm_device *ddev = dev_get_drvdata(dev);
+	struct tilcdc_drm_private *priv = dev_get_drvdata(dev);
+	struct drm_device *ddev = &priv->ddev;
 	int ret = 0;
 
 	ret = drm_mode_config_helper_suspend(ddev);
@@ -248,7 +249,8 @@ static int tilcdc_pm_suspend(struct device *dev)
 
 static int tilcdc_pm_resume(struct device *dev)
 {
-	struct drm_device *ddev = dev_get_drvdata(dev);
+	struct tilcdc_drm_private *priv = dev_get_drvdata(dev);
+	struct drm_device *ddev = &priv->ddev;
 
 	/* Select default pin state */
 	pinctrl_pm_select_default_state(dev);

base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
2.39.5

