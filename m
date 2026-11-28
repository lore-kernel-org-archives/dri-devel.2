Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E036A606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 18:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhqAttKW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4412B10EA54;
	Sat, 28 Nov 2026 18:20:13 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0326A10E4DF
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 18:20:05 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-48e47347279so5536883f8f.1
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 10:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795890003; x=1796494803; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Sxmf31wuvdFLAP2JCKDxt/MTRVSqatXjBBVxj2QWWU0=;
 b=hhqAttKW2poM8dJn0qsHANWC/OtUFUA+OuUV8rxoEj05uHqaT95mKAaGEbQI7fSj0/
 XbPl3PLcpOcOMH1ABVY28nvetwFKtvMjdI14ua3gN53moM7Z8isB0cCwFddTy/hE9R1Q
 yVlM9QU2m9+KsNKxkX7K/yrXpL808tTc8XOqDlky9jWsBRRJUpThkoObGExGaALGYZl6
 NYR8AmxlO03WlISRYYcG1mztShJ9xar/R5BsWDSoag2BIVDunm1nWuvMze2v2N+lgTRC
 7y2UR53mXXVgCGVSrTo2gueU6+dH7uNoy6wxDhvEarov5dojy5eiySXsvBIb/dSQInFQ
 6y9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795890003; x=1796494803;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Sxmf31wuvdFLAP2JCKDxt/MTRVSqatXjBBVxj2QWWU0=;
 b=dqLIO94hbOK2BHJfa8Wwtme21xKYae9+pLLC6LujmXBHnNXwg605uuykQZb/fjkMUi
 XqipenpoCjtoI59AvZmRnubrp7J98SM2YAghQioeN1WmGDAiJgCrnv4FNFBmJWSxOOjD
 WwQM34HhmA0fX6ixebhmW62cDP/da8czASD4MJjeqgkt5Jl7XxxFcHcraBDij0s3XPqk
 h6JZQUekJlJJcgeyacy2stsu5bBvqeXO5xgU3z0tUHQ3+GQssepFeAGckZa7fRe3qsf0
 w7mDbCIBgNvyf9jeSWHsb2sppZU6HJLUaWi95pAUqzPh9/8rTaLP8dBGrCJElK3sETs/
 1ntQ==
X-Gm-Message-State: APuU4Z+gsTT2Q6KWjg6Xp3zOENGanPi4B74GU98hme8EdaUY5y1foejW
 KTjoDmA+QGFjw/SbgYq1ELl0ttWPkR3edmhhxJcjeJqcFZtNlsmb8kuP
X-Gm-Gg: AZFdTZd37WmkuvYr9Bsy6n2/4xtqnYMRzCXTF6a2i4KB0b54oJtrwdk04oImuE+hezw
 CpRiC7YW0tFSn8tE0J5W4GfiAnAvYLXx0Wjtow/x5FiW7Fkpw+6IsnpApCLmSloWy3ZiP2pywT8
 Yxi6K1rOfzHLRTn37+lXzAVJGPPQG+/nPfWkABISx7Hz3MnZ+wIR/RxHWdR021XH0oG/UF9PZQ3
 6WXqWdYde7FbI/T/y/w4HOE3WOm7XqRvPg9koYeP3tO2NMgF7qNMrcJbpPUtsmFPQBEBcN4775j
 vwh5w9C6wyJqrsLZ4guGnX5W8ueHZRWXTrojXyMdIE+ziHLw0mjXt9VOq0gRB9L85OkuLFvBLTI
 taL0X+DlJZQ7a85mrAViXfrAUkaKqfxFUUzk5tj8Rj+BxuR8ifb5POOf2oQbyMUSSW37VGJPj0u
 StfPrGjyXfgUI/bYRPAzFllaaAIpbkItd8gFmA6jqYgbZR6ov20jCNftOfbIf6CeyltESb4QhFs
 eAoKH3IjGeCJLyIgbDOd0Zhfrmso8tXUzlPntr71UddDfctZwuMTqq3s4xE/DHxOKwg/CEUhdv4
 SG4oTjD12XUUfzGqMLPkgbiaTXX+gqFkFRKAgA==
X-Received: by 2002:a05:600c:a08b:b0:4bb:6651:9eda with SMTP id
 5b1f17b1804b1-4bb88922ca4mr535707765e9.14.1795890003309; 
 Sat, 28 Nov 2026 10:20:03 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b2437sm1101005055e9.13.2026.11.28.10.19.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 10:20:02 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 19:19:39 +0100
Subject: [PATCH v2 1/7] drm/vkms: add the colorops of a plane that is being
 enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-colorop-v2-1-6e76c66cf1eb@gmail.com>
References: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
In-Reply-To: <20261128-colorop-v2-0-6e76c66cf1eb@gmail.com>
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

