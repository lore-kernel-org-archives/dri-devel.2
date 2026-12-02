Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98ACF606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=cwabSXqC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1404E10E35F;
	Wed,  2 Dec 2026 06:35:31 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C90F310E35F;
 Wed,  2 Dec 2026 06:35:24 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B25fvCh3318226; Wed, 2 Dec 2026 06:35:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=c
 e5JvCWjxkbLgLwIua+N1v3pyOdandUPeaQMGVLon3o=; b=cwabSXqC5kiV4X0Fd
 /dGhGNw1O15Gv9jRyYv5+bxuxczxjtHdyovA1//zBHTTF0TWHj1e4lEjvOp2eJW7
 2MuRCQraLpMA9N+aerovW9uASFOSJkwChqRXOO0en6AxjbATczON6fzF73ZH+oFf
 UUSXzMEaqqx7ApsWUDRyiWnYUznbALOcSlFlT8vS7km4Wb+Mgwej20YVWSUILWPy
 wmWBBVJXDxkkZUOiljZshSGZl+k4XFhYRDjyqV8Hf8cPVjLTWOjrqAZRBN95TwIo
 F4EqtQ1JD4dqTAvxJWiJlRdcRU4OvRiyJrxBd+XAGXk/FQ2hu55Ix/PDlFp02A92
 Gbt+w==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4j7p3utp7p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Wed, 02 Dec 2026 06:35:13 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:35:11 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Wed, 2 Dec 2026 08:34:42 +0200
Subject: [PATCH v2 1/6] drm/imagination: Remove get_fw_obj_gpu_addr()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-b4-commonize-fw-segment-loading-v2-1-45fd5153c040@imgtec.com>
References: <20261202-b4-commonize-fw-segment-loading-v2-0-45fd5153c040@imgtec.com>
In-Reply-To: <20261202-b4-commonize-fw-segment-loading-v2-0-45fd5153c040@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796193308; l=1492;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=8iH000nnA3gLzcQQjDaJ6UCxN6ehPOwjRAQyE4EjKEM=;
 b=dRnrI+looCWDOeHL60xu+LT12a5pPMKpGaRZSewehyXZrwiKSE3Z64BPl7UsHhgpD5RAXC72P
 YD3K3Wq3GitDNfBHHKAHQdN20W7gFgdywrq33cewm4m2Xy52MvbB/1k
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: AGGPO3bkPec0rUg4EvAH84i38A0_YCsr
X-Authority-Analysis: v=2.4 cv=HItWhYtv c=1 sm=1 tr=0 ts=6b0fbc21 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=IP9JAmHCEJnWvg-4tKgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: AGGPO3bkPec0rUg4EvAH84i38A0_YCsr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfXw/Ijw5O7h9dA
 D7X2Cxzr6vfJKgdywrUjxLriWTkuzrPXrKHY6Ew9C0PQlkJqOUDAxUZ6VjoNpxlcQtekLKFEtMV
 kz9g0Oz8TFxUzjbmihTcUxJ9y9RZhp3BKmatDbD1FhzB4vbTo8CvgUrwNUzM/OlWml3LI3dE/Hn
 DOxJLHPQw7kvUPOT6wtEbLtb5uALR0ow5CKz9D7Ou2+F5sbKndEioyP6vV1Q8CyuRtpaj8ZYhWn
 3pwbcbO+Orq+9lvEoW9iyfKWHCfrlhv1JvyMBeLR6GyrpgUpZceOPWdanqa0qaj+zzRo6CBPRn4
 W8BKb7ecIO/A022YGdOqi4IjAaxSqSH10EQm4vybNpS+D41LdM0gtOOTw+5rfQ+Qc7YL4BpmYhU
 28hiDPMGFAOJyuhDNQ0CNl/RO2HQOrSeREXrvSwdhvjC7umYyJGoigsEFFcJ6H41pQavOnvn5HH
 0K668f3lIomBPR24Q2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX5wGhe7Zgspr4
 JamCPme1zMpmnPjlyGmzCkjc9zbtScgKyNioDcVadtRvz56vT+6F/SXFLaWJT7c853WslfHq5Gk
 thLj7yUva0rpS48YbLAfrGmeMIwNPJY=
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

