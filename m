Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A205B606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 17:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mU7Yl8CP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11B4810E064;
	Sat, 28 Nov 2026 17:15:56 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02C6810E064
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 17:15:50 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so8756801f8f.2
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 09:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795886148; x=1796490948; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Sxmf31wuvdFLAP2JCKDxt/MTRVSqatXjBBVxj2QWWU0=;
 b=mU7Yl8CPrTV2hdRfE1MhWONOd5MMje5CV19vCxk63scnbtmfuXKTyBIs3NFKMJ+SrR
 iDjQY1XpPpdlUqXWsrsKvhAYaC4MpqtYDNwwdUF1NgD+61SGdWPLIjDzJm6xl81QwwYj
 wdJMkdupBF+A6XLwp7eqFYJhfziuRnmu3MgKU4lMxO175QE/wOe6Wn8X4Id8oDSYF8xv
 ZWLqM4g/y0B/Yt0V5buZIW9e2xtMPZkGI5clh1VjGDAGhuMfxju764y4WZl197DkmKyd
 JtxeViIMrv7m8EU+W9lNurZg4flVEPiiY8OeUoFXSEI4DrulwULTRp/y020asE15knbG
 Ffcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795886148; x=1796490948;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Sxmf31wuvdFLAP2JCKDxt/MTRVSqatXjBBVxj2QWWU0=;
 b=YoKShtl5Cj7VojL4IfHww1wggVuJTwpVuH+PoDTpCfUGs/7LgoEIGHhIP3ibfFlw3G
 V3SIxX8s7LSalPgoK4cN50+1ZuKZWzddFaZRYC3Ot91ipdZR0i8AyvTC/EuBGqt8smlX
 KrTEW5bcg6fsT4ydWVspi6f/UIVnau0OukWJT0vNRYPjsyDeVk8I5AdEogDTcKOM6uoN
 FDu0a8IO2Voc5Jit7enr/rizCvHkGY3EfvmEFXoYk6O3PkWy7HMzMWCB5jouCyI2mgds
 nvX+770whhTqVQ7mhTXxzsMKT1Mv2PiUkuD75MiIM3qXfWFmdm5oVUe+UNt0tRLDzhJr
 27AQ==
X-Gm-Message-State: APuU4Z/HX/XeorsicaVdLUiBbkwG4NVeceXoCF0oXD7+G7LzO0a1lNGC
 15zW664i7xkUElZSrUir2fasXjuXY+j7CQmPTPTvVAzJR8QN6duHdnEv
X-Gm-Gg: AZFdTZdSaPSt5RTip/SWDA4Z5yPXx8HWkCE0BJXDvyCPnulmqbH9MCUr8ghxJoqa0yq
 ZED1b+aOrOyTt0bVCcIjAYI076YQrIHXgJdV07W1JjvByPzYeMOuo60cq5+QYjEF4Mrmn815ejQ
 O2hrCm9Lbbl9LdAqQik6jroyGcxTVBEHjqKxLkawuG8nf6WZNwxIMxKBe4FJL4dLRoIncpXMsJG
 k6RxIvlwNniD/WSny6OKLuYrFOTqWwLU/+0mIdtKkFt4mv/Zj6Su89PV+fJXt2I8UAlFHxCYHy1
 qkW5x3qfd0rW1yz+bT/M5td/MbQ6xpRWUfdSQ775n9evGcxbKZfH6F3u6YQhsUrRAc80wnwEk5z
 DH44jdqU3r7Gqw85iQcVX5pUmpJqRxmpunObrYv+tPltowgRa4OJrtBzhTFqFiS5h3kgrH4s6Fg
 iKohxTj2cRCTeT2RzO4upfEwnccBOrHSWIVUB4c6sHMg3+BQkdOKXAs52toXGEoLS8nKrqORMIc
 kZ4eISwi1m8kvy6FrQ/gn3W6MsxYawhOWrvHv3gTGjS9pHC7mxKzIarL/F/8iuPrA+OqbgCFXvn
 VC1yyYqSrHKblFEbg7lt2aEMClhENB2Uikt0Mg==
X-Received: by 2002:a05:6000:290b:b0:4bc:5a78:9d9 with SMTP id
 ffacd0b85a97d-4bc5a7809f8mr19114030f8f.55.1795886148272; 
 Sat, 28 Nov 2026 09:15:48 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm45654229f8f.46.2026.11.28.09.15.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 09:15:47 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 18:15:19 +0100
Subject: [PATCH 1/7] drm/vkms: add the colorops of a plane that is being
 enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-colorop-v1-1-dd79919f822b@gmail.com>
References: <20261128-colorop-v1-0-dd79919f822b@gmail.com>
In-Reply-To: <20261128-colorop-v1-0-dd79919f822b@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Alex Hung <alex.hung@amd.com>, 
 Robert Mader <robert.mader@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, Simon Ser <contact@emersion.fr>, 
 Daniel Stone <daniels@collabora.com>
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

drm_atomic_add_affected_planes() walks the plane mask of the old CRTC
state, so a plane that is being enabled is not in that mask and its
colorops are left out of the commit. Its first frame then sees the
pipeline as bypassed, and a YUV plane is composed without the YUV-to-RGB
conversion.

Add them explicitly in vkms_crtc_atomic_check().

Fixes: 589179b18224 ("drm/vkms: Add atomic check and matrix handling for fixed matrix colorop")

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_crtc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index 019d7bc90cdc..7d18178d5320 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -129,6 +129,22 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
 	if (ret < 0)
 		return ret;
 
+	/*
+	 * drm_atomic_add_affected_planes() only walks the plane mask of the
+	 * old CRTC state. A plane that is being enabled is not in that mask,
+	 * so its colorops would be missing from this commit.
+	 */
+	drm_for_each_plane_mask(plane, crtc->dev, crtc_state->plane_mask) {
+		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
+
+		if (!plane_state || !plane_state->color_pipeline)
+			continue;
+
+		ret = drm_atomic_add_affected_colorops(crtc_state->state, plane);
+		if (ret < 0)
+			return ret;
+	}
+
 	drm_for_each_plane_mask(plane, crtc->dev, crtc_state->plane_mask) {
 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
 		WARN_ON(!plane_state);

-- 
2.56.1

