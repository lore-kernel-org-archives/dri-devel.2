Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E256A606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ci2KxeC0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5388D10ED31;
	Tue, 15 Dec 2026 06:21:56 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47BF610E681
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:21:50 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so6185565e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797315708; x=1797920508; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DKGbfDOBZEDFIyaVfcW9xE9EM+uN6mesrxoPqN2t98M=;
 b=ci2KxeC0o7Xl9Z8N11Bma6snbZPiseV9SC5ybWxzCEClVco3/bOyGN1xkn/qe6hKAY
 8EKaYtyLxWNIkN6nRBMSXYRi3B34pq3Ww+FFT/83kOSKpOrvjk8Akh2W3QYPiCXB45MX
 YB2451nZZzUuTDrsTFbwbfSgpODM1WnA5Cc+UhxtxaD8dj9bVv4dp0E0xaEwz7v5JV7V
 CoSTEK8Rz+l9J89nGbkvuZiHEIJqVWVu+FLr8OA/MUwlsOjEen1bH4l3EmJBM1zNinbO
 AvzLDjR8wWeZ78J3dnr2GcaqVLB+MIbN5Vt/4ylY91vA6NBfVujuOBYebHObLAgexQ2P
 F9BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797315708; x=1797920508;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DKGbfDOBZEDFIyaVfcW9xE9EM+uN6mesrxoPqN2t98M=;
 b=ojtRLZ3pDfD8ecAs5mpwotiChnWq/x+b3si5qa+tbtAH9qJbcI41X9nYSoBDmjWgKo
 fjlAtdZC1pphfzMh+yoKiRgyeOO9sjSVRO5derVW2cLYgXBdQFcH5RicOj6+zirWQMZ3
 3sa3LeltJWdgvP0BKQo2jmlEKduMVq5h9PixzU6QT4jHenpHATbzucI4uOME2hUcmDTC
 G1ChK1ULBdz+RQ7d4pEq9BJD0vw6FOkaswvAZ5N6+VdQxpRQ0fND439Rxc/9GGLKuvmT
 ZFrr4BDvNRGiFKVH7PH9wWV/zDmNJ+7GARIeWzjJi3JY+08IZoAe9Sc+O2O0+kIbgvgE
 2xbQ==
X-Gm-Message-State: APuU4Z84v1DivfG4YgiWW4XPBMyfq82XGKx+SMP7WR8SR0wMvUE0GNKU
 llSvb480/DLXT5iWBXGyVGiBG/M7alAgTCTMMUX8dwxyDTTJlgNfsLNH
X-Gm-Gg: AZFdTZf7dqnptxw8T6BzzBJkPICYCq/8Mz+PPorXyiRrYpnIlrElVIIzA9ZvojqlZfp
 cYhvHaUqhnFzorWY9EB8TEMeIZcI7JeE+0kJhkxvKJE5ShU7qrrEQwwWfVdPClOoYmbya8g+XI9
 7sbUBDKOXlmMEH/kwmlevDoCZQRgEZZtdjVvMltdetY7u8oUu3AXelR6mmJzz+lBRwqJratXWE5
 dHNFVvo8bx837qkVZXKVQzOeklZdl+uoJPmlVCfLQAV6Dm81OKrb26+7XPtTnv1nzJV1sdumoz+
 s5BeyeiTlha7UpCX4B0b+21jFPV7KWpbA/zV8ZAvUeySYUmc7zoBWOez/DN6SpkDLZ/AzZ2fAaX
 aLQ7A9b7x+kFleNCSZ6RP0H+4VRL/LQAoiZFtZ22cz4R+mPDKg3ceuUWUeHaHDN6g2YaefouUro
 d9uIe8W+vCA7AD2htaYX+uhzY2/N/cV+zE4fbtnSNpx3Dnan7j58j/arNDK9C9aEtlg7tBV1JJo
 lYJHaP9gnyTG0YtUjpELnFrvcZxuK1uSgEmKKJ0D3peB+UqgpCcCRiMegeS9beoQN4CF3YPGCN3
 9BH4WT/vtNSkiN+SEX7NxwMnxmr5p2ervsGarrmD8cvOQlmEDO/TFDlNpOMyyQ==
X-Received: by 2002:a05:600c:a49:b0:4bb:ab2c:67f7 with SMTP id
 5b1f17b1804b1-4bd8b815ebdmr21289385e9.8.1797315708152; 
 Mon, 14 Dec 2026 22:21:48 -0800 (PST)
Received: from [172.28.226.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2b3dsm27483785e9.13.2026.12.14.22.21.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:21:47 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH 0/3] drm/vkms: split the modeset setup and the reset stage
Date: Tue, 15 Dec 2026 07:21:30 +0100
Message-Id: <20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTNJpxE1XoWwKO2gI1BIB4gJ4
 e5UXb7F/zsoJ2GFR7FD4k1UpphBZQH+5eKTUUI2WGOvZMng1o+KEmXBwH5a54GxurtgiC7h5jr
 I4Zy4k89vWjd/69q+2S/fExzHCZtvXNl2AAAA
X-Change-ID: 20261210-vkms-init-decouple-58ad0114d7af
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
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

vkms builds the pipeline objects, the output components (composer
workqueue, writeback connectors, encoders, connectors) and the initial
atomic state in one pass, and creates the vblank array only afterwards.

Separate the two concerns: vkms_modeset_init() builds the mode objects
in ordered stages (vkms_modeset_init_pipeline(), drm_vblank_init(),
vkms_modeset_init_output()), and vkms_reset() creates the initial
atomic state after it.

The ordering inside the modeset stage matters for teardown: drmm
releases in reverse registration order, so any resource whose release
calls drm_crtc_vblank_put() must be registered after drm_vblank_init(),
and the vblank release must run before the CRTCs are freed.

The first patch is a refactor. The second moves drm_vblank_init()
between the pipeline and output stages. The third moves the initial
state creation out of the modeset setup.

Tested with vng:
- KUnit: vkms-config 20/20, vkms-format 6/6, vkms-color 7/7
- IGT: kms_plane --run-subtest pixel-format: SUCCESS

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Oarora Etimis (3):
      drm/vkms: split the modeset init into pipeline and output stages
      drm/vkms: create the output components after drm_vblank_init()
      drm/vkms: move the reset out of the modeset setup

 drivers/gpu/drm/vkms/vkms_crtc.c   | 10 ++----
 drivers/gpu/drm/vkms/vkms_drv.c    | 68 ++++++++++++++++++++++++++++++++++----
 drivers/gpu/drm/vkms/vkms_drv.h    |  6 ++--
 drivers/gpu/drm/vkms/vkms_output.c | 40 ++++------------------
 4 files changed, 76 insertions(+), 48 deletions(-)
---
base-commit: a2ed11ba63f14b369c5d52b524e83a796338218f
change-id: 20261210-vkms-init-decouple-58ad0114d7af

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

