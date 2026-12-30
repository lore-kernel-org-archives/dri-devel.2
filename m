Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A1B606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EiVdmFWG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97D8E10EA8A;
	Wed, 30 Dec 2026 08:53:42 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3004810EA58;
 Wed, 30 Dec 2026 08:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=xX63OFqQqIQipIvihMKCWjJLI7i5OcnKfjydo0YkxUk=;
 b=EiVdmFWGwvuQVhj9J2jMFkRHudu8yxTeSsFNSAxu1n2SHQx7I99Jtvt0aR7Rkt
 COaBwpqgwbVWn8s/kFrSGK7bX9xmj2QdYq2HjW50RNDxNjfpaToQdlWNWpmr9aOr
 /oUdB2s/4S2ICZKt0608iP0hHcSL0ibgi1JKNUVIwJLQA=
Received: from NUCI9.lan (unknown [])
 by gzsmtp3 (Coremail) with SMTP id PigvCgD3ZS9jxjRrgInuOw--.58131S3;
 Wed, 30 Dec 2026 16:52:53 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com, hverkuil+cisco@kernel.org, 
 gregkh@linuxfoundation.org, sakari.ailus@linux.intel.com, j@metarealtyinc.ca, 
 i@seaslug.moe, arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v5 1/1] drm/atomic-helper: hold modeset locks while resetting
 modes during resume
Date: Wed, 30 Dec 2026 16:52:52 +0800
Message-ID: <179862077269.10052.12362082102470531397@163.com>
In-Reply-To: <179862077168.10052.14401117456112254056@163.com>
References: <179862077168.10052.14401117456112254056@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PigvCgD3ZS9jxjRrgInuOw--.58131S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF1fCw48CFWrZF48WF48JFb_yoW8trW5pF
 W7JrZFkw4YvFs8Jan7Wa109a43ua12yrWrWrs5tw4fu3W3Kr97ZFWvqF45GFWUGryxurnY
 qr9Fy34DuF1UAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jqlksUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AWytms0xmWZLgAA3m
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_mode_config_reset() destroys and reallocates the CRTC/plane state.

drm_atomic_helper_resume() calls it before acquiring the modeset locks, so
a concurrent atomic commit can observe or use state that resume is
replacing. Move the reset inside the DRM_MODESET_LOCK_ALL_BEGIN() block to
serialize it with atomic commits, and update the kernel-doc to describe the
new locking order.

On the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux 7.3.11,
the horizontal color stripes reproduced on the 6th s2idle resume cycle
without this change; with it, 100 resume cycles and a further 50-cycle run
completed without stripes.

Fixes: 1494276000db ("drm/atomic-helper: Implement subsystem-level suspend/re=
sume")
Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 drivers/gpu/drm/drm_atomic_helper.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic=
_helper.c
index ccfe384..5047d15 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -3903,9 +3903,9 @@ EXPORT_SYMBOL(drm_atomic_helper_commit_duplicated_state=
);
  * @dev: DRM device
  * @state: atomic state to resume to
  *
- * Calls drm_mode_config_reset() to synchronize hardware and software states,
- * grabs all modeset locks and commits the atomic state object. This can be
- * used in conjunction with the drm_atomic_helper_suspend() helper to
+ * Grabs all modeset locks, calls drm_mode_config_reset() to synchronize
+ * hardware and software states, and commits the atomic state object. This
+ * can be used in conjunction with the drm_atomic_helper_suspend() helper to
  * implement suspend/resume for drivers that support atomic mode-setting.
  *
  * Returns:
@@ -3920,10 +3920,9 @@ int drm_atomic_helper_resume(struct drm_device *dev,
 	struct drm_modeset_acquire_ctx ctx;
 	int err;
=20
-	drm_mode_config_reset(dev);
-
 	DRM_MODESET_LOCK_ALL_BEGIN(dev, ctx, 0, err);
=20
+	drm_mode_config_reset(dev);
 	err =3D drm_atomic_helper_commit_duplicated_state(state, &ctx);
=20
 	DRM_MODESET_LOCK_ALL_END(dev, ctx, err);
--=20
2.43.0

