Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDAF0606A327
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=rQjse/zX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41F4310EA69;
	Wed,  2 Dec 2026 06:35:37 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63DDC10E9D1;
 Wed,  2 Dec 2026 06:35:31 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B24veu13237300; Wed, 2 Dec 2026 06:35:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=S++JRiplERgBPJVoxscsGV6
 FyvpGbASXyPilWqBgR9w=; b=rQjse/zX2nlgsf36t1sXETzsut6Ha9F81XU1djP
 ssGJznLxpkX/GzeWZFTiANP1x7hczq1PExG7fOyW66JK9weij4tWa5t1V7NL9uWD
 e/1BfxCY409RqpQNU6mJ3lb8yMfVA51+Xj3BpYRpq+JAV7bKkrZv9XuKor+1uOlx
 3XR2kKpvCRfUpZXQkUhWnGqzIG07GikGD0a2yZLi41srPoBWDiTqYx+NTkt/Ko4A
 zVEy4kYXUufhGEvwI02cWqKP6Ge6feoL5e1ehFfsXXzQh1WjUFAiCpur6FsRbORn
 kuHI3ABHtrntJSveW21YJqF9Np1vUGjOq6KjOB7qyf/Iong==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4j7p3utp7n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Wed, 02 Dec 2026 06:35:11 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:35:08 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v2 0/6] drm/imagination: Commonize firmware segment loading
Date: Wed, 2 Dec 2026 08:34:41 +0200
Message-ID: <20261202-b4-commonize-fw-segment-loading-v2-0-45fd5153c040@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAK8D2sC/42OTQ7CIBSEr2JY+0xBaasr72G6oPRBn7FgAOtP0
 7tL6wVcfsnMNzOxiIEwstNmYgFHiuRdBrHdMN0rZxGoy8xEIUrOhYT2ANoPg3f0QTBPiGgHdAl
 uXnXkLPC67urKGIm6YtlyD2jotS5cmh/HR3tFnRbtkugpJh/e64WRL7n/10YOBZTHUlZGSaH0/
 kyDTah3ucWaeZ6/RmZNh+EAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796193308; l=1904;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=0RyZIEUSS3dZHDUg26u7xLGAuTFrg79WpkOPsFxecSU=;
 b=PHM7CB/Tomb5WQGixK9gYN7DSnPaRlpYX7x7xYoHXUw7iANDq5+teiEUX3dSUflqud/0Vyy18
 gpKsymCOKITCa15oJO6y8k2SXowQfT33n9gxhGW2a+aWDa7LlDI1ej6
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: TE4uSZKXK2BZpjMxvKZMZux5uZujywgl
X-Authority-Analysis: v=2.4 cv=HItWhYtv c=1 sm=1 tr=0 ts=6b0fbc1f cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=zY_IWKfkgnbRkjL7nlAA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: TE4uSZKXK2BZpjMxvKZMZux5uZujywgl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX0XwzSEBrlgYF
 jEFTAx3YssJljY+sBg+IZWe7jYBoscNKJ6kugJ3DyxcIe800Y8rNUC+6CIXNMH8l3CwS3kCYcDl
 py6L0h0qD5FSVWS6cGN3g7OuS0+g8AecjZ1ZxU3EN2wXPZKq9R7qb8wTkTxZxnKaZL0//Q3IaOJ
 aB1empxdn4tdXQBtDWV1SThWwKtwTgmvp4gYNoP47PrhqpzUzRBkb8y/fe8lPb2Z70h6LaW1KvU
 0p6WuhdOZey3I4TLO8o2RN0aIWM05sXDb9T1mtEDvqwHi8xZWlKk5Sa9qkCsENR/+VgsjMkWaUu
 xAA18MQ1s4jA4n2uzDRpIqXXdFRJfBcgwCE/Je4fwLBhllZE3e/PkmaUUCn2nE2qui/0pFR23yn
 a6KRM1iWYRw80ekkXfFhbcUSLWdg2nb4Gw97aMdmvPQtvxuw7Wb1n9Q8l2BoziTZFZg28rpM6a+
 YoyLxZeI9uPlMYkoE0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNSBTYWx0ZWRfX1umQfO0sAAma
 9ljX3wxwHLryYOrJ9CAD82EhWrEMtlwB5ME7mLeEOA3zD/Cpr39Udo3cDPkgSm4xr9FG95Pfmyl
 eAIxDi8KWytsYimQWmDMHUUHLwmB1+Y=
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

- Clean up and refactor the PowerVR firmware-loading path.
- Remove duplications in segment-loading logic and removes the firmware 
  blob after processing.
- Save firmware metadata at runtime in a kernel-internal format.
- Fix the sizes of firmware header fields.
- Remove duplicate GPU-address helper function.
- Implement a direct lookup when configureing the segment MMU.

Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
Changes in v2:
- Added small updates to target some Sashiko remarks.
- Link to v1: https://patch.msgid.link/20261125-b4-commonize-fw-segment-loading-v1-0-69657fa52ac3@imgtec.com

---
Alessio Belle (1):
      drm/imagination: Avoid loop in configure_seg_mmu()

Matt Coster (5):
      drm/imagination: Remove get_fw_obj_gpu_addr()
      drm/imagination: Fix size of FW header members
      drm/imagination: Save metadata from firmware
      drm/imagination: Release firmware after init
      drm/imagination: Generalize FW segment loading

 drivers/gpu/drm/imagination/Makefile       |   1 +
 drivers/gpu/drm/imagination/pvr_device.c   |  64 ++--
 drivers/gpu/drm/imagination/pvr_device.h   |  15 -
 drivers/gpu/drm/imagination/pvr_fw.c       | 539 +++++++++--------------------
 drivers/gpu/drm/imagination/pvr_fw.h       | 196 +++++++----
 drivers/gpu/drm/imagination/pvr_fw_info.c  | 346 ++++++++++++++++++
 drivers/gpu/drm/imagination/pvr_fw_info.h  |  22 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.c  | 124 +++----
 drivers/gpu/drm/imagination/pvr_fw_mips.c  |  50 +--
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |  44 ++-
 drivers/gpu/drm/imagination/pvr_fw_util.c  |  17 +-
 11 files changed, 781 insertions(+), 637 deletions(-)
---
base-commit: c88084027d0e922dd925b96e5a0d184ba04a8f43
change-id: 20261125-b4-commonize-fw-segment-loading-188d87ff5ec7

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

