Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504AE606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=kWEIPEW7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7827B112CE3;
	Fri,  4 Dec 2026 07:42:27 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C545B10E11B;
 Fri,  4 Dec 2026 07:42:01 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B47WCNr426183; Fri, 4 Dec 2026 07:41:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=c
 e5JvCWjxkbLgLwIua+N1v3pyOdandUPeaQMGVLon3o=; b=kWEIPEW75xrE0bPvg
 39bjWiToGMSfY5iStylKlxR33il51MT6ZBP8SblfmSlmmLs5or+5CbpdMtvnhIO1
 00XExGiOnKkDN/ktnfzxD5nucY+JDxp6S+RpMY3nHz7EgUFzqUhyEW11US3r8+Y1
 y2Qo7DT/H0+OMwGOWGV8WM+6Q9zOaRkJJJx3BDuz9YzXLAU6IJAx+jRgS/kSxSPG
 q7hGGzPSoVgi6EHn7Z5+5FT7o8xjJkq/Xl5spWfPOu+n3mMXiP3bEqyXRhLJcBO0
 11XpV55tSpFdbRqaUvMTVUTO7j3vKQG6r4iOPKDbrgHwsy3zLit6QJ3sAeKGLaGg
 xhXwQ==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jaud71195-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Fri, 04 Dec 2026 07:41:51 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 07:41:49 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Fri, 4 Dec 2026 09:41:27 +0200
Subject: [PATCH v3 1/6] drm/imagination: Remove get_fw_obj_gpu_addr()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-b4-commonize-fw-segment-loading-v3-1-84b4435fb634@imgtec.com>
References: <20261204-b4-commonize-fw-segment-loading-v3-0-84b4435fb634@imgtec.com>
In-Reply-To: <20261204-b4-commonize-fw-segment-loading-v3-0-84b4435fb634@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Paul Walmsley <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <linux-hardening@vger.kernel.org>, Alexandru Dadu
 <alexandru.dadu@imgtec.com>, Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796370107; l=1492;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=8iH000nnA3gLzcQQjDaJ6UCxN6ehPOwjRAQyE4EjKEM=;
 b=YftpVptLRCe1L5x5vJJNR/4aRHHRlPiLg4jWGkDtut02oKFxJeRcu3YuZrM1mVxsGNI834BTc
 a1LcfyH7MSCDx3iHXt1jrZfpQ5TMYhC62X79JO2B9UXAmwU/8RJUtB8
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX69h3PHk3ts+J
 a/qZ+qPFhrvBM95AVOTVsRwvQGUaMJeXLFKT5sKmTN3dk7UP8Nxr5lQ9YcBqvcWWhfegA0ZBqhS
 VvvGeJP1u/gNFYASGQxi6YHIFlNb0PI=
X-Proofpoint-GUID: KuD0h364mvrimXD01QpvFMK1ZARHv-Pz
X-Proofpoint-ORIG-GUID: KuD0h364mvrimXD01QpvFMK1ZARHv-Pz
X-Authority-Analysis: v=2.4 cv=f8fdl+yM c=1 sm=1 tr=0 ts=6b126ebf cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=IP9JAmHCEJnWvg-4tKgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfXyw/tT/dW8Fby
 4y8HsCObZPY/q7eSlPhNpSqAB7DpCpPwcOyRtAl1kuKfVo5kaX45NYrGgizKLxI2NJN42PZYAWn
 bLOn5tkhtPf52Dg9kTnl9Uj57yH9wQNonxD0TbcUj7Eb0BeGlN/kb5YUmv2PhjxTNdzMoiITkgX
 MLxRcoFwVIinH2RVKUQSZfASnpo07DeazS+96EdbhdbESY7NXBOD8fOK4Lg2wmfmIZyNk5JwfIP
 QzXRa+iE/kP9Pzabjr9NBjdiiWetZfG2fWA7yI4V7sgY/cwhgTs+G8rXjZvYmskUaFoQKANTRtC
 WurwBIKE6r9SnxPwqRSfez2HIBvfu1EIXP4sOYwBDoQ51XLOIuBsbtSglJiavmYxbdLm6JkOA6p
 flGSzPclBRhjY9+9936SDBd9ZZlBm8IRfKE9MkM2lP/52DEtgbbhMZWH4eoq+gke8Y6Mf4DD+Ex
 ccOQT23guOaz/i/4dVg==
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Coster <matt.coster@imgtec.com>

This is just a duplicate of pvr_fw_obj_get_gpu_addr(); use that instead.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 38a91dcb66cb..74a0e4d255c3 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -357,14 +357,6 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u32 seg_limit, u32 seg_id,
 	*boot_conf_ptr = boot_conf;
 }
 
-static u64 get_fw_obj_gpu_addr(struct pvr_fw_object *fw_obj)
-{
-	struct pvr_device *pvr_dev = to_pvr_device(gem_from_pvr_gem(fw_obj->gem)->dev);
-	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
-
-	return fw_obj->fw_addr_offset + fw_dev->fw_heap_info.gpu_addr;
-}
-
 static void
 configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 {
@@ -384,7 +376,7 @@ configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 		 */
 		if (layout_entries[i].type == FW_DATA) {
 			u32 seg_id = ROGUE_FW_SEGMMU_DATA_ID;
-			u64 seg_out_addr = get_fw_obj_gpu_addr(pvr_dev->fw_dev.mem.data_obj);
+			u64 seg_out_addr = pvr_fw_obj_get_gpu_addr(pvr_dev->fw_dev.mem.data_obj);
 
 			seg_out_addr += layout_entries[i].alloc_offset;
 			seg_out_addr |= seg_out_addr_top;

-- 
2.43.0

