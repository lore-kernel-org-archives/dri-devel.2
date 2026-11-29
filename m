Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B96606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LotKnx/u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45B6010F0AC;
	Mon, 30 Nov 2026 15:17:23 +0000 (UTC)
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com
 [209.85.210.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E851510E14C
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 05:01:01 +0000 (UTC)
Received: by mail-ot1-f53.google.com with SMTP id
 46e09a7af769-862b76e3c8cso4120078a34.1
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 21:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795928461; x=1796533261; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yheUDP7W22PeKOyEYqLTcUmV5fXp8bObQqhGexSofSA=;
 b=LotKnx/usfX+qcQwiulDjUI0a7gdQzgtm+iaiiy4loxHmj3Z3hOGFwqP/zp12mDrYC
 QyPDGiEf0kek1SrK8TZpL1tAw9Td+FGxDFBEfq/idr+mIZpuVA4K69j8toleV/PcacIF
 fWFu/fXUi9eHH8Lp6pvvJP1H8F/D4LjZfVFQc1E8uH+sagwEj0EsnpqjL8NM54LTNRL0
 6yqWIHKZd+FIP+cYaQA+8tP3ZL2O8tFQinCLFW0n9EzpGVdRwPYO0JfaoKiTlwSJUsjC
 Z2OSJpCiKxZXdur9CNSvsMx5ZjnQ14PtL2B8DD0uu3tlT0LqMnVpIIkWEdBqxKr6Z8lt
 bVGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795928461; x=1796533261;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yheUDP7W22PeKOyEYqLTcUmV5fXp8bObQqhGexSofSA=;
 b=gyq4zXUJuwmlS4b++r5cFy54znuXSzAvL4e+UUEJYEuM0eoftWwNn7TgH5Os5QC1Jn
 gzU6CQK2QyZ2h1ZuwcgZsSBQfljbcIFfDO1HcxryyYN2h7tTlElROED5b9g3a0oWPvId
 t5Ki/gPWKa7OdS/4B4Ppc2Etg/0gkRTgl9iqUV7lP0GWF3syiZHPocubcIobOvEiSUCJ
 A+famwnPYRXzeX/QmvBfipEwBqSu2wgMzc5hUeD8tJ/+H0mFSd54AKxwqfVjnwnRyruW
 uc8IITuGDKX+QrFbwtrYKXI6pUPR/x3qcLdf8K9ZIQGNSz41qD0RlngpcNrch4Wpksk6
 AcIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGeHIpf2XfbRwX1wvqIjsbPMw+c78VZojGnPyYTC7AtvxNNiTo+WVSdISuccl+eUPgoOHu0O4TqtMo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9FJBZhINkQUJ3d4Hhe3OnlXQYuyyezJ11XHkX65E/Fmo/b14sq
 Wunb4XMj+dAWTspHWPwNjGyLf3tnk+kAHF6hzgeMZmdoliibUOIyoT59
X-Gm-Gg: AZFdTZfSIKdV/6N9bYhStM5TmNUwf1DS/U+9Nbs97uzvz2u/Zv6fKq1ZrYkoHkSPG5Z
 6/fqfCnEDZLs3IuHvDQeQTSigjIFXqKRxy4ikYsv0RMJPhUkYaUkfaUJqeiCDKyDN/xlwLI5shm
 X43H6xFcPe2wxsB4T9WapdAFV2B5T98dtlW0FofCnYNHu1FdlW/XfaRYJH6aapbajt/WeuO8+7u
 xxpRNgSRfMnU8I39PA9ejczaj3QXLDpBth6MBQ5MOlOK/e+uWFt0B7+wfAQAFspXWdx63UduvZS
 RoJPyMypEi5FZxUnRZtGVPygZtHzCRcYMPZ04rU1P+qe04yN5Z+s1Z7+/j+yAvB74tCOs5LSbBB
 5VHEs1Y9jgU7SquafZ5nkFnldIuM70OY7+Gpu52IaqlzAVfAD7jA+W8HQLpNLwagvf35lf2QfPL
 XNKJsTtCNNCG6R7g88pmRJI82JCvoeB9MBMnV3XRkD3PvyO3kKxxW6X8ITWyp4U4vFvkIbvJoDx
 HjsAO7vNAwLtNNq9wG6C6d7jPqPfmMkbXwcnIb+mJtWVk8d0qgTIQGAiv1SbCDhhofia4YtUKw2
 pcB/oyfVKCzpcyLexGeCAPdP5ir48I8KgRzIzpxoQ6pafMy9qeI++9BwEzkh0fsICif7JPS2n6s
 V3xs6bQB/SYDtosNeU/G/RUNowNYuEo7SfsnUg6iMC7uSYJqC24tGk8emr6wDTkowqGo=
X-Received: by 2002:a05:6830:600d:b0:863:a948:280f with SMTP id
 46e09a7af769-863a9482b4emr3000656a34.30.1795928460839; 
 Sat, 28 Nov 2026 21:01:00 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168f6d33sm20192329a34.18.2026.11.28.21.00.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 21:00:59 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] drm/nouveau/dispnv04: Fix PCI device reference leaks on nForce
Date: Sun, 29 Nov 2026 05:00:51 +0000
Message-ID: <20261129050056.953620-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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

nv04_update_arb() and nouveau_hw_get_clock() read memory settings from
functions of the nForce/nForce2 host bridge. They look the device up
with pci_get_domain_bus_and_slot(), which returns it with an elevated
reference count, and pass it straight to pci_read_config_dword()
without ever dropping that reference.

Both are called from nv04_crtc_do_mode_set_base() through
nouveau_calc_arb(), so every mode set on an nForce or nForce2 IGP
leaks two references to host bridge functions.

Keep the device in a local variable and call pci_dev_put() once its
config space has been read, as nv1a_ram_new() does for the same host
bridge.

Fixes: 6ee738610f41 ("drm/nouveau: Add DRM driver for NVIDIA GPUs")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Compile-tested only (x86_64, DRM_NOUVEAU=m, W=1, on drm-misc-fixes). I
don't have an nForce or nForce2 board, and QEMU does not emulate these
GPUs, so I could not run this path.

The lookups could in theory return NULL; that is unchanged here, since
these host bridge functions are always present on nForce chipsets.

 drivers/gpu/drm/nouveau/dispnv04/arb.c |  6 ++++--
 drivers/gpu/drm/nouveau/dispnv04/hw.c  | 13 +++++++++----
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv04/arb.c b/drivers/gpu/drm/nouveau/dispnv04/arb.c
index 1d3542d6006b..15859ec5a532 100644
--- a/drivers/gpu/drm/nouveau/dispnv04/arb.c
+++ b/drivers/gpu/drm/nouveau/dispnv04/arb.c
@@ -209,11 +209,13 @@ nv04_update_arb(struct drm_device *dev, int VClk, int bpp,
 	sim_data.two_heads = nv_two_heads(dev);
 	if ((pdev->device & 0xffff) == 0x01a0 /*CHIPSET_NFORCE*/ ||
 	    (pdev->device & 0xffff) == 0x01f0 /*CHIPSET_NFORCE2*/) {
+		struct pci_dev *bridge;
 		uint32_t type;
 		int domain = pci_domain_nr(pdev->bus);
 
-		pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 1),
-				      0x7c, &type);
+		bridge = pci_get_domain_bus_and_slot(domain, 0, 1);
+		pci_read_config_dword(bridge, 0x7c, &type);
+		pci_dev_put(bridge);
 
 		sim_data.memory_type = (type >> 12) & 1;
 		sim_data.memory_width = 64;
diff --git a/drivers/gpu/drm/nouveau/dispnv04/hw.c b/drivers/gpu/drm/nouveau/dispnv04/hw.c
index 8b376f9c8746..4b29b77baaac 100644
--- a/drivers/gpu/drm/nouveau/dispnv04/hw.c
+++ b/drivers/gpu/drm/nouveau/dispnv04/hw.c
@@ -223,9 +223,12 @@ nouveau_hw_get_clock(struct drm_device *dev, enum nvbios_pll_type plltype)
 
 	if (plltype == PLL_MEMORY &&
 	    (pdev->device & 0x0ff0) == CHIPSET_NFORCE) {
+		struct pci_dev *bridge;
 		uint32_t mpllP;
-		pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 3),
-				      0x6c, &mpllP);
+
+		bridge = pci_get_domain_bus_and_slot(domain, 0, 3);
+		pci_read_config_dword(bridge, 0x6c, &mpllP);
+		pci_dev_put(bridge);
 		mpllP = (mpllP >> 8) & 0xf;
 		if (!mpllP)
 			mpllP = 4;
@@ -234,10 +237,12 @@ nouveau_hw_get_clock(struct drm_device *dev, enum nvbios_pll_type plltype)
 	} else
 	if (plltype == PLL_MEMORY &&
 	    (pdev->device & 0xff0) == CHIPSET_NFORCE2) {
+		struct pci_dev *bridge;
 		uint32_t clock;
 
-		pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 5),
-				      0x4c, &clock);
+		bridge = pci_get_domain_bus_and_slot(domain, 0, 5);
+		pci_read_config_dword(bridge, 0x4c, &clock);
+		pci_dev_put(bridge);
 		return clock / 1000;
 	}
 

base-commit: e950f467b8adbfb2f460d9b9454280cdbf597885
-- 
2.56.1

