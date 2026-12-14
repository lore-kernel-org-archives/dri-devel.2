Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BED5606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUVKQIu8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E236010EC0F;
	Mon, 14 Dec 2026 22:24:21 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D27010EC0F
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:24:15 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso1293485e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797287053; x=1797891853; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Y7eN572wZTpQ40frZBlOmjkwwhx/pEfMqdlS23zyI2A=;
 b=vUVKQIu8MOsEneNk8EDoJXdRo2Tz3DbqKzbaYZoAIz2naEthD3LxwxgXXOVlgg3YTQ
 QuVR0VXKSXceF8YwMDdaIAAgD4t/eTht3zVn1+vID6l3jUtT0aomdp1iGXpsSyMAEVva
 PvQrgdEDp1XsJdes6osexZm/+8VbvgUNPPdA96+nCBo1gU4mdPQ/1TiNDN41SAvOm+cR
 +stkclU8tPt/CP+qaH3b8xz+R2TkU2vqg0OnOACPAb305whonTr/ddBfTEMEz++2kUDt
 8TUL8UealrZohIqINtLw09mnev4EaBZYKGIcx98bPxrYERFQOgNUPpIY0Q7B0Ff8Tf8r
 Beew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797287053; x=1797891853;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y7eN572wZTpQ40frZBlOmjkwwhx/pEfMqdlS23zyI2A=;
 b=yxz3Kg0BMSVtvenm4S54ITtHofe1SH5nRc9bP+MzWza94nhmqMjssCQDsZT4FdB1fw
 giQYWAeWROtebdd2KsAlskc0d9NWf0o1UoQ36yUdsRh3zFNtRHBxd+bZs1/WyrXw+NK8
 8RPdCWuZpN25vI7zXF7XQPXsFDvBDOJjLTpWCnbxjcqDHK5DWgODzGjqx5P+lDariLNL
 ptK9FwDqVhn6ucCDNxAx9rk2eSbDNxf0XaPU2Plcd9uuL19Z7dk5/Gbgq7774yrCJGvk
 GrFzcGb/SIg60WI8f2U6P7eCMMGFcaVovEcG+b8F0CgQtQbXjeWaz0VeSEP6ULrdBFeE
 ehwQ==
X-Gm-Message-State: APuU4Z+OyYQmTEz5uiEksYYRW71LONGPHeCDj1+2bD71u8wU6V3r2Poz
 nbx3v14PBP1Hv8QmDi7pxAarMD+QI90WAYvxNuZB+XwXTGFMV1x7PO2y
X-Gm-Gg: AZFdTZeD3X6bTurotcEiivvrxuHijDEW2rjHxfReexRjnx1biocWfZ+uhc6uj0AHCrn
 YbiyHlE7YY9SCIqD3nXpRwWqS6MN9FHTHQuCqvuV8xGmaVTArvafYBllfPuNmWc/52fT5wYcaU/
 pHMtTKDmtYLGAUyCZ5R45mWYEefeX0AKbvYhN9oWn7ji8AivZkkkWv8OxEhBm9frw6FTG8fD5fe
 TYKJJiRUKu7Wwufc1j9oLH7QnbUbUSe54vD+mzuNHTtrgpz5TJJh4P3Qix0a0Nc5OKK3X7O4LE+
 eybhW41QgWHf/zAJh5u2yn+O6Obrah6+wxZJkgA8ZOGPzMrr/agwSxKF20SQvWI6DZGtW842B1S
 yVTnHD0DL7XUNR3kIaSxbHYaw9NRfC0smhnTOq3Oq7hS8VuwL8BVfqS54Hy9coM2LrfUQ64K4v5
 hhDCl9fkAhDZXCGKVBn3bukJEnbYeGV/ZkvNnMcQ12xrQcL5C3JHGcaYwext2hRrUt4Zppy38G5
 4q8JrM8ZP2c4ihVknUtYG5r3G/GO234MbQ+Spvsn9+eU5FF4gI1DJckW41YDvExxFHsYljaOS4/
 YbDttMmRY4T6MthnPNpbgGXsmjByBfKRrQ/ZLbiTTTmEs4VTPMfgg4MRjaMJ
X-Received: by 2002:a05:600c:4e93:b0:4bd:868a:337a with SMTP id
 5b1f17b1804b1-4bd8b91a00cmr7891125e9.10.1797287053259; 
 Mon, 14 Dec 2026 14:24:13 -0800 (PST)
Received: from alienfox ([2a00:f29:260:a91:a2ac:c1db:ffac:4])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm38855475e9.15.2026.12.14.14.24.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 14:24:13 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Mary Guillemard <mary@mary.zone>,
 nouveau@lists.freedesktop.org,
 Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Subject: [PATCH 0/2] drm/nouveau: BAR2 sparse VMM and Hopper+ UFLUSH fixes
Date: Tue, 15 Dec 2026 02:23:16 +0400
Message-ID: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series addresses two BAR2 issues exposed on GSP-RM GPUs, including
follow up fallout from making the BAR2 io_mapping write-combining on
x86_64:

1. Sparsify BAR2 VMM PTEs on GM200+ MMUs and keep unmapped BAR2 PTEs
   sparse rather than invalid. Now that BAR2 is WC instead of UC-, CPU
   prefetching during FBSR suspend can cross page boundaries into
   unmapped BAR2 pages and trigger GPU wide MMU faults.

2. Implement XAL_EP UFLUSH for Hopper+ as legacy NV_PFLUSH does not exist
   anymore. This is important as r535_bar_flush() falls back to the
   hardware flush path while BAR2 is disabled during resume.

Mohamed Ahmed (2):
  drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
  drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell

 .../include/nvhw/ref/gh100/pri_nv_xal_ep.h    |  9 ++++
 .../gpu/drm/nouveau/include/nvkm/subdev/bar.h |  2 +
 .../gpu/drm/nouveau/nvkm/engine/device/base.c | 16 +++----
 .../gpu/drm/nouveau/nvkm/subdev/bar/Kbuild    |  1 +
 .../gpu/drm/nouveau/nvkm/subdev/bar/gh100.c   | 45 +++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/subdev/bar/priv.h    |  1 +
 .../drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c |  8 ++--
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 14 +++++-
 8 files changed, 84 insertions(+), 12 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c

-- 
2.56.1

