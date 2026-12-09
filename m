Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1280606A334
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHvjPISd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3768710FFAF;
	Wed,  9 Dec 2026 07:21:54 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AE8B10FFC6
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:21:48 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so470918f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796800907; x=1797405707; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CROCkTNrvr9SVl0fcyGZz0CF6h4ZrCTd+OGObZ46h0I=;
 b=jHvjPISdz01V2xgPbmGw3J92NBGOwbraUaCLh/bUwVSrDI8PpCBl9MJz3qCdIFR9c0
 uqzgrDfIX1r349gmriAy3nM907k9mpYJXessFa2UpTFjfw2U9tLiJrqyUbPoFIXYTr2r
 9KzBFiBakqWBvdhL9EvdEkIp7tUx0hlFmtVViAP12eH1GtrX9HoDx5D5p9GkUqg/6E05
 YDk2Nf177GRJmVkXCU2BpjudNa7gD/jOCS0XMmv9MU46ydSRvgc8U+OQfRVjJ/z4II9P
 f8rBfDVaSz4BguaCYgd/hz49M5WSNFo+Q01sNYIJHNwxl+LCVnoGRaHD2AOeQKvidHjy
 lbcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796800907; x=1797405707;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CROCkTNrvr9SVl0fcyGZz0CF6h4ZrCTd+OGObZ46h0I=;
 b=vilTFoMwcAfd3MefTRXdKCVMN8Gdv5NXhSnVi9ATsP74HYmGe8mAe1SgNnd4H20lkj
 86bqoN7jEUIzYt1umfNL57xyoiIPsTA/Z2XZJ8o+Ab7Bzti8Sd8M8a7PY/P1RDfyBxBh
 95oRzfwIntDvdfxNAOcJIVXUfmUdUb+QbNzBlkG/UUdmCj5aKbvdbj5EwU25QLTq/KsJ
 ZDj/GEgQrEu0WNDCS8uTZ4g0xbUqi7pYhxTk/CUGRYrZ5TU4C415NanXYWVQTGkoZvz2
 3wvOJFhYICDhCGAVWBDWeI4cjr07ZvzASotMytDA0EKoczbMTNhMSTJYCs6d8aI+GI9A
 xN+g==
X-Gm-Message-State: AB4q+uErYPuC7u2d9eV3r1saKxX1SiJmpR8HnIocmuiPbKluO/HyjToq
 et7bLKeadVWrcPlBWCbMVMd6Y80XfvSAkV70Cz2XjK++2w2DazSCqKm9
X-Gm-Gg: AZFdTZe3z2/7V+w8Xf8XNHtY3wbLaIKJB9xvB1Qql+IPAOF4jxc99gRAxAGHmQ9T5be
 f2VE6wFHnmSFT7ZcMu5YTIw5AnPUmH/yNrtiOf1iSnoEuHaK1cIJVjIhv5/xRZmwtRir06zqC3Q
 rPwrUGewLSoPqTw2XtGLw5hGhnwWEwDv2ZHCXjdNavQZq7hQGKvoGU3MfAzwYNRf8bvGKQDjigG
 0uHdoiZoaE58H9mhNGYRUud6nSvpuHtcVTynH+At7a944u7lr/IYlm2uFLNLRa+ex5FmfblwrED
 N/QMJiqTwZoZWcbPKuddqJLycRaUkMRU4GIM2qcViLJ1KE3ZoZDHOXKm5qz/N56mFU09LN1QSzj
 YPQLL6ofA4voAZEJbzzcrFUMXyM8qBBK+4X5JoitzuhFk5xOXqaIHfniIRl4etDTM11GsYIVfgc
 sce6inxl/HUSXGQNv2+TtLvoIFWzVsqX3fSBJW9KWLP7iY906fnfQHm/RxXhBMUxZRHuEA3aUdi
 7bF5rX/X4oCrq0AvpFPNoT495T5UZNxlBM+TXHu6cF3yRC573EQVRLRg/DPIZNubZJ9kNRB+Tg5
 /6LCg7WvmxBTuFgy6RmlJcBC09c9X2LEsdTT2A==
X-Received: by 2002:a05:6000:1887:b0:4e0:79db:232d with SMTP id
 ffacd0b85a97d-4e079db2366mr2865654f8f.37.1796800906961; 
 Tue, 08 Dec 2026 23:21:46 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm4376523f8f.52.2026.12.08.23.21.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 23:21:46 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:21:05 +0100
Subject: [PATCH v2 4/4] drm/ci: drop the kms_plane pixel-format xfails for vkms
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-lut-v2-4-2011a8ad0c5f@gmail.com>
References: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
In-Reply-To: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Arthur Grillo <arthurgrillo@riseup.net>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kms_plane@pixel-format and pixel-format-source-clamping are listed as
Timeout in vkms-none-fails.txt. With the per-pixel interpolation they take
160.1-167.8 s and 78.9-83.8 s locally; with the precomputed LUT tables
they take 9.70-9.84 s and 4.87-4.90 s, so the entries no longer describe
the driver.

This patch depends on patch 2: removing the entries only helps once the
subtests stop timing out, so a job that takes this patch without patch 2
fails.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
index 029bd4956e85..6ebcc7d89fbd 100644
--- a/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
+++ b/drivers/gpu/drm/ci/xfails/vkms-none-fails.txt
@@ -16,8 +16,6 @@ kms_flip@flip-vs-panning-vs-hang,Fail
 kms_flip@flip-vs-suspend,Fail
 kms_flip@flip-vs-suspend-interruptible,Fail
 kms_lease@lease-uevent,Fail
-kms_plane@pixel-format-source-clamping,Timeout
-kms_plane@pixel-format,Timeout
 kms_writeback@writeback-check-output,Fail
 kms_writeback@writeback-check-output-XRGB2101010,Fail
 kms_writeback@writeback-fb-id,Fail

-- 
2.56.1

