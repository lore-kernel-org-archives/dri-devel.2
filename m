Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1C1606A322
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Q1Gb5Ovx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D44610E251;
	Thu, 17 Dec 2026 05:29:07 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B421C10E257;
 Thu, 17 Dec 2026 05:29:01 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BH5ECdP962246; Thu, 17 Dec 2026 05:28:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=Af9dd6p8BZSwX4j8BosIJrp
 0OxDgzLZ/Dq+sDixq/jU=; b=Q1Gb5OvxkrVKYm0ileFyIg9sbyluoXSCBHP/bP0
 4eGMs1xEP/PJc/OKsGcS1iHMg7a/YHXwbrlIwufS7opzx1aSG40hmGUXGD6/dpNS
 ZqGBPVwUIEa3UOC63D7cyD6unuh3lNoC3QpN+DbbUvZSBU4jCEXQy//gnMnfc55u
 8zWwGZyQ6xpCE8DAv+KRpWOmjoCspZ5Zm84cFjeb6yYmIfoWuiHWxnZYLzWhiMqA
 sCtFITJ5c6HfB4pU5dpjD+QiDyUPKQ7VpxbCJymMhIaf4n1ZZ2AS6D0QnvspmOb1
 Qifu3ZWxp3McSNne2cBdw/EyEQIovpk9UJ6GCL7hqI0w98w==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwkx48-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Thu, 17 Dec 2026 05:28:50 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 05:28:48 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v7 0/6] drm/imagination: Commonize firmware segment loading
Date: Thu, 17 Dec 2026 07:28:31 +0200
Message-ID: <20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAP9yI2sC/43Pz26EIBAG8FfZcC4N4AzqnvoeTQ+Ag0tTtRFr/
 2x8947bQ2082AvkS4bfx1xFpjFRFufTVYw0p5yGnkN5dxLh4vqWZGo4C6OM1dqg9CDD0HVDn75
 IxneZqe2on+TL4JrUt1JXVVOVMSKFUrDyOlJMH7eGx6efnN/8M4VpZdeJS8rTMH7evjDrde7/b
 bOWStraYhkdGheKh9S1E4V7fiXWutn8gnwcg4ZBwNigxiIoUDuw2IJwDBYMVuABCozeFrADYQu
 WxyAwiBCNB9Ka7x2IW7A+BpFB75w2XgE1Zr+y3YBaHYOWQRWdqZH39TH8AZdl+QaSvAw/dgIAA
 A==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797485328; l=3165;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=hl/6ZDC20fFvUw2TybdjR5kXRAaKsRnqpsg8D8Oo3ME=;
 b=iB8jYL/xn3rYOSu9kowZ9Dk+SycTP+Rye+sfEo7mGULhmSgK1lbY2GbtE+M9PWePOmrTPq6Me
 DTSn7tu1KrCBpaoQvWIdcADPkMLFym3ctiychpdemUFjv6nubqScT5J
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b237312 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=dbpyXHk-C4kwGCoxY4oA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: fJ8jcf7JSgaSgCaoZsI-vsT9TQhTu_pu
X-Proofpoint-GUID: fJ8jcf7JSgaSgCaoZsI-vsT9TQhTu_pu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfX+/38RyoYVqDv
 xxkTYS7ANiCSI6JGWqD7wM3aWZqILx7Y6QTdlc5hqlb18YWGdUjz6WlYyG0yo/HD7cUqJoGfLi/
 7eko9Aa5SxT9g+hniIcjewuv8Ks50NXlAlBwg2WphlIlTagXLKtoVMSii96W7DuLdpyIgEtNj59
 ZTMVh8e7RkmrQN9f2iV26njbxdKXLw5CcLFDSq6YwxM2uD7yVeLhhgnHG5U+saGbNsEdHlIqbRZ
 ENjwVq42b3RI8cQ451Ngk8vdfK6IzESNLSPtVEHNUgDGfWFbGPYyegeQp6eSl6nU43/PvbAH34K
 BzRth9K3fTSCfFATpzz+Guv6hjBri42iauH/VBDHqL8UCFKmvlAJNGCOIH7MDdI+PNbvw5JD0rh
 IVPJ9/uf6FkizmHro87uPeLMXJdMUR19XUWMxNyzCpdQ//6utMkYrmzczXtqZUihMqyKTohUSDP
 xTgKNWB2Vs/BWfAu5Rg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfX/T0dcFcswaFO
 KH5NBePJRNVF/qTp4JN0gwGWUQtABYW8LYaHzPn3cDZA3vsYLKPPOW8ObzfjpyesNeaFZa0xgT+
 oulZ/DG+rAD/g7HvFla0Bjyttl0tRlE=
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
Changes in v7:
- Remove the partial implementation around pvr_exp_fw_support.
- Link to v6: https://patch.msgid.link/20261210-b4-commonize-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com

Changes in v6:
- Rebase on a more recent drm-misc-next.
- Link to v5: https://patch.msgid.link/20261209-b4-commonize-fw-segment-loading-v5-0-baa12b04ed20@imgtec.com

Changes in v5:
- Use an already existing function to decode firmware bvnc instead of PVR_GPU_ID_ macros.
- Fix stray closing parenthesis in some pvr_fw_info.c drm_err() messages.
- Make pvr_fw_segment_descs static and move the struct pvr_fw_segment_desc definition in the .c file.

- Link to v4: https://patch.msgid.link/20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com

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
 drivers/gpu/drm/imagination/pvr_fw.c       | 542 +++++++++--------------------
 drivers/gpu/drm/imagination/pvr_fw.h       | 182 ++++++----
 drivers/gpu/drm/imagination/pvr_fw_info.c  | 347 ++++++++++++++++++
 drivers/gpu/drm/imagination/pvr_fw_info.h  |  16 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.c  | 117 +++----
 drivers/gpu/drm/imagination/pvr_fw_mips.c  |  50 +--
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |  44 ++-
 drivers/gpu/drm/imagination/pvr_fw_util.c  |  17 +-
 11 files changed, 763 insertions(+), 632 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20261125-b4-commonize-fw-segment-loading-188d87ff5ec7

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

