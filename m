Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A89606A6A9
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=mYXAtG5Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6899211204C;
	Wed,  9 Dec 2026 08:31:00 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28F7111204C;
 Wed,  9 Dec 2026 08:30:54 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B96nLjT916628; Wed, 9 Dec 2026 08:30:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=5+WWEkdcMHxwu3fQmgETwwn
 ZWhDn7mpc1W2rwlei5gE=; b=mYXAtG5YB7Wxx48TOpMCcZB7NAIqsVTQBmeolGp
 WiiutPWoGwABR7IfiFRHcsdMxkgUc9x31KkJzfqhIsMr5aHVuUbaWwMyjt/k4K+O
 3WSZVW5lXEMikerkcisbi71NIxiRdjJw+1wYflbKuJDLOn20kTtl075XhgMbp78I
 +odv+rFpDOlAlOPeTHySw8Dyz7SJWqLsksr+ZYyNlb1HlqBsUQ/MQjJvNgPSE32w
 w2CuuGj0iRCcDiA4qBEXf5nveep6P4L6/IrnAgAZ3XWi40ARXyzm85ryXcaCMNks
 lexJR1lz0Tqk/aKXwZbKY6ugOOlVBwnbh1JhhOvqGNOy2hA==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ff188j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Wed, 09 Dec 2026 08:30:45 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 08:30:43 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH 0/5] drm/imagination: Use arch-independent names for shared
 firmware defs
Date: Wed, 9 Dec 2026 10:30:24 +0200
Message-ID: <20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-v1-0-29dcdbe2042b@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKERGWsC/zWNQQqDMBBFryKz7oBGrdirFBcmmdhpaRJmaimId
 2+kdPl4n/c3UBImhUu1gdCblVMs0JwqcLc5LoTsC4Opzbkx9YhZKKP3j5RVHJp+6NBLyij0nDl
 yXFDSstKxC/whxTZY042DtX0boGT/olSv0491tXdyr+MH9v0L4RBU+pQAAAA=
X-Change-ID: 20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-3fb2497bb53f
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, Alexandru Dadu <alexandru.dadu@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796805043; l=1700;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=Zj8fPn6EHYPnakVqFWinEGfdgm1IDjQ3cmrcn/a5Mks=;
 b=m9v69ScQDjQVY/5bS/yn3/cgxijE9TdXPztyMI1WPwJ2L+W/PdWKclfzdhl+yhp5+mcjne2ls
 IPRyDSCZr1kBLRbze4sZesBJXmOdjas/+ZkyqzwcaDx+MDH8t9Gb9bV
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=dtZOmFg4 c=1 sm=1 tr=0 ts=6b1911b5 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=ogRZ1vzrMJQaLtODzGcA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX8YpKn8/a6X45
 Qgf+KtE626pgPTRGsQQAJTjmuRmBvKBzIHsClFQWdOIuROHJ2ZJGaVjeDicQfStyCBQw7KyXZW4
 TvWEwGGL0ABagDlK/9zkydd9zXmtx9QexCYdmPUefyLkmmAnosiBWBvMQximKiJ5XV4LPb7MIZE
 jvC+mbXvX4wMrm5x2MrltKab3wAxbnsY9zcnMRl+Nv3+9aNs6AqPxoJbu8Zjhfi3jo0TcpKWffP
 ouLuV1ukRL0V7KiamAen3Ic+Reua4SisiokaNz1lSNK+NZT+/qB4DwfsEHTb1QRzTg/wCxlN9sF
 2Applij07knvpUFXdG143jUXeFvjJ70lOsWZVbI7C447NEpewSqvVKDpaOHHAGrMC9ol8M6mYWW
 yVAR0TRNbBIrdg+xmQJ52Mz8rDYih9DbC21Hi3X2UcmKGGKC3Uf6l8nVnu+Ive8D7fM09HL3zUo
 GyLfnKG4UEcLqcBOHGQ==
X-Proofpoint-GUID: elcs0KS1mfQEvpkiNP4TlMoWWHeVDwjy
X-Proofpoint-ORIG-GUID: elcs0KS1mfQEvpkiNP4TlMoWWHeVDwjy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfXzS7EefTvV0XS
 gbCSsYBUGdFt7UPCbMTjuiP6cUZfTY31RKzIhjFj89xO1ztqNjIHc3Qchzu9qcBk7uiO7S//h1t
 LCi9wRIxCyTq1oUbwpVSVhPajEfazTw=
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
Alessio Belle (4):
      drm/imagination: Make common firmware interface header arch-independent
      drm/imagination: Make reset framework header arch-independent
      drm/imagination: Make firmware logging interface header arch-independent
      drm/imagination: Drop remaining Rogue prefixes from firmware defines

Alexandru Dadu (1):
      drm/imagination: pvr_rogue_fwif_dev_info.h rename to be more generic

 drivers/gpu/drm/imagination/pvr_ccb.c              |    4 +-
 drivers/gpu/drm/imagination/pvr_context.c          |    4 +-
 drivers/gpu/drm/imagination/pvr_device_info.c      |    2 +-
 drivers/gpu/drm/imagination/pvr_fw.c               |   42 +-
 drivers/gpu/drm/imagination/pvr_fw.h               |    7 +-
 drivers/gpu/drm/imagination/pvr_fw_trace.c         |   28 +-
 .../{pvr_rogue_fwif_common.h => pvr_fwif_common.h} |    6 +-
 ...r_rogue_fwif_dev_info.h => pvr_fwif_dev_info.h} |    6 +-
 ..._resetframework.h => pvr_fwif_resetframework.h} |   16 +-
 .../{pvr_rogue_fwif_sf.h => pvr_fwif_sf.h}         | 1618 ++++++++++----------
 drivers/gpu/drm/imagination/pvr_rogue_fwif.h       |    2 +-
 .../gpu/drm/imagination/pvr_rogue_heap_config.h    |    2 +-
 drivers/gpu/drm/imagination/pvr_vm_mips.c          |    8 +-
 13 files changed, 873 insertions(+), 872 deletions(-)
---
base-commit: c88084027d0e922dd925b96e5a0d184ba04a8f43
change-id: 20261209-prep-ddkopsrc-2574-drop-remaining-rogue-prefixes-3fb2497bb53f

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

