Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADD7606A32A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZEwSC1E+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0340810E052;
	Wed,  2 Dec 2026 12:50:17 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A0B810E052
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:50:11 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so101086735e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 04:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796215809; x=1796820609; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tiSXlCQP3MntqpR1k04cquf0nSBOPPxub/VzLUTGgTo=;
 b=ZEwSC1E++WnRYWkKTlMPmzPjJMTtEXFHLJJD5OImvcwJRUwP3B1OQ6/XzwvWIiZ2MY
 T5wbLf+KekhUtKFwwD07j7cOX1vWstCGtJ2DBTHa0DWiISlwsQz36B8KJZQkgRS1R8jG
 oddSYBfbI7nQ40wNLMhHyldsxFDGqVTyctNDGxueLxIc6bWmmes6v5JMH3cTn2oeMD8W
 GLfabTOr0cVtphVDF7/oKkx7LOVB0Nsb7ZNQ+NovQvKdDGPbnH5U6kwxmz6EiFHDboa0
 ONMB1bk2c9pbuyCts7+HYrG7hyuA+y6D5VlTx41ktF3LAjNvS/mIoV+V0coKc029+BtM
 VBeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796215809; x=1796820609;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=tiSXlCQP3MntqpR1k04cquf0nSBOPPxub/VzLUTGgTo=;
 b=Tu1YcD8MishEu7DEc+UcVRd+2C3ZhzV1K2WL2G8tj5UqhD6T/E+rtKnJbInBfEFPbY
 URkqgFG3SgJSgNHSTCgqW5+1GMi5TJUfskQFwitgF7SGL2i0WwCd2TTu7TADFxE1WvU5
 6x7vEwFge+qwy5tQOxVDJpkAtzVENRSSDi9n+1t2Bxy0bJKrJiovpuz8u5lpIJXlLlK4
 VUq/FyN25SS+VdZpNV8atrajZFFxB0Fpori1khaDvUCijWZXZXupBZTE+Ac5hWTVTDBz
 TXDXbSMy7HEfpxLPgWuJa8/XNojUzazT+LVfmjyBWMd3PPnjGVdc8MTBognfZZ4RgldU
 3SPg==
X-Gm-Message-State: APuU4Z+evRP+/O3CQGjdjIXpKMA6dg9T0VEuwKH4p/0G5rP6+4IVaa9q
 8qjjVMUOIE+qygmfNV68Uscfwu9G71Oi3bcgtWmKLbTpL0V33LKLACgg
X-Gm-Gg: AZFdTZcfMzj4XKets/D4AmOiea441xdGdI/wC8krTZjNYyHy6ek60so4PBOXZagLlVR
 pDWUUi1nc27jJ0MJZasQOdn4mUdeBOIVLy4TdM8XzsH2t7gNEOcnFkIlvFpvuF9oYBM9AvZQwm0
 H59tc7q1aNLv3sBUNrdlh5Je554h2xWAidb3kua48kuiwnVrk6RXA3m8Z+R7uF29Ti+f67usUi5
 808v1+jdDgDVIwZvGTtEWmG+TxCkVWp5y7N/9wbktadmodgNAdkeVHF+6EPPHkdhv/qTs8HRK3A
 0sBbvB/O/Z9Gyf3WXtjHt5oDb4XL3G+SVsbXFKQ7nfIkaYyPqFyF6TTK9L+ty18p3vDeoMLGEVE
 4j51ZDJoTatFJcYnJwG7YidCcFOo5vQ9KcH3436piy21O3jRSa3oiHhTQaLLRdmF5QpUCKBbpLp
 0He5A0leWjUxfgcr0rIzYsecpTuTJksCDtR2uxjtc9lKNiGVbus8eFeFLrUd3qnoWhmBtabRsMB
 liBJFNDCLqMeSxIEEGhFVLJDBT5Xd0r9gR8COL1MEkQUbdlwxNFIF42tZwtdI3oBUX3BjFiv741
 hixKX0gN0sPJb8LdI9/DY4gM0fPmcukaqWit9Q==
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id
 5b1f17b1804b1-4bb887e265fmr757069725e9.3.1796215809166; 
 Wed, 02 Dec 2026 04:50:09 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm53198070f8f.54.2026.12.02.04.50.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:50:08 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH v2 0/2] drm/vkms: guard the empty-plane path, re-enable the
 cursor CRC tests
Date: Wed, 02 Dec 2026 13:49:51 +0100
Message-Id: <20261202-vkms-cursor-ci-v2-0-210aae7dd3d7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1gZ0HIbaqxQXbcy0aamWxBFBv
 LujXb7F/ysYq7DBtVhBeRaTcchwZQH0ug9PRumzwVUu1HVT4fz5GlJSGxVJsPUueLrENvoAOfo
 pR1nO4a3729LjzTQdF9i2HX0a3QZyAAAA
X-Change-ID: 20261130-vkms-cursor-ci-94264c8f9f46
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_atomic_plane_check() rejects crtc && !fb, and the active-plane list
is built from crtc_state->plane_mask. That check chain is the same in
6.9 and now, yet 6.9 panicked in compose_active_planes().

vkms is not a hardware driver: the composer runs on a workqueue and
reads the state asynchronously, so the plane list it walks can differ
from the one the atomic check just validated. The panic was seen in a
worker, not in the ioctl path.

Patch 1 drops the skip, the expected failures and the panic blocks. It
keeps one skip for cursor-suspend, which passes on real hardware.

Patch 2 keeps planes without a framebuffer out of active_planes.

Changes in v2:
- ran the whole kms_cursor_crc suite: 62 subtests pass in vng on
  7.4.0-rc2 and on a cloud runner; all 63 pass on a real machine
  (55 SUCCESS, 8 SKIP, no FAIL, including cursor-suspend and cursor-dpms)
- dropped the panic comment blocks together with the skip
- kept the empty-plane guard and explained why

---
Oarora Etimis (2):
      drm/ci: re-enable the vkms cursor CRC tests
      drm/vkms: skip planes that have no framebuffer

 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt |   3 -
 drivers/gpu/drm/ci/xfails/vkms-none-skips.txt | 678 +-------------------------
 drivers/gpu/drm/vkms/vkms_crtc.c              |   4 +-
 3 files changed, 4 insertions(+), 681 deletions(-)
---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
change-id: 20261130-vkms-cursor-ci-94264c8f9f46

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

