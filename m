Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CCF606A335
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9G/lIrc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1881810E18B;
	Wed,  9 Dec 2026 07:28:51 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D7F010E18B
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:28:45 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so1756095e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796801323; x=1797406123; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9JSyIXdqKSUY2rkXg9Bk63GyhJgpssqCjJct7yGRP/A=;
 b=D9G/lIrcbDvRD6aLz5XkFedS/JPebL7CRYC8A+suWrLgqHVZU0V8zGGR0DrZqN6l/j
 qYe8eNCw+FogjJ9twRWf49wRsHZaIH/TpaQoYPGN2iH79baWse5IEBhVMhFONDtkXwVW
 C1lallc20QhCSle6mfYTXoXl9DvCUKtuM6nq+6keCGObLF0JTOaD5DOy64lpaI9pU3bI
 vRQK94tQMfL+gQTCEy6j6vG6Dpva9x1dvu59FnD9JhNkAEK65yPd4Hw5v/T/WN1Ig2Lc
 N4CDp9wPwf00QpUYsN3XjZ/EZfnDzh4pgcEyeLfblpbx6Zlv0wVQKSJi5KutcqQHQQqu
 MvxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796801323; x=1797406123;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9JSyIXdqKSUY2rkXg9Bk63GyhJgpssqCjJct7yGRP/A=;
 b=zDdGF7zfgItAI132JXdZ4QAOGp8rxIz6M+K/HjCK4x1qXmVbzyl5lxwu21SmSEf2Zz
 9ITDE+znZEjTvH3NHKw6ilXEGkgPE4rYQ5vGrCVxKkBhZ82Zq5j+nahvUNE/8ldVrgw5
 PqMIakLDb8zK1M3KQG1AAYW4eNnDpm100Ivx3CZMNJ6+O5b+XZnFkVsN2+TOJaD41Evb
 qZ39PyFJZRb13x99O+CRE4JzYXd5hHcLlr19iLpYAiKJN5z4GfJT5Nyxcm7v55T1aVaw
 M2RZdNvJrovU512s1NxSwGsVfbWfbo1xpEkNDp0HjY58xWhdfuQBf7KrJHN9VLkiAVOV
 EVGA==
X-Gm-Message-State: APuU4Z+Qqi8mlr+d2j7AaReBqKjfHyePe6Z9zD7pO5XOeFFIASX4JDpZ
 Ef2SBmYOebvyeYb2SYnUCQm+1eotS0Baj4zdaWFj/oYQaQ7UJjv82yWAfihU18D5tkQ=
X-Gm-Gg: AZFdTZeqOYivUxLmWFdSPIb+8M02xGQ47ktCrtXeHwqSc7AP0Op0Gr4pBG/Q2Jamlz0
 uQXaTCGgn+ssAMCa3nTq3IZhZfP9rJEEU0yG5iXnLtdF4b+AHBvQbizQOSlZo82RIJCnEffIFyL
 s7SluWhD/xjJn8w8ak8MuNU/BYw5Pu4LesXc1y/TgeAGG5ECKfjCtNYkVrG+9gGMpms/gUK0l08
 rLgC62Wh4qvePvMVsrKVfk7vFeDvrfxYQeOc7W5e6spop/kLSFjELA4/81AFafkPAR12ErPPQ3X
 HWo0u1H3lsjr+cqUpfNrz46Ygq0Gt3VYWIIRLUeXyQJx37C/2Newltuw+3gC3d3kj1LB3mIx0g4
 dj2B9g7XKdHFWxbMRY/S3xzN+iDfQsNcaJobXl/PrXU5MpoByIVO0UckMS50t+5bxpsTjpflete
 tV/TUusjZjjvGLN1XPyl+HmnK2pHHDWX73fzx4FHoZfJuWM2qubYhK8s3p3mPrNnY3HWXaT8+uW
 JgoWUv2gaQW4VoDn0VIdnuxj4lO2JBk80E+xe6lZrf9tjYYldY5wvG7pdhYAPgpLonYpeV17LwA
 UrBBvChaPUOQveAhp2lWhcUa1DeZIvfkDJsqy/EQ8AgT4XbXEWWD/ljJpJ8=
X-Received: by 2002:a05:600c:3489:b0:4bb:d8f0:2088 with SMTP id
 5b1f17b1804b1-4bc0ecc4d19mr32879335e9.4.1796801323497; 
 Tue, 08 Dec 2026 23:28:43 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006239sm4104600f8f.33.2026.12.08.23.28.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 23:28:42 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH RESEND v2 0/4] drm/vkms: speed up composition with a
 precomputed gamma LUT
Date: Wed, 09 Dec 2026 08:28:33 +0100
Message-Id: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Four patches: a fix so that a frame uses the gamma LUT of the state
it is built from, a precomputed table instead of per-pixel
interpolation, a KUnit test for the table, and the CI xfails that can
go with it.

apply_lut() interpolates every channel of every pixel: 2.36M per frame
at 1024x768. kms_plane@pixel-format takes 160.1-167.8 s and
pixel-format-source-clamping 78.9-83.8 s; both are Timeout in
vkms-none-fails.txt.

A channel value is a u16, so a channel has 65536 possible outputs.
Patch 2 computes them once per LUT change into three tables (384 KiB)
and applies the LUT by indexing them; the output stays bit-identical.
The subtests take 9.70-9.84 s and 4.87-4.90 s.

Patch 4 must be merged with patch 2, or the subtests still time out.

---
Changes in v2:
- Rebase on drm-misc-next c157bf895df5.
- LUT_TABLE_ENTRIES uses BIT(16) (Louis Chauvet).
- Re-ran kms_plane@pixel-format and pixel-format-source-clamping: 3/3
  SUCCESS each, 9.753-9.903 s and 4.870-4.902 s.
- Link to v1: https://patch.msgid.link/20261108-lut-v1-0-f762d70ae4cd@gmail.com

---
Oarora Etimis (4):
      drm/vkms: use the gamma LUT of the state being composed
      drm/vkms: precompute the gamma LUT for every channel value
      drm/vkms: add a KUnit test for the precomputed LUT table
      drm/ci: drop the kms_plane pixel-format xfails for vkms

 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt |  2 -
 drivers/gpu/drm/vkms/tests/vkms_color_test.c  | 54 +++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_composer.c          | 47 ++++++++++++++++++-----
 drivers/gpu/drm/vkms/vkms_composer.h          |  3 ++
 drivers/gpu/drm/vkms/vkms_crtc.c              | 24 ++++++++++++
 drivers/gpu/drm/vkms/vkms_drv.h               |  6 +++
 6 files changed, 125 insertions(+), 11 deletions(-)
---
base-commit: c157bf895df548f74ff90cc1ae63067ee5acac68
change-id: 20261108-lut-4fde3dee44ce

Best regards,
--
Oarora Etimis <oaroraetimis@gmail.com>
-- 
Oarora Etimis <oaroraetimis@gmail.com>

