Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D870C606A686
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=vXUbPuA1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 347BF10E656;
	Fri, 18 Dec 2026 15:12:36 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF34D10E70B;
 Fri, 18 Dec 2026 15:12:29 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BIDfBPb510573; Fri, 18 Dec 2026 15:12:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=dk201812; bh=2xz3SrFa9mKUv5cfHL+so0F
 zKar+l/Zpj0BKInzren0=; b=vXUbPuA1uwsq3QrpYHsX1Tb8RM5oakDvSxHcwkT
 jG0NDTD07aQoEbbjrZMNm5vyilIHaosFAnLQT5ukf+EP9ENOsdKRDacKkoNj6xVw
 khrByRRd6JaGyBZP/EAVy6nu2lko8jW4SUYjkysTjU8uV8byqr227sHvn/RS6H83
 /V1ZftJxDZ4CryiMLr4fPx4znQ6iwN8XKVFXZlL+F2igs61pG8pDGLdj83eXO4UZ
 D8Kz8f89bImQA9aYCRgyTA8DaQWPktqxQ6jlIuFFH003OhOiZR9u51iEnczJVaMg
 Fx0rcoIVTszD59y5xWH6dkP6GvKvYIOZiYv9VbxHCsz8Y2g==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80dpdq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Fri, 18 Dec 2026 15:12:11 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 15:12:08 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [PATCH v8 0/4] drm/imagination: Clean up MIPS firmware interfaces
Date: Fri, 18 Dec 2026 17:11:54 +0200
Message-ID: <20261218-b4-simplify-mips-pte-defs-v8-0-bd5a1860a5f1@imgtec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADpNJWsC/43RzU7DMAwH8FeZciYodvNVTrwH4pAPdwuia9WUi
 mnau5OOwyoqRRz/ivOzZV9ZpilRZi+HK5toSTkN5xLs04GFkzsfiadYMkOBGgRI7iXPqR8/U3f
 hfRozH2fikbrMCT1Bp6GJIFn5P07Upe+7/fb+m/OX/6Awr+BacUp5HqbLvfkCa91/+izARXl20
 XivLSG+pv44U3gOQ8/WRgtuKMQahYUiQikwiMZJv6OaLaVrVFMoZY2wJlqHVu4ouaXaGiUL1Wq
 lhQQSUuynUg+qWDVKFSoqHzoTW+XA7Si9papT6UJpBarxoXUGwo4yDwqhuiuzXlCLNkiNFP/s6
 na7/QCgMbYulwIAAA==
X-Change-ID: 20261014-b4-simplify-mips-pte-defs-e2be1f613d14
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Paul Walmsley <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>
CC: <linux-kernel@vger.kernel.org>, <imagination@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, Alexandru Dadu
 <alexandru.dadu@imgtec.com>, Brajesh Gupta <brajesh.gupta@imgtec.com>,
 "Matt Coster" <opensource@mtcoster.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606728; l=3723;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=MWAv8LRXzboMOZoAm8HAZEOk8pPkPzWZXL2wKSRo8dc=;
 b=ypPzZxQ7QqTZ/8Xj+1fqUX86xNuelR8welVEuascqVBIzht3CCRyuSF9H7RvUEHXGK8xgcMSE
 rRTbjnd9n7HDs+4uyF1MIkzrO0A62l+ry0rdqw8Lb8xwUWOrjV7EEU+
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b254d4b cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=bC-a23v3AAAA:8 a=r_1tXGB3AAAA:8 a=QyXUC8HyAAAA:8 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=_O3DOGVWAAAA:8 a=e5mUnYsNAAAA:8 a=37_Hhy9oBCt8YZBu8RgA:9
 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
 a=2TKV-7w1aU1AVAwN0oqT:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: fmMmDUyKnh29ao4SyBneDTBumLeFsidV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX0ffxFiH2ZDG9
 S1/gSBtMqd1DJbGuDMi7pKN6NY63l9AtDImC8PlvxjfiiLC5yU3MJbrCTVa56MJX5H0WNx2OMT9
 5cKS1iMSFODrdE8QSVhl6BtX6dy2JLY/whp3z/zT+j1Lq89oEXgEbd8pTGWZVqXam/hw93S7Yjy
 PuGCB2yF23yMvvGr/F0Hx1OjcdlZcDzdcKlKCx7Q2RDuiTDaV+8JhZG9kJu8Eglt5njKr2dCnk0
 z+jnvvQ4Sm/5RV9kdxjGZzn+qdxU2lhqHGNhHNMkwQXykxr9COG0qfjxoNZCHT71o6LQR3z16eV
 vy4tZQlKNcCzRWoxXlc9inU9YDOtE+t9fKtamRLGMS9xJYDuwfpASp3cumULXJmz2sTCkiZcDbv
 WGzdMcQPxQnMZA3EW3UiEN5C6YCOEar/ytS4b2N4JuR7Uep0+rqhEqm+7ZYcFQrdR/2UYlZdZkj
 X2oSTOnfHU3xzbTsuNg==
X-Proofpoint-ORIG-GUID: fmMmDUyKnh29ao4SyBneDTBumLeFsidV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX5gQLqOkZ9pFD
 RzDjFAAPbyNMEb6e9Ip1RZacvMCz4SxpDu7CWNOtDCL6PA2iNIDFMkb7Q/WwUvVcRDz/1YKHn3z
 kW3aCwwUA6aQ6K3emVWtunvAb2odwHw=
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

1. Limits access to the MIPS firmware interface, keeping its state
   within the relevant implementation.
2. Align MIPS firmware headers with the other processor headers and add
   "_fw_" component to the headers filename.
3. Improved logging in error paths.
4. Simplify MIPS PTE definitions.

Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
Changes in v8:
- Update with fixes reported by Sashiko.
- Link to v7: https://patch.msgid.link/20261216-b4-simplify-mips-pte-defs-v7-0-b609c462ed84@imgtec.com

Changes in v7:
- Update the pvr_vm_get_pt_phys_addrs() to use PVR_MIPSFW_MAX_NUM_PAGETABLE_PAGES.
- Remove include guards around the include of pvr_rogue_mips_internal.h.
- Added "Reviewed-by" tag.
- Link to v6: https://patch.msgid.link/20261109-b4-simplify-mips-pte-defs-v6-0-65153bc9a71c@imgtec.com

Changes in v6:
- Included linux/types.h in pvr_vm_mips.h (issue reported by Sashiko). 
- Link to v5: https://patch.msgid.link/20261102-b4-simplify-mips-pte-defs-v5-0-d5bcf7d95a1a@imgtec.com

Changes in v5:
- Update documentation for pvr_fw_device struct (pointed out by Sashiko).
- Link to v4: https://patch.msgid.link/20261029-b4-simplify-mips-pte-defs-v4-0-9656041e040b@imgtec.com

Changes in v4:
- Update the commit messages to better describe the changes.
- Link to v3: https://patch.msgid.link/20261026-b4-simplify-mips-pte-defs-v3-0-587087d8a284@imgtec.com

Changes in v3:
- Squash a commit that ads "_fw_" component to the MIPS firmware headers filename. 
- Link to v2: https://patch.msgid.link/20261022-b4-simplify-mips-pte-defs-v2-0-ee2402c03a4b@imgtec.com

Changes in v2:
- propagate the commit update to PVR_MIPSFW_TLB_GET_PA().
- removed the RISC-V group from the target group of this update.
- Link to v1: https://patch.msgid.link/20261014-b4-simplify-mips-pte-defs-v1-0-b4ad7bb68e22@imgtec.com

To: Alessio Belle <alessio.belle@imgtec.com>
To: Luigi Santivetti <luigi.santivetti@imgtec.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org
Cc: imagination@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org

---
Alessio Belle (2):
      drm/imagination: Limit access to the MIPS firmware interface
      drm/imagination: Make the MIPS firmware headers arch-independent

Matt Coster (2):
      drm/imagination: Improve some logging in error paths
      drm/imagination: Simplify MIPS PTE definitions

 drivers/gpu/drm/imagination/pvr_fw.c               |   6 +-
 drivers/gpu/drm/imagination/pvr_fw.h               |  11 +-
 drivers/gpu/drm/imagination/pvr_fw_mips.c          |  80 +++--
 drivers/gpu/drm/imagination/pvr_fw_mips.h          |  49 ---
 drivers/gpu/drm/imagination/pvr_fw_mips_internal.h | 305 +++++++++++++++++++
 .../drm/imagination/pvr_fw_mips_internal_check.h   |  35 +++
 drivers/gpu/drm/imagination/pvr_fw_riscv.c         |   1 -
 drivers/gpu/drm/imagination/pvr_rogue_mips.h       | 335 ---------------------
 drivers/gpu/drm/imagination/pvr_rogue_mips_check.h |  35 ---
 drivers/gpu/drm/imagination/pvr_vm_mips.c          | 163 +++++++---
 drivers/gpu/drm/imagination/pvr_vm_mips.h          |   4 +
 11 files changed, 519 insertions(+), 505 deletions(-)
---
base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
change-id: 20261014-b4-simplify-mips-pte-defs-e2be1f613d14

Best regards,
--  
Alexandru Dadu <alexandru.dadu@imgtec.com>

