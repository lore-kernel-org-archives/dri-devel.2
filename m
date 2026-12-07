Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB77606A321
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5jk3TLz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED66F10E3F4;
	Mon,  7 Dec 2026 03:28:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DCA210E096;
 Mon,  7 Dec 2026 03:28:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EB04D61B3C;
 Mon,  7 Dec 2026 03:28:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796614126;
 b=eyqUht0+8zoAggdOF3/R6EFZprN+/AZaSq/il4Jo572QqY85YJjmBGIlVZR5djHqWeMB
 FTYOE6gW2qSxgB6daMWktu80lPyCBedycXIvRARQo2XbTsmA3jBNla5lfYuxiR9sMExVP
 uJUbAdG//Cbj5F2cW9gbujpDSmdmlIS3g4Vx9StHy285aW7++vP8goa/UReAIwL85TDPF
 ckJ+lfBc7QQaW/I2TC6kpfFHYDH4zhFcQUO5beF+kp6s8OtWl5gTBT5HSu2gY+jKkcJ0G
 OYoipz6GbeOJATcyAthizDgraVrT2to2GEbIm9L/iJymHrbq4Mi4iA5FfvV/E+B8u8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796614126;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=mKHZWhwpBeEYp5UAklXDIzDVEpDCEuze8ofE3AKFn8Q=;
 b=EEi4XYkUmjz4V3+FqJlP5WnrdzDAR4e5GTfY+Nbh/7843g74GLk2L6zRPJikzGsk15YH
 STiyNJaJqLB56n+VBxO/IcoJuacduwM9h4xNSg5y6csTOsRkO32VBAnim4cdtdePCiqom
 aYE+W0EjaCDA2VknjlK9xo4JzbP/hXtwMh22hRz+DDxCIcDMMF2lXkGzs/L7utAy8p+m8
 96p4dcQ2jHUoRbBgICzXUcAwTe7e904WScY4vTlV4fEnSH+DKHsbY0m0B6EeHT1fYUbfx
 y0KZe2TiPj7XXK0KL7bLcY/AQeK22xRpQndYu0LngESbWl2UwbsNsuupUBvFPg8R+cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C28191F00A07;
 Mon,  7 Dec 2026 03:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796614126;
 bh=mKHZWhwpBeEYp5UAklXDIzDVEpDCEuze8ofE3AKFn8Q=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=k5jk3TLz831TjFiFBno67qU+Tq2nPFLaLGxt40ND9zf15Ht6kaJLZdpEfoTdLVmAe
 BWv24a8Ayerty+MiPS6gu74JgGgRqRjxdJqlRQcEU4W6SQ35jHgn2bGbMfYEUNN2Nu
 7Xh7+193VwHR4VSt1/f5drhthinlrRti+LvaVzJMVlQ5LrY0o0djZAXOVte/tFsjll
 fQUra8G2SP0f/01IEA0F0X9ImiQjx5ciz1pC2X4urmZ+aMhtFVjreCsPZ1+MHYCtA2
 CqQlVb2AyVpx1P7GprYNqmi+pThLpW3K2cs9mn65vWitASerW2Q7enPrSmE8DhMKEn
 OIsGe422GaIVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id BE0AB50AC8;
 Mon,  7 Dec 2026 03:28:42 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Mon, 07 Dec 2026 13:28:37 +1000
Subject: [PATCH 7/8] nouveau/nvkm: move mctp definitions to a shared file.
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-nouveau-cleanups-v1-7-8f214108993f@redhat.com>
References: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
In-Reply-To: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3970; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=24puvclgA0QFmF7hOfgv3SaCP1m8W0pNP2jsLC7fj7A=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrFifmjTbVImpGPhZZLx+ziktNJsGpA9BntjacC
 bYDuuenX0qJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxYn5gAKCRAMdPNZecSG
 viH/D/9K9+/UYwWSMKThwKk5VJvEsHvRaKiIx7U3GNiKgY2UmpdAaR+ivwToHDKxhsgwptWopwb
 1j7Qm2MSBSYbJH9CGheQjU8OtH62zVI0mDqy7RMk3gLaGHnbKHzmEIy7LzXkYCKzTHF7MZPqRjQ
 RPQ6JzISGWoqrCa1h+hECDem5OTpHfPEUwXNZfZZp7Wk3BfSYpIMG+ruxhrKuzluDPaq1Ebq/k8
 sjVDGHrQjE5s9fRZ7QLGypakg/cit9s/q4+oPc8hAaF+wB226mylAT59IoieNcZXJEo0GNNeK7h
 OccYBnmdZ3RCB7e3hokywKACdH7k6LZ5dNsFHFDzvXZqpZ+xD07k0118nhAMDSBj44/Rm4XwEqM
 fWpsagtzN95AEZmiUFS3Hu8+hANycFEi98N/hI4st8zNtM8ULPZsaNvSU6Pd9WWFRUonD3GVbCg
 Xspil+nUtGNzKl2EqwB3xIgZMHWiUuOK1Lm7ekO0NuURONISxugRMAmb2C5B/ce0ESGnMJBcCwS
 v2e3giFkKamGlZHLk1Tvr8U63TsC4iWoKqpw4lNG3FMY1bMzEZp3KwDAaQM+diV0g7L6zT5cIYT
 jTT9Bsr1e1+Rmzj1RX3hr2ioTdm6sY6p04UOwRtadoycxeiTJAZu/shSP/pDwLosFMQDLldMgHT
 CdYidmkEGKkhRUw==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: airlied@redhat.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

This is just a cleanup for using these later.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/core/mctp.h | 60 ++++++++++++++++++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c  | 55 +---------------------
 2 files changed, 61 insertions(+), 54 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/core/mctp.h b/drivers/gpu/drm/nouveau/include/nvkm/core/mctp.h
new file mode 100644
index 000000000000..90c3262d516a
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/include/nvkm/core/mctp.h
@@ -0,0 +1,60 @@
+/* SPDX-License-Identifier: MIT */
+#ifndef NVKM_MCTP_H
+#define NVKM_MCTP_H
+
+#define MCTP_HEADER_VERSION          3:0
+#define MCTP_HEADER_RSVD             7:4
+
+#define MCTP_HEADER_DEID            15:8
+#define MCTP_HEADER_SEID            23:16
+
+#define MCTP_HEADER_TAG             26:24
+#define MCTP_HEADER_TO              27:27
+#define MCTP_HEADER_SEQ             29:28
+#define MCTP_HEADER_EOM             30:30
+#define MCTP_HEADER_SOM             31:31
+
+#define MCTP_MSG_HEADER_TYPE         6:0
+#define MCTP_MSG_HEADER_IC           7:7
+
+#define MCTP_MSG_HEADER_VENDOR_ID   23:8
+#define MCTP_MSG_HEADER_NVDM_TYPE   31:24
+
+#define MCTP_MSG_HEADER_TYPE_VENDOR_PCI 0x7e
+#define MCTP_MSG_HEADER_VENDOR_ID_NV    0x10de
+
+#define NVDM_TYPE_COT                   0x14
+#define NVDM_TYPE_FSP_RESPONSE          0x15
+
+#pragma pack(1)
+typedef struct nvdm_payload_cot
+{
+    NvU16 version;
+    NvU16 size;
+    NvU64 gspFmcSysmemOffset;
+    NvU64 frtsSysmemOffset;
+    NvU32 frtsSysmemSize;
+
+    // Note this is an offset from the end of FB
+    NvU64 frtsVidmemOffset;
+    NvU32 frtsVidmemSize;
+
+    // Authentication related fields
+    NvU32 hash384[12];
+    NvU32 publicKey[96];
+    NvU32 signature[96];
+
+    NvU64 gspBootArgsSysmemOffset;
+} NVDM_PAYLOAD_COT;
+#pragma pack()
+
+#pragma pack(1)
+typedef struct
+{
+    NvU32 taskId;
+    NvU32 commandNvdmType;
+    NvU32 errorCode;
+} NVDM_PAYLOAD_COMMAND_RESPONSE;
+#pragma pack()
+
+#endif
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c
index 2815be4bf5de..11c50f31375f 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c
@@ -10,60 +10,7 @@
 
 #include <nvrm/nvtypes.h>
 
-#define MCTP_HEADER_VERSION          3:0
-#define MCTP_HEADER_RSVD             7:4
-
-#define MCTP_HEADER_DEID            15:8
-#define MCTP_HEADER_SEID            23:16
-
-#define MCTP_HEADER_TAG             26:24
-#define MCTP_HEADER_TO              27:27
-#define MCTP_HEADER_SEQ             29:28
-#define MCTP_HEADER_EOM             30:30
-#define MCTP_HEADER_SOM             31:31
-
-#define MCTP_MSG_HEADER_TYPE         6:0
-#define MCTP_MSG_HEADER_IC           7:7
-
-#define MCTP_MSG_HEADER_VENDOR_ID   23:8
-#define MCTP_MSG_HEADER_NVDM_TYPE   31:24
-
-#define MCTP_MSG_HEADER_TYPE_VENDOR_PCI 0x7e
-#define MCTP_MSG_HEADER_VENDOR_ID_NV    0x10de
-
-#define NVDM_TYPE_COT                   0x14
-#define NVDM_TYPE_FSP_RESPONSE          0x15
-
-#pragma pack(1)
-typedef struct nvdm_payload_cot
-{
-    NvU16 version;
-    NvU16 size;
-    NvU64 gspFmcSysmemOffset;
-    NvU64 frtsSysmemOffset;
-    NvU32 frtsSysmemSize;
-
-    // Note this is an offset from the end of FB
-    NvU64 frtsVidmemOffset;
-    NvU32 frtsVidmemSize;
-
-    // Authentication related fields
-    NvU32 hash384[12];
-    NvU32 publicKey[96];
-    NvU32 signature[96];
-
-    NvU64 gspBootArgsSysmemOffset;
-} NVDM_PAYLOAD_COT;
-#pragma pack()
-
-#pragma pack(1)
-typedef struct
-{
-    NvU32 taskId;
-    NvU32 commandNvdmType;
-    NvU32 errorCode;
-} NVDM_PAYLOAD_COMMAND_RESPONSE;
-#pragma pack()
+#include <nvkm/core/mctp.h>
 
 static u32
 gh100_fsp_poll(struct nvkm_fsp *fsp)

-- 
2.56.1


