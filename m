Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63065606A339
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=gQ/lEt8I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EBCD10E974;
	Mon, 21 Dec 2026 13:58:28 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05EC010F65F;
 Mon, 21 Dec 2026 13:58:17 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BLDrbVi037708; Mon, 21 Dec 2026 13:58:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=6
 LkyCLxlADR7QneOmt6PIqJqfFCpGJv/gzMc/PhCfX0=; b=gQ/lEt8IucjzhovRF
 1N7IEQZ8YmT49hFn7zgh8Am2bXDbL/6MX9nMeiKLHO86ObuF2adeupwVFwq4v6W6
 Ah7vGy0XGWSXvUPO2UK1VBf3RgaxYnyyPR35mmJomF3n4YvitqCz6/h7/vMujP0x
 MSfiYcpie58C6Ql0iH0UylnDl1V+9P1saNygtdwg5KBSLsXsSi4iq0uYYCHONTwX
 XhdpDlSFIXHLeZwnuwV9raP1YkMScsugzsasWG7novdekL99+FSMXMZ+lBlmShr2
 njHdEBRZiBXiwm1AnQatKgySYGUpq/a4Ebv+BKS4JdQOXzJKB+8su/MPLO6SuAe/
 TWSNw==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jnjw11ha0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Mon, 21 Dec 2026 13:58:07 +0000 (GMT)
Received: from [127.0.1.1] (172.25.5.26) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 13:58:05 +0000
From: Alexandru Dadu <alexandru.dadu@imgtec.com>
Date: Mon, 21 Dec 2026 15:57:48 +0200
Subject: [PATCH v9 2/6] drm/imagination: Fix size of FW header members
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261221-b4-commonize-fw-segment-loading-v9-2-814d2f42b8a7@imgtec.com>
References: <20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com>
In-Reply-To: <20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797861481; l=1243;
 i=alexandru.dadu@imgtec.com; s=20260304; h=from:subject:message-id;
 bh=+c5DDJ6ClVo04VIdkn9uEl9I1KHJFMMNvZH3MIrXgWA=;
 b=6OW9XUQurUhcLrCSAsxCEo754xIkfPiq06vVaL4pvpERZJeZz+saNcT2E6tciM5IL7S7P8UHV
 BSWJtfL0gdHByNHmdtTpWo4uqSHpxnf4FJ7fH6FIDDY0rBfkSjfi6LU
X-Developer-Key: i=alexandru.dadu@imgtec.com; a=ed25519;
 pk=FU07SyNrYGwhahqSxbWEuzyXlUh47xBXvLvOR7UA6+U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX6CzIuzslCQ9S
 ybvUmD0fodpEHZBbS65xarN9pg5cfxIc3cT+H0xDOZ5g7O6jNsNI0MzoewSoNQvlJqNmkNsf90r
 UjpCv6EfkPovnaht5ij2kbcjcOL+6XQxLL7dVMEnX7EtQjJUslkektHlGAVoi+quVjOFNsCMG1f
 0COMFrc71X2/yDrFUThXcIczp7if/jc1cCs7UO6R9oNtnatvcxWhSAQVUMw1JuOMz0gc1uEoYgI
 K99fVTHn3haKU+5eb+mzqCvmx7nFkeJhb2Z4xmjTg1dsq7VqyTdBl6hm+m3L5o2EP9aYY90Fkap
 od7jGyLg1d4qM3Glr8OTcAfccUQhkpDoaka+u2ngwfO0+ZR8wjyjN2DcmmuXZplaeEK9IVeE/uN
 sj6iDLS9Hyya4mwY0PzCnNNRNmFUQeIgBfUcJj1khj/F+3v1DvxS40GhANXcnH3M/TSc8LZGOWF
 IcxawYfbdhl+3taDKOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX9FFKgp4KKtFo
 YzlKWoOH6t9MaNjsk/mWfczY1LN11PQi5aoU3JV7/myKG86CT3byMGUtk6ERKKDVwYJd5B5WWXZ
 FQzcaRGG8canHuw8HPWU4p8VAyqwbZw=
X-Proofpoint-GUID: q_E31NFIiEw6RCb0lrtrrrEoEEfgkGof
X-Authority-Analysis: v=2.4 cv=Uuv2pOwB c=1 sm=1 tr=0 ts=6b29306f cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=h_3jC4m0AyQA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=iNbrFeQbgqLfWq_HSDUA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: q_E31NFIiEw6RCb0lrtrrrEoEEfgkGof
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

