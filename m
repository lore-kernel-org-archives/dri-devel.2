Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09DA606A32C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 18:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZCO4/vU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51D5810EA5F;
	Sat, 28 Nov 2026 18:20:21 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7ED0310E4DF
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 18:20:11 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so7102046f8f.0
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 10:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795890010; x=1796494810; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x6sWMLFSiwe8IzSsAJeMU8+i5M78gSjDCJNNe9rSNYw=;
 b=vZCO4/vU4VV0FDHyfMxXXZnAzSDpsfWGS03WnqVjzradNfYQMsFClvIxi6j/pcwhVo
 fpySCjlJ0KaITEzqcsFbqmWYY+6VkiJcYG82ywohuSnWcToX2DK8xBiDoassnG+31ofx
 z1ZPoMtPQJ0hQC1fJhL+vR/2ZinOHvuMR1ZEJs7ECU6mromVW6u3dI3b16VFnasXDb6I
 tRX8Fpgjfe7BiIfji7UacfinEHJ1hvG91akU462EyBHNaCAASp72XxNGQE2/TOW8fvpg
 mTjDyR4436MedHdFGaPSaK6e/El/T2dYGDpaQSBzepnyjODbvMRlF+6vflqpGIqi9GvF
 DbWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795890010; x=1796494810;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=x6sWMLFSiwe8IzSsAJeMU8+i5M78gSjDCJNNe9rSNYw=;
 b=gCZ0QAGpjPloD6d3KHsC/DSpoiZXtryehN6OVqcI2zSaEB2BR8A8XV+cAhHhTYcviE
 MVDkU2fQKeu0twv5DvqVcLpHiNeClDIik9Vmvvky3NKF8cNaOYUuG68/IjZmHhcEojpW
 A0LdHjxBFSPLId5Tc8yuw5qJWYMvSSZmNt0jaLBWmtL+6za8HNKoXSp6XtNeiGkj34GS
 rAqIm0sUrRQr00Y+ffgKdmbJeBM/lx8HG39OX4ODeZ4D12aVoJl2FtxS1XKUjXIBDrgM
 nvywHlAquvRIqhbFZOFqTsUd+LGl/3iMF419M+W7u3xHM74mRSup6giohtcX2GAZaCf2
 SHVQ==
X-Gm-Message-State: APuU4Z/QU2eNK+SaFV+x+G3wQnHcU3ugV8K0yA5wCKMky6cn7suz4HSq
 AB2C/XhQzREhO/LLzU37bWU2Nf3wpe42HuYl6fBv5i7JmWqA+fHkCvFa
X-Gm-Gg: AZFdTZf7dylTa/Zo0KuY+NMrqCQf2xhyf/Ja/qUQ1J/vvypbzzsk+viBfLSuwW7qRXN
 kY5uE8PPuxBmwuzPzQM06zif5nx0wd+yTvuV1MuANFyNHOpItjDQeOa/7jssRZrsecyuvBCfryj
 pSuPUSrviGSXHhWBh3UggiaM5jFgXtvEC1y4nSd0nsby2W+bhnu155uwnNFsQDDymHhi46T/8HU
 q1IITsBfyG4pQ3qLEKTGbTdraH8rVThmEY4ktIPPG7RnZYYmF0bfzyxrwW8qVbRWEaUyx+18WUS
 wx6yqI7djoiWe19xlrtewLJ3Ln8Ti82Dq6X+0D2UH6euTgSCPCkYXF6l8oVt6WjvYo1kUB72MQC
 O18ORf0WQ/nZoLaWQpuvD/lvtkcfnTneBsg1vIORKRXcWvjz7Lzu1rxCcmDRe/iqNbmjPE8Co2p
 5epgat9Jpwl6MvdAmsQHFNa9lIWw+Ii1V7IF+LGB3El+NGJ6OV5jtVPXgrlerRkNeZnlc7LIl6D
 OK7+zFNXEH2W6RWVkVE57l7t72d8lMZF1ojM3nk+Y5caE0VV2YW+e4r52NSradM/QBrKz0wJVeu
 VTmLVcyHR6PY1yWssTOw7agUAOpET/8GJrgiEg==
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id
 5b1f17b1804b1-4bba5f20897mr214480945e9.26.1795890009809; 
 Sat, 28 Nov 2026 10:20:09 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b2437sm1101005055e9.13.2026.11.28.10.20.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 10:20:09 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 19:19:40 +0100
Subject: [PATCH v2 2/7] drm/vkms: free the colorop whose initialization failed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-colorop-v2-2-6e76c66cf1eb@gmail.com>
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

The error path of vkms_initialize_color_pipeline() walks ops[0..i-1],
but ops[i] is already allocated when its drm_plane_colorop_*_init()
call fails, so it leaks.

Walk ops[0..i] instead, and call drm_colorop_cleanup() only on the
entries that were linked, since init can fail before that.

Fixes: c1e578bd08da ("drm/vkms: Add enumerated 1D curve colorop")

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_colorop.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_colorop.c b/drivers/gpu/drm/vkms/vkms_colorop.c
index 9424b1994239..4e6a82193f2e 100644
--- a/drivers/gpu/drm/vkms/vkms_colorop.c
+++ b/drivers/gpu/drm/vkms/vkms_colorop.c
@@ -126,11 +126,17 @@ static int vkms_initialize_color_pipeline(struct drm_plane *plane, struct drm_pr
 	return 0;
 
 cleanup:
-	for (j = 0; j < i; j++) {
-		if (ops[j]) {
+	for (j = 0; j <= i && j < ARRAY_SIZE(ops); j++) {
+		if (!ops[j])
+			continue;
+
+		/*
+		 * drm_plane_colorop_init() can fail before the colorop is
+		 * linked and has a device; there is nothing to undo then.
+		 */
+		if (ops[j]->dev)
 			drm_colorop_cleanup(ops[j]);
-			kfree(ops[j]);
-		}
+		kfree(ops[j]);
 	}
 
 	return ret;

-- 
2.56.1

