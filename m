Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E210606A333
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=OVgEkr2W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A040F10E2A5;
	Thu, 17 Dec 2026 05:29:07 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B41A110E251;
 Thu, 17 Dec 2026 05:29:01 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BH4Baq2848309; Thu, 17 Dec 2026 05:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=D
 9V7LjALRjAxJQV0DeXuoB73MfHkFRybuuSCkbqq6WU=; b=OVgEkr2W+yhkAFMWJ
 3GOanQvjn+0bTrH81PJlk9fbGEwa8P6m7GL2yKG0AUH6J07BMJiFrg7YXJ18vS+E
 6CPVT27RtY96zuQVRrfr3nUYm0KcHrli26O25K3k+UJ+u64JqveEQqU0Z+x8Zd8r
 SGpmnVRg7GIHEFkblHObJG7bLP54pI3+yCdXscJHtkRpznB8fBaM/SdIAu5ytgst
 NGe9GADjCrTgBmeEe6rsv8/tkar6SHZdX+lX9FBeRE84tUdmrjz1wiD0yG0gbmn3
 T0eQq/L7wsYQvKEZEHJNuPx1Qn/cwtT52xIy7tbkQqC4xGjNcrDbFXGxTPmZaHb6
 SSpjg==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwkx4a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Thu, 17 Dec 2026 05:28:51 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 05:28:50 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Thu, 17 Dec 2026 07:28:32 +0200
Subject: [PATCH v7 1/6] drm/imagination: Remove get_fw_obj_gpu_addr()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-b4-commonize-fw-segment-loading-v7-1-c114f4b61724@imgtec.com>
References: <20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com>
In-Reply-To: <20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797485328; l=1490;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=2n6xXeVhU67GKwWE5tFTn5ym/HP5v72x0+V5POAUCQ0=;
 b=78x6nTsNM8+TNnUfJbbzhw4wJZF0Yu7526SgCGIxJNpub3JdOhgWKUuEYB64ZomRGws05vm7C
 UqIIPo2lmTCAhUX2eBTvGyjD2ppnTFWrITvSLWKkAK4dFosGPk774LD
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b237313 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=IP9JAmHCEJnWvg-4tKgA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: 0IyCklDwkacsADa_7IhffSAPZp5d0qdw
X-Proofpoint-GUID: 0IyCklDwkacsADa_7IhffSAPZp5d0qdw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfX0XcyAFGY6NzC
 DfLiAd6V7I1fb/FG3q0pBl2/54Xm/6uPVDcxXZUz4Ow1ddGqamKbnDUZSMVGQyxHT5a6sm6Mwwg
 KnOoimKbmvH51mkXte6/c5u9Lo5SKa+CMCJNKbsJd+bswzdyAx8dYhcaFcN/e+/h3MZ6CsjfpSk
 pQjcF77YtF42vcln3jZEF8L7xS3tNoXUGsPNbOpf4qpfu1aa8SDwFoMHCzFdlNB5xJr+kTMGrQq
 nHNc6CbOkB22H0Eu8HCzkiPM4g5QmDIE72+/apFpBnM7BjzjVVDDelueEi0D1nc0K6fG78/z8lS
 BwNZgC0/SyZEeLEsNzkux/EIb153um2CmWg3B44v3VkAiRz5qCYk4p3gPocWzkSUHy1olApASAU
 wmlq+4pkBhELc8UBMFEkw5i80oJpiHvdPDkDiwpOSpXsejfPbWXHkz3spE1sfZnCnNsEyPI7mJO
 GtfhO+K0hmGvIolA8fw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfX9ZfoUih9/af/
 K65vQDyj4HkrC4GPbFdeaOfwM6Y9t3QaIN3UXN1og4Oj4IK0W4Ywu3DeczYMqISvXSjCJhM01WR
 7l+joAz8FmVojwAHf6V7aJ1R/TP/LdQ=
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
index 41f5e9ddc7f0..7b29c2f4257e 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -356,14 +356,6 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u32 seg_limit, u32 seg_id,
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
@@ -383,7 +375,7 @@ configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
 		 */
 		if (layout_entries[i].type == FW_DATA) {
 			u32 seg_id = PVR_FW_SEGMMU_DATA_ID;
-			u64 seg_out_addr = get_fw_obj_gpu_addr(pvr_dev->fw_dev.mem.data_obj);
+			u64 seg_out_addr = pvr_fw_obj_get_gpu_addr(pvr_dev->fw_dev.mem.data_obj);
 
 			seg_out_addr += layout_entries[i].alloc_offset;
 			seg_out_addr |= seg_out_addr_top;

-- 
2.43.0

