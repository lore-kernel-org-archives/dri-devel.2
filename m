Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DAF606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C15zPENQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEBD810EDA1;
	Sun,  6 Dec 2026 16:21:24 +0000 (UTC)
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 990DE10ED82
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:21:18 +0000 (UTC)
Received: by mail-dl1-f47.google.com with SMTP id
 a92af1059eb24-1b59dfe466bso3253735c88.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 08:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796574078; x=1797178878; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IiPrN/s5sVlxQsofqiFsDm8HmTSJQ1xxiBIN01Qey58=;
 b=C15zPENQd+AWyY6iPYJ7emal/3iTHtcsOAuACwnZ4EHiUhTF6mghkgzkDtfo5f2a9j
 REi7xWQHIeBICFO9EdGymG+r3s7hgz2bWyuTKRzCfRC3+RoPMCFCqvmc3BByUhCoalsA
 sDZeuDUEkooX1JT7rzMBq/NNvmlj8Faymt23etfxIkN71G8hT/3rV7LO5nmLEjp5DYgK
 O3X6Tmya1rPNwRobbvmcY9DQt8E6KR5gxp5zE2c9DksMyrbvT5rD7lYJXTeffylGG56D
 yu74++wr/ym2YS95VK6ns9v0z2f8mFzW4H9poKJU7pTzPtDvFm2Q58teK6GgnIQm/JdB
 tuCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796574078; x=1797178878;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IiPrN/s5sVlxQsofqiFsDm8HmTSJQ1xxiBIN01Qey58=;
 b=S/73QSkQFYRMswUHk/PIFKV3XvI7ViUpA946zoHvhuacfBQlapOpCQFgpZK2+do1oQ
 Ezl2/R/48e6N/AmbNrddKyUcbJ/rF6tLl6wJnImGaSR5MeE7cdG1JbssEGcm6FOWIR0d
 H0QzojbVu2eRkJ34PKVyInjDbUWFZQjE8MglpDDl6BsnEmIeOtSXq+7fWWb8T+seBxAY
 +AVEMdJypk5s9alg+3cHOlokt0Q/8NaNEs4RTNFqUDQXHD9DGevUAl1LFI/QeY/2pcYy
 UnYr94OVzWnWFi06aKxodjR4DKkD2bnRpvQ0KESSBhtiV3FBjFmlJ6gnyhOLuwFZpw3H
 P8gw==
X-Forwarded-Encrypted: i=1;
 AL+hErFgDNo2Tuhpogjt7d98gIMg2OgP5vXKzwsTb4HJc3ORXaulVBeif4hPqP9Pgw5B0CBQkj5PvkzLOQs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8nTedxNAw/ibr3V7do0v/ORskGpwdG4AXlGdERgkBR7NxZGxrB
 /dQkSFNLyWkaGkqAkgtNX0g+sw8F/1cSaJtQHR12FSyeNoeWCsXMImLI
X-Gm-Gg: AZFdTZexPatrzI1zXvv5cu82s3tB76fLB5p4Dj3RYivohdHswoxLLfaJLebwCPa+ZiS
 1lwthZBvMNErgAaT6Ic1dcXlyisWWRvpNOt3MRuwJ4bICBKcYsmwwbS4HSZ7+HxZx/IbTyvnrBI
 +Ogo66pmr9eqQSukNYwyTF22ppor909SszQyVw3cZGpdJ+vd0yCOaVcrAWUYf4EPgqKIHcdFm2R
 bdvRBdZ05Gnmytdz3GM1BFNEy9xpq1k/mUbpj/XdBiUpnj0aH8Ec3h5UvzEyJRhlRwQpwjt0mBz
 5bniIQBZHQbU5Y/x1KRT0euX3f9YkJDs0jZnEe255UGJ6Vw3YKFMPzN83NgkC0OPkEXGhItt/Zr
 SZ1E3dUqIXg5jb5g4D4LThhe98mPzcVoeuhz43tSeazBoGOcns5G0kxdPYeZWeY+Tl9zSz07erq
 u2Ifv/LkM8g6HuROmgon9t7l1Muron+w40a0puLqmM7Jd0sug33SMENrhm00LNm4vo7/Knvti+1
 R1ZZue2/aXq257VfFPIWb+AFPyTAL2Jv/vI68PX884UnHbV+kwEJEY7ppQr2A66sdriXBqXkaNU
 rHQQpGNIm73+hKLFgrCvBn8lAPK/Ztp2p7l3ng==
X-Received: by 2002:a05:701a:ca04:b0:1b2:6a1d:bf58 with SMTP id
 a92af1059eb24-1b5d7118c60mr8303383c88.38.1796574077789; 
 Sun, 06 Dec 2026 08:21:17 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646217esm24288716c88.11.2026.12.06.08.21.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 08:21:17 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, kunit-dev@googlegroups.com,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v3 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 13:21:08 -0300
Message-ID: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
References: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Changes in v3:
- Update nvkm_pll_test_gt215_fractional() to also exercise fN >= refclk / 2.
- Mention nvkm PLL tests in DRM_NOUVEAU_KUNIT_TEST Kconfig help text.

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  11 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   9 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
 8 files changed, 422 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

