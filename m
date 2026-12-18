Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FC0606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rq0OUiMX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE3921136D5;
	Fri, 18 Dec 2026 13:26:26 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51BB31136D5
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:26:21 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so13905535e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797600380; x=1798205180; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=v0ufro9YyxHFxn/69kKDLJykhDukDvCbUMJCLrpk1OQ=;
 b=rq0OUiMX0AUnwV3L6KMvN0kVKPArv49c6AgRxvsFcBXwzoY0aQ/TOvMPA9PgzZKtCE
 6qW/QVzsekqMyK5u9jnzPKaPG/eFbjopmPJTTnHGPFCFxUjwQeSjVUrBznxP8qYk7zng
 J9P6FNI4O5RszVBX1S//k6S0w3d9M1SM/nEN7poqLSoZKQipCytXhPwT9PPY6Mn2zQQb
 95UEmRpR1O9C1qR9Iic9PQTpr004OLBTFg232dpT91T+wMumF9damEx4nf/FsCRS6ATI
 0HTGIVD5Gt3zAJ4iNEG/H+BnJzqhV4bTuY5lOkCI5H7sv20hzjMtlBWdhcsrhe+CpKHR
 6gJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797600380; x=1798205180;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=v0ufro9YyxHFxn/69kKDLJykhDukDvCbUMJCLrpk1OQ=;
 b=oHHrn8UzeIWoSgGjpVH44EOyb6wPob1c6bs9tuePOLwBG4WVslQDRkeyPoUin8rFaH
 2MuD/oegcCuEPvVTy03AqWolM9qhZIVpPPnZx5nQ8nT4mYHeQInz9nucdLJtlySq0kA5
 5q5kPDByI6EEsCJOFzNzQzK2dJvWP15CqkkIbwwLSoX+yM/sb5ywEs7UtqoX6F77wYIg
 U77SxuKBqGL0h9LWB/5OIErln0ir10jyoPO1NoCnI8PqOaA/ZkFNsiGjukn7D3C3Dmxj
 LJetEfY/bldeFEyp+QwpGiVN5a91XlsdUsPZLMEG1byEzlYAphpdklMpG5UzGPBIUbnv
 /VAQ==
X-Gm-Message-State: AB4q+uEUspj/OcLnuGX8haparKATrHNZcPkVc0XEF3i4rjaEKrrbPmo6
 8pyTC6ZqahKtAjfaLI/bXznTbUsUozjMicfMWRV3WiDJg8u97PAlQcuR
X-Gm-Gg: AZFdTZdaJPFYVduS2g5sM/GhSvD35EEcr9ArxSHrxxBe5g9eK+m2FuKS1VBNhh4Yk7t
 FcjXZiTq5mSL4HC/D9T9AqNZOZQF0T1CuccHtCLmBPDRQ++uIBCvw/EXmw2NqyvxGdYaD2GKTja
 bLV/L+S/7i9nhZq/SJxgMAkWhD2EVg8CogSZ751rwNTpUFpAcJsUKh9bAe16QT4hy5fgKRaWMsX
 AegZ671goiJaKaUHUW6U2ap8YvT90rADXRcfz/Ixz0ygjUxfa9X1NzMZuYqbN/pjxcBUoruRXeP
 oYoPNxGTDqFrFMcblJM9gnZpIW/7myDOvH5rxZfUBzkXym1IDkED3lHfh3ANBLm340xY3jRLY0Z
 w9C7wak1ArGHsnJMBJhK4793NClCuS9kmXzxDZTt/SbmD5k905bP5+QwsuhlDEazEqIILgTK5at
 jRA1naiegLU74XXRGZGVGwshbzideighHW7BcptfUgJ/7DnrDhLvV1Aa1r7JTZwVLAUdDgmc9nR
 Bs3KdsvIZtmhhS2bOnfUBPSd1w1+AHahiplV3AxKmWTRPsuV9fUOGTDIXDyMjZlxU6bHtb0wqUw
 EnPcQUeWGOh4L4GBQnYbg5yhYmaWiJCKdSycggLYlNQY0r7GJGCYJqcK94w=
X-Received: by 2002:a05:600c:3492:b0:4bd:9727:14a3 with SMTP id
 5b1f17b1804b1-4bd9e0bb97cmr87954495e9.15.1797600379371; 
 Fri, 18 Dec 2026 05:26:19 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327e6asm20395300f8f.35.2026.12.18.05.26.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:26:18 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Fri, 18 Dec 2026 14:26:06 +0100
Subject: [PATCH v2] drm/vkms: fix CPU lockup when a commit spans two CRTCs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6CMBBEf4Xs2TVsISCe/A/DAesWVoSSFhsN4
 d8tePb4MjNvFvDshD2ckwUcB/FixwjqkIDumrFllHtkUKkqSNEJQz94fFrdo9d2YixLU+ZGZRR
 TiKvJsZH3brzWP/av24P1vGm2Rid+tu6zXwbaev/tgZDQpJRVaVHlDalLOzTyPGo7QL2u6xePk
 rFQwAAAAA==
X-Change-ID: 20261218-vkms-lock-scope-77f74f231121
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Joel Winarske <joel.winarske@gmail.com>, 
 Oarora Etimis <oaroraetimis@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hold vkms_output->lock across event handling and the composer_state
update in vkms_crtc_atomic_flush(), drop the now empty
vkms_crtc_atomic_begin() hook, and keep event_lock under the output
lock.  With two CRTCs in one commit this avoids the old begin/flush
split re-enabling interrupts while the second output lock was held and
deadlocking the vblank hrtimer.

Fixes: 64229b846a7e ("drm/vkms: Allow to attach connectors and encoders via configfs")
Cc: stable@vger.kernel.org # v6.19+
Reported-by: Joel Winarske <joel.winarske@gmail.com>
Link: https://lore.kernel.org/all/CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLrMk9E5V8jMf5Q@mail.gmail.com/
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Joel's configfs two-CRTC reproducer triggers lockdep on
vkms_output->lock, or a CPU stall in the vblank hrtimer without lockdep.

Stable backport note: v6.19 uses struct drm_atomic_state * in
atomic_flush(), so context adaptation is needed there.
---
Changes in v2:
- Also hold vkms_output->lock across event handling in atomic_flush(),
  keeping event_lock under it.
- Link to v1: https://patch.msgid.link/20261218-vkms-lock-scope-v1-1-f01390694a12@gmail.com
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index ab8ef23d93c4..42c278760f4b 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -159,23 +159,13 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 	return 0;
 }
 
-static void vkms_crtc_atomic_begin(struct drm_crtc *crtc,
+static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
 				   struct drm_atomic_commit *state)
-	__acquires(&vkms_output->lock)
 {
 	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
 
-	/* This lock is held across the atomic commit to block vblank timer
-	 * from scheduling vkms_composer_worker until the composer is updated
-	 */
+	/* Keep event handling and composer_state update atomic for vblank. */
 	spin_lock_irq(&vkms_output->lock);
-}
-
-static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
-				   struct drm_atomic_commit *state)
-	__releases(&vkms_output->lock)
-{
-	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
 
 	if (crtc->state->event) {
 		spin_lock(&crtc->dev->event_lock);
@@ -191,13 +181,11 @@ static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
 	}
 
 	vkms_output->composer_state = to_vkms_crtc_state(crtc->state);
-
 	spin_unlock_irq(&vkms_output->lock);
 }
 
 static const struct drm_crtc_helper_funcs vkms_crtc_helper_funcs = {
 	.atomic_check	= vkms_crtc_atomic_check,
-	.atomic_begin	= vkms_crtc_atomic_begin,
 	.atomic_flush	= vkms_crtc_atomic_flush,
 	.atomic_enable	= drm_crtc_vblank_atomic_enable,
 	.atomic_disable	= drm_crtc_vblank_atomic_disable,

---
base-commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a
change-id: 20261218-vkms-lock-scope-77f74f231121

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

