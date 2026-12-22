Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4AB606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=ebWay1nk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2802A10EFB5;
	Tue, 22 Dec 2026 08:18:45 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 321F510EFAB;
 Tue, 22 Dec 2026 08:18:15 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BM8BlEd1889011; Tue, 22 Dec 2026 08:18:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=MDldJaRGeA6zFqP8Zsn3XSq
 9DC0704qA34/aLisMLnU=; b=ebWay1nkVO6L205nq3tOHKH8CEirZm5WsQLSKSG
 tVGtua2pJrw/LfRP54j6aNrVR0y4ztxEGgSasLfBMNXj2LlcPjNsQXZuWxDqJ7qJ
 51ehk5xhg+lxNFz5CRoEHWwqNBVGzM2cNmA5OqymDcoPMrhxRH6TO/ZErC4k+Rq3
 VSbh/y5sNwiUGGmg8V2GOtnOQISn19rOotg+wyqaS3JpJOd0AeApWazqGcR8fa64
 2SVgOoOQU0AbkS6B4ZZ+llRJ0VwALby1+iDbGlwbP4+pizVASHA08zCfsrucdvJ7
 M9cB4uSoHidppEqMNJYBoNqo9XSWiezXcu6f/U+arJxtkMA==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2whva4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 22 Dec 2026 08:18:05 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 08:18:03 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v3 0/7] drm/imagination: Use arch-independent names for
 shared firmware defs
Date: Tue, 22 Dec 2026 10:17:42 +0200
Message-ID: <20261222-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v3-0-b62ef6c09a6d@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACcyKmsC/6XOQY7CMAwF0KugrMcocVuqzop7IBbEcYtBbaqkV
 CDUu5OAkJjtsPzy13++q8hBOKrf1V0FniWKH1IoflaKjoehYxCXskKNG4O6gTHwCM6d/RgDAVZ
 1CS74EQL3Bxlk6CD47sK518qVIxStxbKpra2KVqXZ9yGt7vavHC/2xDRlJzeOEicfbs+fZpN7X
 /CzAQ3YOHKWUZdot9J3E9OafK+yP+OHYOp/CJiE0hA2uiJXV/RHWJblAb/AOdRlAQAA
X-Change-ID: 20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-3fb2497bb53f
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, Alexandru Dadu <alexandru.dadu@imgtec.com>,
 Matt Coster <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927483; l=2951;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=VHhmPugU+T7cr+/K9AitUnBzp2rqkX9ZRGvoqsOE+6w=;
 b=u6ZHTCEjcL8akuwHUD+6wmpF4Gm31QolKcrFkbOdbpN4XqjeDdju/VM+vWCAKQdCyHSn8pDJq
 j0RgkYmcaGzA3/spiWOk0tVc0v2tjpF4xS0ky6O/rENJvg3HTMTHCbl
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-ORIG-GUID: aa5WjyXFjNJhkPy1vUhzqNBx9CvuGYv0
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2a323d cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=W-TlgVjOv-3RzBeD23cA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX7FbmMaWQvaef
 BER5tXK1Azs3cBss898sSiLAq2EUGg6wf19TpNK/Onq/TxsKWHKSgumnwi4+E75Wd3qTTPufAJh
 nNgKbtg7m52m134MFC651YhjxestVF43rnrxRImyHjv9JYm4+cE/Uzsxz70hHoCFNmKuQnxwowO
 yCV+oZXlaog8GUMfg/IspStA5eydj9VDZ3Pknef2gJuZsZ0RJ1S0E7I71E4f23QhZ3ysxkvkwCI
 IMpybKeQ5ClMfITumIJ3ObMmjcxacaEbHZ9oLKQtZxExO2VViXvy1a4nKAYP2PWZT49C4WbmvsY
 VTg3cspJEve3pIETSEjPniQinpKFMJDPIIsCMepnnWRBgyb0XsrINoMy0PjQSoA83T4UiOOKqKE
 1FkwYqz0+3wwn7gaAoWAGYTHQotv5Jzk2bb6rYRsZmcj9s20tSV7ZN3poT0BoNURdwMbDtsLQf4
 z4/3mJY0Gue1HKd1Eag==
X-Proofpoint-GUID: aa5WjyXFjNJhkPy1vUhzqNBx9CvuGYv0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX4XAV/Zrc5fDp
 8hur/JEqVyc0Bl1yyjlYM2A/L0TaEw3Kk06IkgK27BWdFZ+sOPPOFJWY/uNvdnEjAz3+GaRm128
 5zeN1+eTTJXDskRTG9SWTBh0DShvnfI=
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

This series renames the definitions shared across architectures to an
architecture-independent format. 

Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
Changes in v3:
- Fix some Sashiko remarks.
- Link to v2: https://patch.msgid.link/20261217-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v2-0-41c2905cd75c@imgtec.com

Changes in v2:
- Rename pvr_rogue_defs.h to pvr_defs.h, use PVR_ prefixes for shared
  non-register hardware definitions, and remove unused definitions.
- Use PVR_ prefixes for firmware processor heap-size definitions,
  including the Rogue-only MIPS definitions for consistency.
- Link to v1: https://patch.msgid.link/20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com

---
Alessio Belle (4):
      drm/imagination: Make common firmware interface header arch-independent
      drm/imagination: Make reset framework header arch-independent
      drm/imagination: Make firmware logging interface header arch-independent
      drm/imagination: Drop remaining Rogue prefixes from firmware defines

Alexandru Dadu (1):
      drm/imagination: pvr_rogue_fwif_dev_info.h rename to be more generic

Matt Coster (2):
      drm/imagination: Move and rename non-register hardware defines
      drm/imagination: Rename FW processor heap size defines

 drivers/gpu/drm/imagination/pvr_ccb.c              |    4 +-
 drivers/gpu/drm/imagination/pvr_context.c          |    4 +-
 drivers/gpu/drm/imagination/pvr_defs.h             |  102 ++
 drivers/gpu/drm/imagination/pvr_device_info.c      |    2 +-
 drivers/gpu/drm/imagination/pvr_drv.c              |    4 +-
 drivers/gpu/drm/imagination/pvr_free_list.c        |   15 +-
 drivers/gpu/drm/imagination/pvr_fw.c               |   42 +-
 drivers/gpu/drm/imagination/pvr_fw.h               |    7 +-
 drivers/gpu/drm/imagination/pvr_fw_meta.c          |   12 +-
 drivers/gpu/drm/imagination/pvr_fw_mips.c          |   10 +-
 drivers/gpu/drm/imagination/pvr_fw_riscv.c         |   10 +-
 drivers/gpu/drm/imagination/pvr_fw_startstop.c     |    4 +-
 drivers/gpu/drm/imagination/pvr_fw_trace.c         |   28 +-
 .../{pvr_rogue_fwif_common.h => pvr_fwif_common.h} |    6 +-
 ...r_rogue_fwif_dev_info.h => pvr_fwif_dev_info.h} |    6 +-
 ..._resetframework.h => pvr_fwif_resetframework.h} |   16 +-
 .../{pvr_rogue_fwif_sf.h => pvr_fwif_sf.h}         | 1618 ++++++++++----------
 drivers/gpu/drm/imagination/pvr_heap_config.h      |    2 +-
 drivers/gpu/drm/imagination/pvr_rogue_defs.h       |  161 --
 drivers/gpu/drm/imagination/pvr_rogue_fwif.h       |    8 +-
 drivers/gpu/drm/imagination/pvr_vm_mips.c          |    8 +-
 21 files changed, 1005 insertions(+), 1064 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-3fb2497bb53f

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

