Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E2E606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gUEc7Csy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0126310E878;
	Mon, 28 Dec 2026 08:25:46 +0000 (UTC)
X-Greylist: delayed 443 seconds by postgrey-1.36 at gabe;
 Mon, 28 Dec 2026 06:36:44 UTC
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2E8910EA6F;
 Mon, 28 Dec 2026 06:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Y9
 3hbsjOoDN+M10I2ZHxJfYf/criJrKqpYNNTYEbcYE=; b=gUEc7CsyvvoCMOU2gZ
 4DIM3yYTAIwQohHJgalL2PjxC1jCrJt998WmeWSFDBsjbdaSlB+h16aNRnzfxc3r
 gZ2cD5cnO4hapHLN2BukUhbpKuYV01PJFNn3MurXEx9yLcTyl42mG4r/5Zn+G/nO
 BNFInJR/ZjyVR0PKWviebeHNc=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id
 _____wB3ZTfCATJr+GCASA--.45200S2; 
 Mon, 28 Dec 2026 14:29:23 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com,
 hverkuil+cisco@kernel.org, gregkh@linuxfoundation.org,
 sakari.ailus@linux.intel.com, j@metarealtyinc.ca, i@seaslug.moe,
 arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 13/13] drm/atomic-helper: hold modeset locks while resetting
 modes during resume
Date: Mon, 28 Dec 2026 14:29:19 +0800
Message-ID: <20261228062919.1678-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <01-drm-msm-cover-20261228@163.com>
References: <01-drm-msm-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wB3ZTfCATJr+GCASA--.45200S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKrWUCF4fCrWUCF4UXr15twb_yoWDZwb_CF
 1UXrn2gr9xC3409a1FkF4SvrySkFnrur4rG3yDKaySyrykXF13Z3s0kry8uryUXF1rtFWD
 XanFqw13Ar17AjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnksqJUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wPX22syAcPoLAAA37
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:14 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_mode_config_reset() destroys and reallocates the CRTC/plane state.

drm_atomic_helper_resume() calls it before acquiring the modeset locks, so
a concurrent atomic commit can observe or use state that resume is
replacing. Move the reset inside the DRM_MODESET_LOCK_ALL_BEGIN() block to
serialize it with atomic commits.
---
 drivers/gpu/drm/drm_atomic_helper.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic_helper.c
index 285aac355..d251f749e 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -3920,10 +3920,9 @@ int drm_atomic_helper_resume(struct drm_device *dev,
 	struct drm_modeset_acquire_ctx ctx;
 	int err;
 
-	drm_mode_config_reset(dev);
-
 	DRM_MODESET_LOCK_ALL_BEGIN(dev, ctx, 0, err);
 
+	drm_mode_config_reset(dev);
 	err = drm_atomic_helper_commit_duplicated_state(state, &ctx);
 
 	DRM_MODESET_LOCK_ALL_END(dev, ctx, err);
-- 
2.43.0

