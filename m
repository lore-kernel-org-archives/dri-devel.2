Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF4E606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 10:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmDgGltK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCF4810E175;
	Thu, 31 Dec 2026 10:41:32 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACA7D10E175
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 10:41:26 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so3683245f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 02:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798713685; x=1799318485; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=n9000/mHK/i+ymcx5ZgL2UmITP0SurS4GYZpD9IPOX4=;
 b=WmDgGltKDnNlD0pFsEWLZvaD77uxTLHpUhOrEgnJEcvYojd66mObzleB27vdXGtUbb
 8P5IiZbcMWv5P5Kssdatx/EP4nSfGJhN254NILKbu2Hz4j6hdr9n0ID9MyRnlwYhOofb
 Mp+HGACVoB5AjtSshuPMLyMrZdLB3GqvxvhhyIZ7n1Iefke+d5zMZVSFOb8EmgZanBDJ
 ncjYZlYxC6mymCyk4OkO7QfMclkXx2HHqVEk/A9sEnURoFVvfK5raXqTbuNoe1FXoTDq
 JTipnp4IubFD0Ep35o9/E4BE0hD91Pk1MeBi6WRyTI+NmUrrnRD+pza0MW+kTSOmNUQJ
 5y7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798713685; x=1799318485;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=n9000/mHK/i+ymcx5ZgL2UmITP0SurS4GYZpD9IPOX4=;
 b=nlGF4TbLdI7s3ikFwlARtUKtS+SWVdOS35ljZuVGvzdsf1tk9N7y0smnXa0pifAKZf
 v3gGTjhduTTVFjUTP3YBv7jWVsxy9caVu1yJAqTcgdCYA6YSPvbY5Nv7XtUpzC5Hlx23
 1mju4RPlRMK/+CM+uEEvN/lDHmydeIKKA2poz+QPLoh8kJeEYvHCLhP4tEIOtGNcDcAA
 nlsWfqzawi2eFgCpy7yIIYZeInuLYebll/ta2sdnRyav80boKToHYgS1pK2HomUdrCDs
 h62dL+Aoa2U/iaXoq7/DF9HyQjGTaV27IEUu6ZiLSXV1SYtRyZglalaC3Dcwa1qXr0xL
 /1jA==
X-Gm-Message-State: AB4q+uFf6TfPtey84RhFPi4ttrmS2BbUYFHx8IY6csXKvByHHcqOpFab
 q4nAS4qJ+u5p+7YVRqN5bDIwx/kVD1OZuOAmE72A9n3C8mN2NJHoK/36
X-Gm-Gg: AZFdTZdhA1SZtcL41XKrJ6lYrlZJ84SCrOHz8AIiYsOAqPM3a5TjDpqcp+738OX6Hr8
 u6EtuJ27SHXuQ2v7jR32+S4ssbj/wtJPtoigSV0+vr4FonrItvROWE+DlkDw05FmKBdmjs7njXa
 uMTHtoB7uLMmn/1jRJY17zkHr87WFZu60Cwx0d+e3pc8LdWUt2JSINye1A7psRLWXsduzTXmGw+
 GdVWQqJKSz06sBzckkF3zVGhxR7G1oQi5dcc8VQzYHNrwz7YW3lnghzXBpYUyF8trMdp838coPS
 wm6InSpNYUwbY+O6v4gubci7DnOJ9dxbteePdwx1o4JZ8m4zBbeIDYXIE+jOjMF2bPbw3NbXjbR
 ffAMBMLhccNjX3VSudtacMvD2u6OsFzKyWe/YbLH1ol9YBSuzri/RWcxFzM0x4uLCt6rvh0m7AC
 9RHv2X0MB3w07pwmodYdD/muirEZoX6MG4vatS8epqlTGEFFwni7gJ/jqFRnXftBb3NZ1i9trc9
 MqEWUwbZfMB83M5etsrs/J7IgtdBq6tcWkrVEFYdIw1I5axXymJkPCHlmKJuYIydjgzNcRfTcsu
 MREMnXpJlIKKJ9KiyNGPV0oSAUU2c2aGXwuTPIZ7E7RD6dbL9OjaB9xy
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id
 5b1f17b1804b1-4bdcf85bb9bmr402127205e9.4.1798713684854; 
 Thu, 31 Dec 2026 02:41:24 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf4456d0c0sm108251355e9.13.2026.12.31.02.41.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 02:41:24 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH v2 0/5] drm/vc4: Fix async page flip lifetime and
 validation
Date: Thu, 31 Dec 2026 11:41:04 +0100
Message-Id: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAyF4atI1gY0WBdeRboYZ5I2IlOZWFHEu
 zuty4/H/w4wTsoGXXFA4lVNPzGDygL828UXo4ZsoIramohw9Q0626NHmXRG0Y0N2yCPIUjFTgh
 yOif+D7nsn7ftO4zsl98XnOcF82o9zHgAAAA=
X-Change-ID: 20261222-vc4-async-flip-fixes-6df5bdf0eaf2
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Iago Toral Quiroga <itoral@igalia.com>, Eric Anholt <eric@anholt.net>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Simon Ser <contact@emersion.fr>, 
 Mario Kleiner <mario.kleiner.de@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I was planning to complete the vc4 async page flip support, but once I
started, some existing issues surfaced. Fixing them turned up more:
checks were not strict enough, some behavior did not match the
contract, and there were other problems. I decided to fix these first
and complete async page flips after that. :)

This series:
1. Creates the workqueue on first use so it is destroyed before the
   vblank state.
2. Validates that async flips match the current framebuffer layout and
   keeps them from overtaking pending async/atomic commits.
3. Fixes the GEN_6_D async pointer layout.
4. Rejects atomic async page flips with -EINVAL, since an async request
   must either complete asynchronously or be rejected.
5. Rejects async page flips on inactive CRTCs.

The last patch was added later, after it came up in the review of the
separate vblank failure fix:
https://lore.kernel.org/all/sashiko-outbox-293754@kernel.org/

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Oarora Etimis (5):
      drm/vc4: Create the async page flip workqueue on first use
      drm/vc4: Validate framebuffer layout before async page flips
      drm/vc4: Fix async page flip pointer update on GEN_6_D
      drm/vc4: Reject atomic async page flips
      drm/vc4: Reject async page flips on inactive CRTCs

 drivers/gpu/drm/vc4/vc4_crtc.c  | 50 ++++++++++++++++++++++++++++++++++++-----
 drivers/gpu/drm/vc4/vc4_drv.h   |  7 ++++++
 drivers/gpu/drm/vc4/vc4_kms.c   | 10 ++++++++-
 drivers/gpu/drm/vc4/vc4_plane.c | 48 ++++++++++++++++++++++++++++++++++++++-
 4 files changed, 108 insertions(+), 7 deletions(-)
---
base-commit: 5fe591913550e288e3f19ef56d22f50481b397e8
change-id: 20261222-vc4-async-flip-fixes-6df5bdf0eaf2

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

