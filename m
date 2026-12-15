Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD6A606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=uVwcoVGb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04C5F10FE7B;
	Tue, 15 Dec 2026 12:36:34 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5D2F10FE74;
 Tue, 15 Dec 2026 12:36:21 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF6YBKK003296; Tue, 15 Dec 2026 12:36:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=Q
 p2KLFtBfKma928NovrYjbnvQPl/1u9Utz0qFiHtwUY=; b=uVwcoVGbHvl5wZVKi
 7K8K9EqFrLhmkqWGa0+5NB8oIC2Z/dQ73rBJ2hFuULrBMjV7nLN+vUnxrIsSXi72
 kRTHi+i6JdaCF3WlowhUjoBUs7Waw6mMtBL1Vo8Os9ROObhV+DqUm2L3UIPeHMkV
 DLSMvMpOn+YibUlrwj0pm5Kfu0Vg+/LhiME9wV+9MXl9UFEFIYh2AZ9++wNXUbfp
 ioDKz06YNlNxc+OElgkRubnnX4m1hF9T0NFC3x0jj8Sa96L1ElWKNcPcE1HwVzS+
 dt3jLn0IcSJKyxTlQgSpBRIR6+n+dt1MEADIW8s4enY0nGL7LNKAzGvbBIHmAUYj
 udomg==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwjctu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 15 Dec 2026 12:36:14 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 12:36:11 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 15 Dec 2026 18:05:36 +0530
Subject: [PATCH v2 2/3] drm/imagination: Relax padding field expectation
 for FW info query IOCTL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-output_only_ioctl-v2-2-90b6a90e4b7b@imgtec.com>
References: <20261215-output_only_ioctl-v2-0-90b6a90e4b7b@imgtec.com>
In-Reply-To: <20261215-output_only_ioctl-v2-0-90b6a90e4b7b@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, David Airlie <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2527;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=rtpTQdCfEOu14rLJ++ZCBnKgs61iDYdVxvDrMqgMwwo=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrITQzffa+5yKCpwcy/mgZvrFQoYkvv528u9y6E
 WzHq5ffymCJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayE0MwAKCRDQJndZfgLx
 cP1tD/oCChwk7bojDGINUA7ahLWInvdJvs3Tlkcen01cMFlHQApCriHdN+lqr8DMcF6GD1l81QJ
 i9ULNi5wnuq9K6ZgJriFOITK2Ma0O6UNpSpJ3vdvuTvFpXwHXIC3Wx6064xmMYmssxM5WLPNuYy
 nGxcJPayrMhp+FXmo35WPMiUwgeCijuGZoeFNAt5GG49oGG1BOCue80fzahZRg+yzde1meYWbrV
 pqwX+Wru3wIbdxyQiC2YC/y3YBl9c+0EAod7SsQjwISMNeEg58/1ePhumH+ds72dgEYOi9oS/2/
 +g6h06AakjHkNdEeSLzGY4OAw6ZzGK1iRCICAkDlyxSYgy63lEw6hSdc8ASBc2oGEpD20LSCY61
 fbkh64sXIJu7An19Xvjz1hGbE89jjIVdT4Sq9Zsx20LnuezgH50yyyjnscrCB6+AQKwZKBr00EB
 YMV2rru3+gI02EcxAwGHltomXU17viqoA2tVQtGasCghoZIEO4NVb9ELsftganWXaRhl2OtxYCF
 2y83aS+MNCdbpCN/WzPulMNdA66TVP2fsLg5/7hJrQsz0/+8y8UySUuw03L9tY1pzGJNAbam1SR
 lbYdYGFJdRn5Rv8FHhtzhczHV7wV0n6U79w7CqiC8QjGsr/Bi3KBpiX6LJXoLVGqdRhGfvyCKJa
 dyy3T206TP8wgCg==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b21343f cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=rgd_OF89eNYr-Cz0qhwA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: EDFVggJ7TSCqFeFHGqlYIAl0DiM-20K6
X-Proofpoint-GUID: EDFVggJ7TSCqFeFHGqlYIAl0DiM-20K6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfX6Y03qc8krp54
 VXR8RNRqUOIL8/BpLbXZ/VdbyMLu4Q4N3JFuli30AH3QmHQu/fTOw34j94OA2QBLpJylrQO7c+N
 /Kk7qC2KLd3cd4DIo36Lf7ts5pGU4cTEeGPgbEqymWcMCR9oQw1wLKzpmMTbg6CsYtqQ84hDYEW
 mzrTI+kxqn7g3lg6zQV9x55jRKGHrC23H9s6Wm0cXJOIPhAuOsmf2Ld5EsPYfo7u6VfwmMMBlJg
 5afbrmvb7VYLeF57oVYSuzw78Id0hzIRJ1WqVDWjje7T+wCK3FkEk5wuSOc96zSG42jEdiUfdPO
 3PLqi0GZRGeATWAY0L01+lT4KKDL6dwVdFF+mZ0ANkxjLgopwwbW+qNBfqJ3bmbxJEfn9M95tgK
 XdHEmtFrGYUmXcqhEeLIIJyMuVfEAHKIEnZ70b2JqgmGTVJ/XZUcwzwW8BDDsJLkpYe1i5ezyX6
 yM+dv6H07WRacOiXg0w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MCBTYWx0ZWRfXxOysXLs2O7Ge
 G8eFDZR/L4W+HD6VsoDXdqwc4a7i3RRAi+gHEJh9v2vZ00p+4VqzXGHq9dPBHqapCHKTb+wkXb7
 GLtAYdPkGsuCJ7s8uOqN5lpH2dNVN2c=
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

Drop zero padding field validation on input parameter for output only FW
info DEV_QUERY IOCTL.

Fixes: de30740dccd8 ("drm/imagination: Support for querying Firmware information")
Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_drv.h | 2 +-
 drivers/gpu/drm/imagination/pvr_fw.c  | 7 -------
 include/uapi/drm/pvr_drm.h            | 2 +-
 3 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_drv.h b/drivers/gpu/drm/imagination/pvr_drv.h
index 31b86286d348..09eb77441e04 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.h
+++ b/drivers/gpu/drm/imagination/pvr_drv.h
@@ -69,7 +69,7 @@ int pvr_set_uobj_array(const struct drm_pvr_obj_array *out, u32 min_stride, u32
 	PVR_UOBJ_DECL(struct drm_pvr_dev_query_heap_info, heaps) \
 	PVR_UOBJ_DECL(struct drm_pvr_static_data_area, offset) \
 	PVR_UOBJ_DECL(struct drm_pvr_dev_query_static_data_areas, static_data_areas) \
-	PVR_UOBJ_DECL(struct drm_pvr_dev_query_fw_info, _padding_4) \
+	PVR_UOBJ_DECL(struct drm_pvr_dev_query_fw_info, minor_version) \
 	)
 
 /*
diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagination/pvr_fw.c
index d620141b5df0..a5291a62bf40 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -1526,7 +1526,6 @@ pvr_fw_hard_reset(struct pvr_device *pvr_dev)
  *
  * Returns:
  *  * 0 on success, or if size is requested using a NULL pointer, or
- *  * -%EINVAL if args contained non-zero reserved fields or
  *    if the input object is smaller than the minimum required, or
  *  * -%EFAULT if local memory could not be copied to userspace.
  */
@@ -1542,12 +1541,6 @@ pvr_fw_info_get(const struct pvr_device *pvr_dev,
 		return 0;
 	}
 
-	err = PVR_UOBJ_GET(fw_info, args->size, args->pointer);
-	if (err < 0)
-		return err;
-	if (fw_info._padding_4)
-		return -EINVAL;
-
 	fw_info.major_version = pvr_dev->fw_version.major;
 	fw_info.minor_version = pvr_dev->fw_version.minor;
 
diff --git a/include/uapi/drm/pvr_drm.h b/include/uapi/drm/pvr_drm.h
index 75541e7d6c21..e6e856282630 100644
--- a/include/uapi/drm/pvr_drm.h
+++ b/include/uapi/drm/pvr_drm.h
@@ -504,7 +504,7 @@ struct drm_pvr_dev_query_fw_info {
 	/** @minor_version: Minor version of the Firmware. */
 	__u16 minor_version;
 
-	/** @_padding_4: Reserved. This field must be zeroed. */
+	/** @_padding_4: Reserved. Will be zero on return. */
 	__u32 _padding_4;
 };
 

-- 
2.43.0

