Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30BC606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvC+mfJG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 450EC11240C;
	Wed,  9 Dec 2026 16:16:07 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CC8111240C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:16:01 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so626722f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 08:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796832959; x=1797437759; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8VMp9wBnTmgKWHJNDNaedy0shIdgff5wSH6JjrFZFDw=;
 b=PvC+mfJGRYPFJjnumC1oAI/wL6533WCUPP/yyKMwMnq+tqKjZvyVjqAGhTDWmp+890
 4Z18pyE2knvxYGmoVUIC+d7JBtdxOPzlEueAAvkJbmSFs/TmpnPGehi/5/lsa+wW0vFp
 7QBtNiazpsiA38PiQhs6jSxN1ArmWuWMp99OQsH3tpCBcRgjxjjuON5/oLGaak5Gs2kj
 SC6A89PP4+rntt8EyXnzRnUkEn99NYhYM5FgjI946c2aL7E3DU9qmIYGbIN4pasgGMRw
 ANAIwHn7g/DH1gROGYAOBVBIrlwoAokGijM8Gyk7OE1wbP3v/xihIYXX/x1nP1yhD0jG
 j2xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796832959; x=1797437759;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8VMp9wBnTmgKWHJNDNaedy0shIdgff5wSH6JjrFZFDw=;
 b=vFORmKvUUB5VrmZ5PcnxHQykIIsRdZhYY94sdNVw2K/86R/VMYjboTF2OInhL+P948
 mivdZ49tUVOugf4W0rAQ8UTNjEaOr7jugi/i4Ceowl4KCmL0/7TU3pgPS6aRaOX4TaHk
 eccleoqRjsLc7PAKVD+eWu8j8mg1rrCDk7VQB6dj325HEPx2mcGIHRNKOeiSsZMVFt6J
 f46/+Al4f98/BNLRKFR2crms3q7SfGJkVA8tW8U8BHBugPqKjZx93pKx4CQv6jzTM6e6
 tQLRp3jQSJmEuRx2Wswh3zKaQH6SfJCqG4WB4DkwRwx2NRjBsiIrhPJ30x8uJ24z62QB
 KmJA==
X-Gm-Message-State: APuU4Z9pFMwAk+Zr0xBbmd18AvAAaxDOYF7JXTMmKi1w3baB4xD5UTd/
 KF675qC9OhPsk29Ql7cXoQ9vleX6VVnKaL1CdHH3yDN8wRrOS8+UVFaG
X-Gm-Gg: AZFdTZcsHY/pA2O7VRMl4+sDu6Hik870Eq6Qm2MC5LU0Wq+xTj7ecKSr73JzvXhZgPT
 j1t5Vqb7+SDtaj94F9VouEROWJnZYVjdNy3CIyDasOM+jXc3EwCleuZqOWGPF11Bxf4XwGSSH2k
 LsloWjEQiBXuZPkpa2LdcbE8cYe5skjw1HsyM0X7ocxc3P4CiQ3hgcVinFwjIPK7s6kxGmdnSOh
 bT/tFkMECOugQBr5YiVc6bsmM2bC60pHSWo1+hM1VWQdgKl2SqZXDyOWx3f3vMnLENSGL9/gBo+
 XAHAO/tIhGQoMyTNHvCR48uzc6oP5FOWCaKuQCShCOABKeWclNo/xQ3uWgE54SSmPvTqwD0Ifrl
 bPlVvfeRXwaBM29VUyxSG46ANNXa1uJ5HeyLJjP3tjwSJQkknPNEVQASuTRgo+2VJuRptZUU985
 xqvtq4wZqbLTPZE3gmd44ZxjH0EMJ6wWWTXyufGqgOsbVBJIhtWV0iJLOud9Kc/ihpK97IIOJH0
 tWZWnHSNaroY5b0AA1ZSJHtvJsnntGCyAQtoU6iDOnSurXVYCOBanEc+b3DEIEWNQ+so6blj3eV
 gi2NlHuvB1Rhy6PSs0heXsD17E4vz5k=
X-Received: by 2002:a05:600c:4e8b:b0:4bb:6a5a:782d with SMTP id
 5b1f17b1804b1-4bc0ed1e1c4mr69282855e9.17.1796832959475; 
 Wed, 09 Dec 2026 08:15:59 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d99986sm47546595e9.7.2026.12.09.08.15.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:15:58 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/vkms: stop the composer before the vblank state is
 released
Date: Wed,  9 Dec 2026 17:15:51 +0100
Message-ID: <20261209161551.560226-1-oaroraetimis@gmail.com>
X-Mailer: git-send-email 2.56.1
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The writeback cleanup runs after dev->vblank is freed and calls
vkms_set_composer(out, false), which can put the vblank reference on
freed memory. Drop the composer reference in vkms_destroy() while the
array is still allocated, so that cleanup observes composer_enabled ==
false and skips the put.

Fixes: 45fbe4a3df44 ("drm/vkms: init vblank after modeset")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Changes in v2:
- Drop the drm_crtc_vblank_put() rework under out->lock. A put there can
  take dev->vbl_lock while the vblank timer callback takes out->lock,
  which deadlocks with drm.vblankoffdelay < 0.
- Link to v1: https://patch.msgid.link/20261209154734.552453-1-oaroraetimis@gmail.com
---
 drivers/gpu/drm/vkms/vkms_drv.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index 4458f063fd96..99bbc7436b0b 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -251,6 +251,7 @@ static int __init vkms_init(void)
 
 void vkms_destroy(struct vkms_config *config)
 {
+	struct drm_crtc *crtc;
 	struct faux_device *fdev;
 
 	if (!config->dev) {
@@ -262,6 +263,10 @@ void vkms_destroy(struct vkms_config *config)
 
 	drm_dev_unregister(&config->dev->drm);
 	drm_atomic_helper_shutdown(&config->dev->drm);
+
+	drm_for_each_crtc(crtc, &config->dev->drm)
+		vkms_set_composer(drm_crtc_to_vkms_output(crtc), false);
+
 	devres_release_group(&fdev->dev, NULL);
 	faux_device_destroy(fdev);
 
-- 
2.56.1

