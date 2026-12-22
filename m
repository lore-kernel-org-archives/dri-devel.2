Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42ED4606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=wBhlPt2K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84A1C10FAC2;
	Tue, 22 Dec 2026 12:56:06 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A588410FAA4;
 Tue, 22 Dec 2026 12:55:42 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BMCeo7f2542816; Tue, 22 Dec 2026 12:55:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=6
 LkyCLxlADR7QneOmt6PIqJqfFCpGJv/gzMc/PhCfX0=; b=wBhlPt2KH2ERsg/+F
 0ERf2O9ygcsIUiwZyN2HLPvli+of6Nnc7ElqrXuxFZ80mih9jVvn5GDTr+sUbJmo
 HhNDEmlXzgjuIaYUvB5NmmBpHHlBmWFdDPXQ5XZ1XYrFvwvViaCr6kjbW1j3jcCF
 1ZDw27VTs7KjLy/KOB4xWYhCUsCkB5wdifqN1On87AoWI5I0jm7HVPkZZKzWHtAv
 nkU6UhzJhm93/sJQSMjQMUdrhO11UTlArg8nr6a4Yjo00Pl5g7eQ68RjWFaeJ40L
 Pvytsoi4Yo90g2wsGSawW2M8bqUz1cLxzHBgoDab0AUtwcBP4EP4bhIQVI4JXdOq
 ySISw==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jnjw129ch-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 22 Dec 2026 12:55:33 +0000 (GMT)
Received: from [127.0.1.1] (172.25.10.203) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 12:55:29 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Tue, 22 Dec 2026 14:55:06 +0200
Subject: [PATCH v10 2/6] drm/imagination: Fix size of FW header members
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261222-b4-commonize-fw-segment-loading-v10-2-75e4b50c48e6@imgtec.com>
References: <20261222-b4-commonize-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com>
In-Reply-To: <20261222-b4-commonize-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797944120; l=1243;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=+c5DDJ6ClVo04VIdkn9uEl9I1KHJFMMNvZH3MIrXgWA=;
 b=LvzqVXJS3HNM6fiC80rlC1TN5cODE3PDaPW4AHwKRxlDjwFnPEXBmvTjwdf2tIkXsDwEaMtj/
 8Qo7RoLxl38BQKA2cDMH8DS4+4mWIIufa4/RlBQvc8d6EoetZCXbfhL
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX/SD+7jPpGNDJ
 av81+Ro7HLL+wX06WuQDyBVOM5l7AH7yZ1Os2mKQKrPc3DIvfd18Sabnt7uOIaj7pN+lYqIak0P
 7VwhrtihPQT5o+aGJ34mnHm6nok3f2Lsv96EvheCfDcuvcBPdDYcgKzDqcMCrnS0s3V/TaWM9KK
 FQEyYa2m8itvP1n4g3R0mLxVzffpXnu/IKs2OcHUuqIgMK/z2qtYUdJekyOGZgfvyLRMiHTmgbH
 YaEgzbKHV1Y/W4dpk+6RLjhq7/GGfH9mUAxXIzrHfWx5p2mfDmNGkZi848u/sZeTETELgFmG+IC
 afRmlxBtZ6LBqxgPCbrxrJ+UB75A17QdmelIdOM6Y07FGtZdhAPryR8ZB/0UCqjRMzO8EOZ43Vk
 6ghh8hKFqedtKmJxMkscNWYdOj4Jdpxjn5jRNIV3lKuP/djEqn4bLeqZpy/cqjltraa+mcSRdyM
 7hZiIyarLAHty9McFzg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNSBTYWx0ZWRfX2NU1bAY+jNPr
 vg4iq/BsP7w90rrybQzvxMf6DRB+YxMx9+4aq8aSxH/nNR4bemB6Il12bBbgffXBEDH9MZ85cwN
 oEfCo5Urb8yw6MAb3CBMIMfoTRvxUBk=
X-Proofpoint-GUID: Nnl67JdfpIzFCulrqh6lVYuA7vqVDtey
X-Authority-Analysis: v=2.4 cv=Uuv2pOwB c=1 sm=1 tr=0 ts=6b2a7345 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=4EFqt8Tv61wA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=iNbrFeQbgqLfWq_HSDUA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: Nnl67JdfpIzFCulrqh6lVYuA7vqVDtey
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

Don't use enum types directly in the FW header structures, since these are
not guaranteed to be the required 32-bits.

Signed-off-by: Matt Coster <matt.coster@imgtec.com>
Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_fw_info.h | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.h b/drivers/gpu/drm/imagination/pvr_fw_info.h
index c3639440610e..3ad79c59d5b1 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_info.h
+++ b/drivers/gpu/drm/imagination/pvr_fw_info.h
@@ -104,10 +104,18 @@ struct pvr_fw_info_header {
  *                              section of the firmware image
  */
 struct pvr_fw_layout_entry {
-	/** @id: Section ID. */
-	enum pvr_fw_section_id id;
-	/** @type: Section type. */
-	enum pvr_fw_section_type type;
+	/**
+	 * @id: Section ID.
+	 *
+	 * Values are given by enum pvr_fw_section_id.
+	 */
+	u32 id;
+	/**
+	 * @type: Section type.
+	 *
+	 * Values are given by enum pvr_fw_section_type.
+	 */
+	u32 type;
 	/** @base_addr: Base address of section in FW address space. */
 	u32 base_addr;
 	/** @max_size: Maximum size of section, in bytes. */

-- 
2.43.0

