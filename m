Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5296606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=R+Ssbifb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0224510F0BA;
	Mon,  7 Dec 2026 09:09:46 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B5EE10F0D6;
 Mon,  7 Dec 2026 09:09:39 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B78T85A098527; Mon, 7 Dec 2026 09:09:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=uRh+I900zWPKTmaB7ZvcZaj
 aDndO3fLi6KLBtc9v3AI=; b=R+Ssbifb/A8eWuiJhr7ZvkJHqzm1sJDiPOgurZr
 LISJXf30nDSYJPlsI8vLPaMUxeEeruEj1Zv80jzkMxQdM6hOkGauC6ZqfJiG6+zM
 //03H6HizaTin0BRqrG3DyFH/Kw1Aopwp99TTfozqPzHK7GQmVBobXJ7BrULSVON
 5QcvIsppDcft1wDpX9jTit4/LRa+43AxRL1GkdBrVG1Oo9JA8P6QK4WX6ZJD5NzD
 Rn1wsZlrWgdoAfpB3sWcOGqzDg5RWolb50cj4s2U8HQVaSq2nOxnyoG+svJwog29
 eoiY8ayeC27c9lK0H571rzSwGifaaSh9XlvnlcppocL2xOg==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jcbjy1c1s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Mon, 07 Dec 2026 09:09:20 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 09:09:17 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v4 0/6] drm/imagination: Commonize firmware segment loading
Date: Mon, 7 Dec 2026 11:09:00 +0200
Message-ID: <20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKx3FmsC/43OwW7CMAwG4FdBOWPUJE5bduI90A5t6hQjmkxN1
 w2qvjspHNjEAS6Wfsn+fk8iUs8UxcdqEj2NHDn4FHC9EvZQ+ZaAm5SFylQupTJQI9jQdcHzhcD
 9QKS2Iz/AKVQN+xZkWTZl4ZwhW4ikfPXk+PfWsP+85/hdH8kOC7tsHDgOoT/fXhjlsvd+2yghg
 3ybm8JVRlVW77hrB7KbdCWWulE9wDRegyqBaFxjpNE2w+wJ1H9BfA3qBJZYI2rj6lzjP3Ce5yt
 XpzsLgwEAAA==
X-Change-ID: 20261125-b4-commonize-fw-segment-loading-188d87ff5ec7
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796634557; l=2406;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=I2abFcg3ubuzspdS/KbCEtZzSbyK8fkPTzn02oO+ikI=;
 b=HHluKf+4W8qf/2aiNqCyKT9uualiMew0616nEt81XvZoAuMC0+rb8ykXYwC2o+L+0YJp3LVVZ
 arTYZWjnOgdCmnyRXGonIwn5Z1GAOBDaZK/+bSue3uwUH+OTN67WWd0
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: WucgmwhDUlZbe20DK8_NVVC4DsK-Hi8Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXzibcIEO+jedb
 roa6p9I3fvkc04UCCynJIrTOJmHRphY4oswL9puAc6VFpsQA3mxp7KcRIN5695T5onj0/luIdfW
 67+NP3VZ0L/9OQ0OYwNZSEp0+rAmT6RJGhQS/u5W2HeuVUVMiCyiJK9oXK5eg7peRQtq6JVj4mm
 802owwOKUWKCb5IdPohzYcbVXPPXxiZDjE0Gdm+s/UnZOpv70HU0UJrFuhnW+ALHm0CmQYYxqc+
 zI76Mxy1gdXewyGwrZNN4UuItWL0yH6dgkT/8+Rlk5I7AAxTzEYksMXzKwR4asHW10R0EfbBPEz
 1zQZ53RSNUEEAPZUnIIutwwZ5BKDSVXUu5HL1N69g599ugfEY7mZDc4nKwdR7fCu8XoFrLZnKWf
 XsPRLHjLUE03BLpsvJtwIXBhbhDlJxva1QyGvjicS9gHYkAOgGXGsaKjnEwLFl5vqPxdPtDvjiO
 KeLcfZLxOTHdFQ+e6OA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXzQFSUsresyL/
 F+0iFHB+5JpVtwvnA5j4gA4aG2h8w2uvFHSQZ8XojJ1jOgIgCpfVHpJWiswtxFbwR7IL60k5o54
 nrUUmHssgK1IuDOY1QM0KlXvhryxi4w=
X-Proofpoint-ORIG-GUID: WucgmwhDUlZbe20DK8_NVVC4DsK-Hi8Y
X-Authority-Analysis: v=2.4 cv=GpfXaU1C c=1 sm=1 tr=0 ts=6b1677c0 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=pxD__CqNsPjxtsVnlPsA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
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

- Clean up and refactor the PowerVR firmware-loading path.
- Remove duplications in segment-loading logic and removes the firmware 
  blob after processing.
- Save firmware metadata at runtime in a kernel-internal format.
- Fix the sizes of firmware header fields.
- Remove duplicate GPU-address helper function.
- Implement a direct lookup when configureing the segment MMU.

Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
Changes in v4:
- Remove ID field from pvr_fw_segment until it's actually needed.
- Restore the original order of the function calls in pvr_remove().
- Link to v3: https://patch.msgid.link/20261204-b4-commonize-fw-segment-loading-v3-0-84b4435fb634@imgtec.com

Changes in v3:
- Unplug the DRM device before freeing firmware metadata (issue pointed by Sashiko).
- Link to v2: https://patch.msgid.link/20261202-b4-commonize-fw-segment-loading-v2-0-45fd5153c040@imgtec.com

Changes in v2:
- Added small updates to target some Sashiko remarks.
- Link to v1: https://patch.msgid.link/20261125-b4-commonize-fw-segment-loading-v1-0-69657fa52ac3@imgtec.com

---
Alessio Belle (1):
      drm/imagination: Avoid loop in configure_seg_mmu()

Alexandru Dadu (2):
      drm/imagination: Fix size of FW header members
      drm/imagination: Save metadata from firmware

Matt Coster (3):
      drm/imagination: Remove get_fw_obj_gpu_addr()
      drm/imagination: Release firmware after init
      drm/imagination: Generalize FW segment loading

 drivers/gpu/drm/imagination/Makefile       |   1 +
 drivers/gpu/drm/imagination/pvr_device.c   |  64 ++--
 drivers/gpu/drm/imagination/pvr_device.h   |  15 -
 drivers/gpu/drm/imagination/pvr_fw.c       | 536 ++++++++---------------------
 drivers/gpu/drm/imagination/pvr_fw.h       | 195 +++++++----
 drivers/gpu/drm/imagination/pvr_fw_info.c  | 346 +++++++++++++++++++
 drivers/gpu/drm/imagination/pvr_fw_info.h  |  22 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.c  | 124 +++----
 drivers/gpu/drm/imagination/pvr_fw_mips.c  |  50 +--
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |  44 ++-
 drivers/gpu/drm/imagination/pvr_fw_util.c  |  17 +-
 11 files changed, 777 insertions(+), 637 deletions(-)
---
base-commit: c88084027d0e922dd925b96e5a0d184ba04a8f43
change-id: 20261125-b4-commonize-fw-segment-loading-188d87ff5ec7

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

