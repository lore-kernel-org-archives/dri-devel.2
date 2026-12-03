Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E933606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XfxV4kjD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0767E10EB76;
	Thu,  3 Dec 2026 21:21:43 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67B0D112BBD
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 21:21:36 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so2110905e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 13:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796332895; x=1796937695;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=24tDyp3iP7f+gBC26C3HwovODfZZRcZxoW/JUhrYvJk=;
 b=XfxV4kjDJNNr1xzvwf3/sgGhjgmN/YIma70eJrGXzk34hGsN050guVjJTyhX/EBx9u
 3YK7GEjDtB2g5HudKJTq1rQ+7u3kbcdNPJykvxCbN3kTNVQ6x80OptoAo+sNwohIPsgn
 UGngXjaQkyvwpdm7BS6EywP07Cdpu0iVJS3Mbh/zTzqwRZKFLoXKPdVNWN0WlDeF27My
 U8y+j9KM1wEHRJvverScHUOv16hgUChgZmk4jP7O/OMfsTacS011y2V1WVZUbAzOYZee
 oGSj7auUDIVMYAe5KGPKLG+HeC89j3jr00JxwHG8pXol9BNzwikfA1JX/3Tn4haIQlrG
 4WcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796332895; x=1796937695;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=24tDyp3iP7f+gBC26C3HwovODfZZRcZxoW/JUhrYvJk=;
 b=u7S5nRXU1cX2mCntsACuMD2rPx5qSjJxIj8Fu1v/SIEMCzW1CbDo78IcbMkDUyxrxD
 416KzviZ1ymeZvlLNnf32d/qTAOj4A6ZMzkDcFIgN/mR7QU99Kj8Tzja0WRn9gAmsMLG
 0bO4STnILeEkuSCO0MsahwwaMCyxUALGh3Zsn3gpvcXQTq/tZxmTjruRHNQqgt4Al6M8
 2a8iJuF32R+3LG9S7Hc2C5nGv/LbUdCesb2iq56MI/BgdZL5dNJmaAzeoZ1SZ+zieeez
 jG5YttatoTmJqVDDiRGyfazvN4gfrI7LB6mXhbpT5oHX9uA1qiKhCIkvfRATr+9/XT9t
 p0zw==
X-Forwarded-Encrypted: i=1;
 AL+hErHjVISGb21MNlPfhgSp2VmmAwG2cZnbA5v9qQ82FXeeCOG1CTZA+kL2CLnhynzgsqnvxCX6XoagkuY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8s0Ti731b6YUQVjLmLE+RvyR0uuKDCW5dJOIFYCtkjaZxRsikk
 6jZnO7FeF44VQonrxFeZP/Jf8MYlgBE+/cJvBpmKJXsTmJZA2bY3kyKz+yfx9BM65Sg=
X-Gm-Gg: AZFdTZcLKRXMUyxJbCqWUdNwYdq7QNBJKk5mHt7lXUWDmMoPbtszkUG5wTB0xjJyAfS
 yIi/We1R6dVtHzM7VRl75GLmXSxNykdWcpGHg21gWa0qTdVJXmxpTYJR8Htax4NaJpyTuGPWkGE
 PJHrUMx9u3h7qPobcObds/cMLIPo7dyYOntyFgLsM5bO4pn/ZiPJuaFLALT/PXA2rmgc/nDLKbL
 yy78MmedSAbzHCMZTBpS7jDYB6bnJ053cxneoYeFnlO1/ZD1B2oNbumVPH3lX6ngoM5A3hVOTyM
 JLsDMObkV/cWkwdoyIbZb2t5Hl2AYjBfeOALf38slNE9WG6fi8eiuXR9mz2BI4Vj00OWuwN2fz0
 8YszIzH/NoKZFXZIFX01Ed00x7amkqlKCachC/sUqUqVa/ftf7XTbXCUjvA0hxWwLU+1rl/biek
 /RAwfA6ClwbAnykO1Se3imfuPLxiHIMyOGAfjN9fjg9JsAaPzsFqCBvDSSkVD4ZMLvzkrzkZfI2
 AIGNUOm7eivgaL8/ktwYiyAPy+4v4hOB7x5YmP0cBjiNY/Kk4tgPexN3Zmk5npi37qjRyPvFJfe
 xpnTxgnO9VDDdDZcgfk9cQtjxwgnvpTkA3I/IQ==
X-Received: by 2002:a05:600c:638f:b0:4bb:7581:2bb9 with SMTP id
 5b1f17b1804b1-4bb8892692dmr812185695e9.22.1796332894889; 
 Thu, 03 Dec 2026 13:21:34 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0d4sm1384466f8f.29.2026.12.03.13.21.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 13:21:34 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Thu, 03 Dec 2026 21:21:29 +0000
Subject: [PATCH] drm/etnaviv: Add HWDB entry for VIPPico v3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vim3l-etnaviv-hwdb-v1-1-02a643521995@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MWwqDMBAF0K0M99uBPERptlL6oWZaB2yURNKCu
 HfBs4BzoEhWKQh0IEvVomtCINsQpnlIH2GNCARnXGed8Vz16xeWPQ1VK8+/OHJsbWfG6B99O6E
 hbFne+r/T5+s8LxyNZGJkAAAA
X-Change-ID: 20261203-vim3l-etnaviv-hwdb-d4160bd3974c
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is the NPU found in the Amlogic S905D3 SoC.

Feature bits taken from the Khadas common_drivers vendor driver, branch
khadas-vims-5.15.y head 3a11a86a02e7.

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
This NPU will be supported by Mesa after a few changes:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47056
---
 drivers/gpu/drm/etnaviv/etnaviv_hwdb.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c b/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c
index 54e353d61be2..666040d48667 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c
@@ -260,6 +260,38 @@ static const struct etnaviv_chip_identity etnaviv_chip_identities[] = {
 		.minor_features10 = 0x108048c0,
 		.minor_features11 = 0x00000010,
 	},
+	{
+		.model = 0x8000,
+		.revision = 0x7131,
+		.product_id = 0x8000001,
+		.customer_id = 0x99,
+		.eco_id = 0x2000000,
+		.stream_count = 8,
+		.register_max = 64,
+		.thread_count = 256,
+		.shader_core_count = 1,
+		.nn_core_count = 2,
+		.vertex_cache_size = 16,
+		.vertex_output_buffer_size = 1024,
+		.pixel_pipes = 1,
+		.instruction_count = 512,
+		.num_constants = 320,
+		.buffer_size = 0,
+		.varyings_count = 16,
+		.features = 0xe0287cac,
+		.minor_features0 = 0xc1799eff,
+		.minor_features1 = 0xfefbfadb,
+		.minor_features2 = 0xeb9d6fbf,
+		.minor_features3 = 0xedfffced,
+		.minor_features4 = 0xd30dafc7,
+		.minor_features5 = 0x7b5ac333,
+		.minor_features6 = 0xfc8ee200,
+		.minor_features7 = 0x03fffa6f,
+		.minor_features8 = 0x00fe0ef0,
+		.minor_features9 = 0x0088003c,
+		.minor_features10 = 0x108048c0,
+		.minor_features11 = 0x00000010,
+	},
 	{
 		.model = 0x8000,
 		.revision = 0x8002,

---
base-commit: a5646fb87c1c70c9da9f2f173029d5b6cd4773cf
change-id: 20261203-vim3l-etnaviv-hwdb-d4160bd3974c

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>

