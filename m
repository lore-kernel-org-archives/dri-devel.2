Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D31606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=FjQYDpTD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5229A112B4C;
	Thu, 10 Dec 2026 14:26:07 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04623112B4C;
 Thu, 10 Dec 2026 14:26:00 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BA5Ogeq3555233; Thu, 10 Dec 2026 14:25:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=bwCJBIZrR056KMgq2+fKj4P
 10Rt+7X0fbNoseu40y5o=; b=FjQYDpTDJHEbSxT1TmSKfb71JIPjZoZH/+5k6vF
 J4G4RL1oYfFsrg2Jzd12yBvIlHK92gCBqoQdrQ4fLjytp0r4Xf+E94R82LIIwZEs
 0MLzlzeONDpqMnXSoMxvL5jfiTXrlBu+4n80yvrp3y4Ta//hOQDrIzAxAdUWNTrN
 rsCO50zpipKaWLBnunJhEI+9D1bu3knhAgdeYAToQfEfUQCyYnnvtZdV9xFqVt1c
 4JOmcKZ0QCoHngQF3uIE2lZNIEum4i928MP4omIUpUfWNHhEOaRTHBJTOUzEZOWf
 1s41Z13/GwVVD4fGyB3onCp/PTv0HJN6NIvIgRtpQQHu9HQ==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffjjwu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Thu, 10 Dec 2026 14:25:41 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 14:25:39 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v6 0/6] drm/imagination: Commonize firmware segment loading
Date: Thu, 10 Dec 2026 16:25:18 +0200
Message-ID: <20261210-b4-commonize-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAE+2GmsC/43Pz07EIBAG8FfZcBbDnxna3ZPvYfYAdOhiLDWld
 tVN3126HqzpoV4gXzL8vuHGMg2RMjsdbmygKebYpxLMw4H5i00t8diUzJRQRkqF3AH3fdf1KX4
 RD1eeqe0ojfy1t01MLZd13dRVCEi+YkV5GyjEj3vD8/kn53f3Qn5c2GXiEvPYD5/3FSa5zP2/b
 ZJccHM0WAWLynr9FLt2JP9YXrGlblK/YDn2QVVAwNCgRO0FiA2o1yDsg7qANTgAjcEZDRsQ1mC
 1D0IBEYJyQFKWewPiGjzug1hAZ61UTgA16u+X53n+BgXOreMlAgAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912739; l=2974;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=bC3O5ZXlwN/Xl4o7PslmNYS7VYzNhiwFpVuSRi2DAqU=;
 b=r2DKVuz7ELsVyTfkj4U2cKW4bPaZ5SN8E1nzOhq83DX3dBuCW2for8iLSBycoElDpBtQxzM27
 wj7CqiiC1s5BMK2eU2olcmvwh+mtr+IV6RnTSOzErJQ3HgOQ+wVhd0k
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-GUID: UdqlZYPyvdDRi5HKR0_Z7_-VuG1pZn2O
X-Proofpoint-ORIG-GUID: UdqlZYPyvdDRi5HKR0_Z7_-VuG1pZn2O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX03gtsvP5rXcD
 CemAGRiGddqUcw7Tu2o2BYhNiSq0PrnR7K8Bm4vgha+FrnUbN6/9bZpM+fvnYIBB3GZPxtinvPJ
 mYU0UClE+FxKB5wt1LJXzMv+TB2JCQ4Y+aYloP5iycOnkJN33/eKYzfGA5tfjup+yqJ8VVkSpkw
 c4eyUvjlTZwO8/xhh+ZtFABp6ZFxveCsIXR+vepfZJSwayMX966u8KjLn8bJq9SJSx+Yfjachmb
 NeIy6e/xugl1dWTKaiLXqmrVk5pZipqtOLF8pAJBz9LPNFKRhIk2EECHXpbZbyZaiY7mKqdhwQy
 CSbO+hZb/zSTFIKTKNc9PJpPMYORqX/yFHWm9JR/fRB7K07Raqe0B0DCYRerACJ884onUWkpCPG
 VqFXz0VwupyiCYQ/MOX8zXM0LpDuMKwPk7kfQ0cX/zsU1kpUpOLa6aiIixIUzoB9KJXDG4NkzsX
 XvLQ880hE4ybsh6AmKA==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b1ab665 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=bY6A6RxI0ycB90LytJAA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX7XBu/r3IYoa5
 HxlnMwoD0g00plXHMv2raQyEg7ePnmbtsvfjvISfElf0nWKiIdVFHiiZAMUaL87oCRjiY8JP86o
 ucNCFD2lc+BziDsXI5tTjPstgVGfiQI=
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
 drivers/gpu/drm/imagination/pvr_fw.h       | 184 ++++++----
 drivers/gpu/drm/imagination/pvr_fw_info.c  | 349 +++++++++++++++++++
 drivers/gpu/drm/imagination/pvr_fw_info.h  |  16 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.c  | 117 +++----
 drivers/gpu/drm/imagination/pvr_fw_mips.c  |  50 +--
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |  44 ++-
 drivers/gpu/drm/imagination/pvr_fw_util.c  |  17 +-
 11 files changed, 767 insertions(+), 632 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20261125-b4-commonize-fw-segment-loading-188d87ff5ec7

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

