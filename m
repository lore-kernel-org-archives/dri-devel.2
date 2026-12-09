Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B6F606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6cFceg7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD56D10FFA0;
	Wed,  9 Dec 2026 07:21:26 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35EEF10FFA0
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:21:20 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb69f5b161so3403105e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796800878; x=1797405678; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oujTlT0WHYZRvmGvNGR4nU0/exL8CWtiB8ToJa4sSzE=;
 b=z6cFceg7ZFTNjoUc8fhDmNHEF0LvuLALzIBO+uKtp//+4bXVA8l21m+X20iWWvYkK+
 z+UWyroTgCIYRjDZW3FlfaxMdGbPejOQagC+YtU5GIg7nmZMBILfeW2yWG7LGxA1J7Sq
 2V9U2bEdvQK0E5BeDZwBKvACaxYKICGsuBM4H6zGo3hu/n7vcKyI79nK0LtP/Ed+QZkL
 lu5s++Mq5GRb1Qy98EQIM2jpnKp4013rY4xJrGlyBs9IHSTCAQFO39b51N7vcBtRXnKJ
 JrJ6bAvzMQZ/wVURDcJM5fY9YzMUSdIib1fAQLhUcrhh2wo9KlH+rLWNilZ834U49goz
 aPHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796800878; x=1797405678;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oujTlT0WHYZRvmGvNGR4nU0/exL8CWtiB8ToJa4sSzE=;
 b=lRMw8F/0NfZzwkQXFugnQ+V17UNJHyM4+0nNCVKq/n/Tisr0NvDYLpX0YQrR/i5a8f
 KafZhZVstSzAFWq41BILWWHjX1wfj7y8lk8xYKHTO3MUe5c3FFzMJLDOeuKRDyUgl7wP
 mT4f8eszKpfDUk2l/c13FOL6BMO2GYvAdkpy4ZODZxAOE5JW7abofiLaUyHkOxW+ZcMJ
 Y6umOwAg4lYOJzYNEIYt7r1PwcHc6QKut2YM06+LaiK/ZjaiXIzysxoqid6JXhM3Pqg3
 jokXJPSG1J3FceB8/MOiitzV9pP9Akj0m1+jmIwgVaw9ih9p09nV/ZF03hXOu6A3BzY9
 3f4A==
X-Gm-Message-State: APuU4Z8IphiRy3ULdz0zrTawHgQentpsIF8h7DVLkJ5EzF7DLJod6psD
 0Qypd9da5CBKHSCv7rfuuYWZ01gBVqM/k6mTF9B95zuylSVvugNnZ0op
X-Gm-Gg: AZFdTZez13z5QdxiD+QI39zabzpJdG/lXNWNVQAWAJ64Id+q5hik0qgP/siI6qxLIiV
 zgizqV7yelRXlmh/7SCEP49m0KT9JkG6ULjzGTyXebJpGJeObAdnIaFPrrtRB2741kgIyK+VpYa
 D16Oj+dO4NtjubAN2kdLYjjpNJ+r1PzI0SupGHnjZ3u0+AY2U3DgwtU48HTtaeC2rxWhCOl5biy
 tLIaKSW4/srli9DE2WucIfZg/RZIHfr/Iv2hXyJYXS/xyVGDyFGPNhlM4k/OSzeq1L7NNU2CsS+
 qIHcyz1l4zJHgDReTnqQtqtBHm+SzI5M/OLC8/7Em/WNLnt81rp/fB/FnH7ZH39ZTE6Zhm+Ud4x
 gUMM9csUVpNBqqQDHk+Z1U+2LsZYVmMOmAvh244ZVMn4oBs5ZRo1LJfZfYPI2YQcLZxhFlktRjr
 9nlnOHWYQtfRimhi4EdYCUNux7m/i2zl6DkZSPD1/Jn16aU8KYbeBxHIwPF82kv8dE94VNYkxFs
 11ZRgp9v7bxJcFs/uJm594/8eg0uLVxwEVPzN9tchfIPOO41FgkFAjPAXGxKIfXWSNVJ6OyHDhs
 xypPezK/d4OIaoU06burv+49oKsIvHXd67f2tA==
X-Received: by 2002:a05:600c:548b:b0:4bb:db77:2a5f with SMTP id
 5b1f17b1804b1-4bc0ed3a0c7mr32915275e9.28.1796800878523; 
 Tue, 08 Dec 2026 23:21:18 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm4376523f8f.52.2026.12.08.23.21.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 23:21:17 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH v2 0/4] (no cover subject)
Date: Wed, 09 Dec 2026 08:21:01 +0100
Message-Id: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WNwQ6DIBAFf8XsuTRAiTY99T8aDxRW3UbFAJo2h
 n8v2FOPk8ybt0NATxjgVu3gcaNAbs4gTxWYQc89MrKZQXJZC8GvbFwjU53Fi0VUyiBkc/HY0fu
 oPNofh/X5QhPLtBgDhej857jZRPH+i5tgnHVNLW3DNSpj7/2kaTwbN0GbUvoCDRFjbagAAAA=
X-Change-ID: 20261108-lut-4fde3dee44ce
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
- Rebase.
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

