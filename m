Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED78606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1h6m0RP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBC7D10F341;
	Thu, 31 Dec 2026 08:41:19 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D181310E10A
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:41:13 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4f152bd44b5so3967731f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798706472; x=1799311272; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0S1NoqpD1JvOC6w4qAxxqcV1tOy3ti7Je7YEkRFJ9yw=;
 b=W1h6m0RPLc0d7PR9m7kcDu+oxJK+P60UpMAeuEvBrQMeR20o56I02h6iPiXeKX7Ijf
 8cTr7s+2tKTyzRy0wpB+RqGKfy6iz6jde8/MHNrLV3T5E7FWlSnVqBUIUZhIi1/LIOVu
 6Kl8/Lj6BEzE2B96s80kJJncsWdtiuGQ3gcUfZu266Vbn4kFAvMh9k2HYQQFZUlqHdGS
 d2fYmpdP5UnOcgwOHezVtu3VVblD8TeToJUykPDxc7GlApFL9cXbgM7e9YbJzftfn4+/
 odgYnO1nsRryNpe6tAIMlAFJzUf41kY5oq9gdQS39hyXkHoIuPq+YEZfTSVIV12gs3HA
 htMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798706472; x=1799311272;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=0S1NoqpD1JvOC6w4qAxxqcV1tOy3ti7Je7YEkRFJ9yw=;
 b=lVkw7P8KibyS38+z2OHu/mOz5BCvAFhsdTov2mwgID+R5kfwoF7K+359Glw/hq0Rb8
 lJLJfW3HyFJzWV9dvB0yANNkHOGhpTJIuDuo8FcSQz0gGxq8QW0FNtLfhmvop5IX2GhA
 QAbsRyeS2f3qmNR7NWi9nTHAmqQpKYdp+J4NvpDyMPMZ7IU44ADSov8ZY81r7U19DwSD
 WuvU5AyjwJNzxDDgXoRjtVNAPhVWNb4JFSfSfNnvbUE02+OX60DO032Rk5iMsQfQhZgd
 q7zFL3exIL3ypPbpyfP6UXPdZwLMUGBUq0YH4qRlfO41CYDl47ij3XO+qbgRsMh0Fbqa
 P3Lw==
X-Gm-Message-State: AB4q+uGPAQRR0UzT+3aGN1mKnDISxqB/WfbUYyuK68EOJkx+kKEXao/Q
 +k0Ae/gCZ1LzPWEbPzBvBr7a5QEAUO9lx1X+6Ypkozp9frytm7hRHdCw
X-Gm-Gg: AZFdTZeI3zyuCAfmK9iMWCg52s7PR1OzSEG8WuyAT45AOEloQSgZY3WXhBrDxJZwpVA
 /yTo2eeSgo57rFN+iK1LN7uvsDi3Q+2/hMBaYRErHLanLQg0oxxejrHCtQ/l7Iqz0a0qgevgG0R
 k1mwrHSE4qpYCbh3ORX8RN2tX5q50OaR1LCT09h0+RIalTKY3QR5Hb4Is67cXBxTiMD6UE61ZTS
 M7N2wnutAwtt/2ely/H8u9c5xBJ7I4ETky7OrJ5ajhg3JUPTUbUi5pM4tYuyQ5p/ekzscFVjqwO
 t+ahFB5S/o3eAL1bvNZS3aq65GbDrsVJOgXArmDPDV5QmmgWOZtkae4d9Xt+invSnOEGGDJTjge
 0ZMAiYssAx/lAgZTPH8Ee/MwytBs8aYBiQQIe9g1WzQhPdTzMHGfhigmLI67IzjsKIvJN97ZwvI
 uxt5SIqOgKNdW12PcfgTvldsiWePaQgFeqZFKL7+6gdfJL+qBgDBYYRFzADyLykuvx+THOZn7Hk
 MZH4xnMXJjocWT/9jMFybCfd/xsqk1AKhnTIZxAJZxbbf1QKtqHiK0xXD9II48IP86NJlTpkCQH
 qzRwnTTVFmiyw0Dl8i7jPZwzUn0t6NPQFzN1p1NwIHTsdNa2u54LNtxw7lkmdXp8iSW5WIl3so1
 kDA==
X-Received: by 2002:adf:e189:0:b0:4ed:86d:59e3 with SMTP id
 ffacd0b85a97d-4f00e1d50eamr45175663f8f.46.1798706471862; 
 Thu, 31 Dec 2026 00:41:11 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm51714920f8f.11.2026.12.31.00.41.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 00:41:11 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 09:40:58 +0100
Subject: [PATCH] drm/vc4: Fail async page flips on drm_crtc_vblank_get()
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-vc4-async-vblank-failure-v1-1-db004ba696d9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTsJDIY2XsW4aMsAo6SaDjQYw
 t2tunyL/3dQTsIKl2qHxFlUnrGgOVUQJhdHRumLgWrqGqIOczij03cMmP3s4gMHJ/OaGGuyrTH
 eWLI9lPyVeJDtt77e/tbV3zks3x8cxwf1UIerfAAAAA==
X-Change-ID: 20261226-vc4-async-vblank-failure-028377b7828d
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add failure handling for drm_crtc_vblank_get() in the async page flip
path, so a failed reference acquisition aborts the flip and cleans up.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
When WARN_ON(drm_crtc_vblank_get(crtc) != 0) was written, this call could
not fail. Later vc4 added new paths where it can fail, so the failure
must be handled according to the contract.

I don't think real systems would ever hit this path, and a Fixes tag
might drag a rarely exercised change into stable kernels, so I'm leaving
it off.
---
 drivers/gpu/drm/vc4/vc4_crtc.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index 4b6d4a5f7bc9..de3782c46805 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -1005,7 +1005,15 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 	if (flip_state->old_fb)
 		drm_framebuffer_get(flip_state->old_fb);
 
-	WARN_ON(drm_crtc_vblank_get(crtc) != 0);
+	ret = drm_crtc_vblank_get(crtc);
+	if (ret) {
+		drm_framebuffer_put(flip_state->fb);
+		if (flip_state->old_fb)
+			drm_framebuffer_put(flip_state->old_fb);
+		dma_fence_put(flip_state->fence);
+		kfree(flip_state);
+		return ret;
+	}
 
 	/* Immediately update the plane's legacy fb pointer, so that later
 	 * modeset prep sees the state that will be present when the semaphore

---
base-commit: 5fe591913550e288e3f19ef56d22f50481b397e8
change-id: 20261226-vc4-async-vblank-failure-028377b7828d

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

