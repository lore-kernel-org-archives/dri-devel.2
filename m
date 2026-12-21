Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D747606A337
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=YdkN8pPW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60DD710F661;
	Mon, 21 Dec 2026 13:58:28 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F361A10F65E;
 Mon, 21 Dec 2026 13:58:16 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BLDrbVh037708; Mon, 21 Dec 2026 13:58:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=6NXUbRJJw74oxy5OSr4YVZb
 MMj9DDSzvAJtna3d9dLo=; b=YdkN8pPWZ/HUuswTK7WoU0OsiBl86B2kM9Mgbyb
 hwozzfnEg2OYQXnYJvn95eUIM304r6zEdcYzdukDGLewUNyuv2Ms2jUg28+NaHQu
 2qG77hRxDMgQJvvE3PHP8zuYP3vLpqUu7j2guf/eOiZOsz051vK49X9bFHe4dqjE
 F7pA0KiMOUjt7PAa7ENKJ1yt+nN4lTFLo6OqhUDbfEEkGXYGWxQdG0hDL6W9edGY
 WjLpzve3PDqoCRdwlG8d7XH8MnW5NDiR+ZuPCDQEVGGk6++M88fjAjXg8GF5BOpZ
 EsJk/GeQxxjPIbTfqCP0LFRtunyocpuPyT2XJmk8UGmlLaA==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jnjw11h9x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Mon, 21 Dec 2026 13:58:04 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 13:58:01 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v9 0/6] drm/imagination: Commonize firmware segment loading
Date: Mon, 21 Dec 2026 15:57:46 +0200
Message-ID: <20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFswKWsC/43QzU7EIBAH8FfZcBYDdPioJ9/DeAA6dDG2NaXWj
 03f3el6sKaH7gUyyfCb+XNhBceMhT2cLmzEOZc89FTUdycWz75vkeeGaqaEMlIqzQPwOHTd0Od
 v5OmDF2w77Cf+Ovgm9y2XzjXOpqQxWkbK24gpf14nPD3/1uU9vGCcVnbtOOcyDePXdYVZrn23T
 5slF9zURtvktfKxesxdO2G8p1dsHTerP5COY1ARCDo1WuoqChA7sNqCcAxWBDoIAJVOwVSwA2E
 L2mMQCNSQVACUku4dqLdgfQxqAoP3UgUB2Kh9ZLMBpTgGDYEieVVryhtS3IF2C94Q2RIY17AQj
 LRq/4duC7pj0K2RQ3C2lkE1KfwDl2X5AfZP9VAYAwAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797861481; l=3628;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=pDrzSLqEw/4HuAhleF8QxAEGt33K+Ylw0CJrZwJUZbk=;
 b=NtT6plj9f/tW9dl+oTt9s3QKe4Hm4fl2Q4wLuOVoOEkk3VuJSCXqRa8cML9Efy6eeBoeTOTbq
 k/iWP9Y7ZI0AcYYZRRFI5e4lprJ/IBhN9DSLQuLUBQU34dPguz6EpBp
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXz+eMx9gT1Ay6
 nYppXn/ZCicfP6vM30iB2jkDYrM80r51maK3p961z429zxAAqf4BqrIZff/XR96Gk5CI4xByOLz
 dJozQx/Q1L+Xe1W7Bo/bei55MxZ7B5y51LdGLzBhYlQ8pIuz7ijiaT8L0I/A3Y4zfq5BbrpDfop
 usq8JOXI5Qw4AoaTsJVnI4d63szLCmOj6P4I8CbqTjYhuiajbjmuQHzhdKB7Swi8cRQHGaaaF4N
 d4dxGkvZSJEoWLFLJu2r3qX2BhUbnwPoI/4Xe4iu5cEjeWLW5fw2Kt0sN3/516eZmCAQ9gKNKH0
 XoyseCyj3aIrjmAZpg5UW7DPsGbzkmkKAywOU2hdz5K0hp/szzy4t+5RuojAKjEz2RNCoR+lNon
 scJk7Os9HbAGH1k9k4afNUq0SNspX0WRX3hqMbqB94widzoChfBPz8XFh4MKlIpUnw1oRP1YP1x
 3vcRkWvSA1YuyY+OsXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX/wzDLNCs47Ce
 7/etA/b7NQaz23dmT3/WhPvoQAFB6LIogbgJauiBgf+tVlvb9SeZwPA4+PJxIB8VBIxUiXEZY/v
 OXY13b6tOi/jT+0Cl4Dd6HAE82j6ICw=
X-Proofpoint-GUID: Zhtr6dVD4xLTfkDcuiEJk8viWqW6r9SK
X-Authority-Analysis: v=2.4 cv=Uuv2pOwB c=1 sm=1 tr=0 ts=6b29306c cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=dbpyXHk-C4kwGCoxY4oA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: Zhtr6dVD4xLTfkDcuiEJk8viWqW6r9SK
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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
Changes in v9:
- Update the cast mentioned by Sashiko in pvr_fw_info.c.
- Remove #include "pvr_fw_info.h" from pvr_fw_meta.c (Suggested by Sashiko).
- Link to v8: https://patch.msgid.link/20261218-b4-commonize-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com

Changes in v8:
- Update the description for pvr_fw_load_metadata_and_device_info().
- Link to v7: https://patch.msgid.link/20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com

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
 drivers/gpu/drm/imagination/pvr_fw_info.c  | 349 +++++++++++++++++++
 drivers/gpu/drm/imagination/pvr_fw_info.h  |  16 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.c  | 118 +++----
 drivers/gpu/drm/imagination/pvr_fw_mips.c  |  50 +--
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |  44 ++-
 drivers/gpu/drm/imagination/pvr_fw_util.c  |  17 +-
 11 files changed, 765 insertions(+), 633 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20261125-b4-commonize-fw-segment-loading-188d87ff5ec7

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

