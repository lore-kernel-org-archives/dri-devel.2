Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B4A606A33E
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=HpzfNTDl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A50710F7C3;
	Tue,  8 Dec 2026 07:31:38 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A63E10F761;
 Tue,  8 Dec 2026 07:31:30 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B84uBMt2363714; Tue, 8 Dec 2026 07:31:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=J
 JCie7ZIxIAPDGXyxiPm0IgWlPHDYSBpyeNKo6rucH8=; b=HpzfNTDl4jtM/ttCh
 NV7pzOfemrIrQdR7wECtkoidimbmDz0BtGUN7nxVp7rO4mfaSOVqybS1+l3R4S3Q
 x5VD7uVREY/HtFIIsbjhFpBoXiGryPXThuJQQejq/mwnJNXX/8Wcki8PH/okicdJ
 fcgEYOGSWRxHrhhWgzzuiW45l7+Ya0Ji1l5C0nZPVQjOAyWc4V/GxO2hTMy2ew3J
 ULpcuZeiut8Wq265WZSrz0ZacJCb/WEZcX5DTLk5bIUwMvghvpq9YpmbszxFpfbL
 eAeP7qDNj7i0+lxniVcmVKIJEGZl5kldZm2soJpXzXJdRFfiTt/hPM92zv/XjNVY
 tanUA==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffgg0x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 08 Dec 2026 07:31:23 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 07:31:19 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 8 Dec 2026 13:00:58 +0530
Subject: [PATCH v3 2/2] drm/imagination: Add padding field check for GPU
 info query
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-dev_query_ioctl_fix-v3-2-faf5c5fa4cde@imgtec.com>
References: <20261208-dev_query_ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com>
In-Reply-To: <20261208-dev_query_ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Frank Binns <frank.binns@imgtec.com>, "Matt
 Coster" <opensource@mtcoster.net>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=927;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=pJxUxpI6giJYucGQkmtaJ31wvQGjDalK7My5sYZG87Y=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrF7I/4RDSAjCXmXKGEgj35Yq7LiCG/GT6h1/O1
 be8tRVaPFSJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCaxeyPwAKCRDQJndZfgLx
 cM9XEACrpf8JUCWhA/nDr0aIW1aiC/EEbwB+caHj6NZdlbzBGqmVqz9UwbEXwvXXKMcq3lLtDVJ
 0jy4bA19pIBYDjtvM98iqMaI8GlcBviYMGs78sFNqhbYJg3Awj0Nr0dnJHI7/fUXEdBDG4ZRAhH
 B5LS1Nu2Jr+FSOH3n5/z9IdwourGYz7A82zRI5og7XMI3cwzNPLulEIr+9lJpeu2MdJiHIasMNf
 uECjqRJDa8xtxGQjxO/zYSfzIKuWLoqax4R503sM07dJ0FswWqKI0jJ5qA8CF/SL87IuA4SJ97b
 ZsnCqzoFemPycC0OHPlH5q4XVGWQNR41oD6ioZT1B748ZWOn3Z4aiK2Ko0LEWfaLi+TnRyyX7Wu
 eFTBjQmOCI25p3DhZLTNvtee54LEftlT9wcMjfcKxmMfB/P71k3w5/uG0A7XX+Fr7W5MwdbPgms
 jID0ChGT/E5XNblslMliDBhPjM68gxBiPFDL+ILB3y5obmPptym+mwknWXh6yJFkyAtEhAZizc9
 5SYmVfW3/e3wdA0ewKQk344ms+cgSOAFdg4RvPQVOR/aPfXRvZ49OPAeyU/FMVTQUXAFBw0B20W
 yGZ5NL+il6X65yjWDLnvbKcXIogUk6CswtWi70o0uO+oL83n81SCy2JcTw6tzHZPFsNqf/McbmT
 fe0h8767w67Mk5g==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Proofpoint-GUID: LIp2n3RtOwsaGwMT9TZPHoN8IcTH7lkQ
X-Proofpoint-ORIG-GUID: LIp2n3RtOwsaGwMT9TZPHoN8IcTH7lkQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX0Z8FpqLIwxmV
 iuhll8BDTDWXq09vOp1Xs4nPgLEz02P+aiVQEbMYiewkk9jfRlAxGgyyVRIUnUNgUjWy1CLQPYe
 Z6vfIDiy6c7O0vASIaa2HWFe2WVoIe7RH0UuhT61TmBVTZ2ivq50Pux2ORYcnK/2Qp39vT9zYAs
 SoZqQjjKQ3Qx6G3EFLE2ddSjKrciHsXWff5ed2csfwKdXJO76l0w3QAJSBa2VT0OlvUs7rI+OEo
 W70Du9gYPlJwATquL9akyoN5aSJaY0mlGBdI6z9MJH5RxWTmsXYjnuDMR4CRMPmRo+REeMZAJBN
 RqsG4m7bXCmBlVB6sryMiriQogiz8TtOzkp5S6ZH8oNaLzLC++rVEHfBSwXKCtie5Mn3yc4TxZy
 bdYPesYKELavvkA75i6SzzC97RSRdws9THG2CQmdY1PHa2TBA7gqFt1f9XNp96Co+petZMupQIk
 PLnKgRIWF6vyBYfMz1w==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b17b24b cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=b8V_V5aJ3SLQabpvMZMA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX/EnAVZUeOzUt
 PqP+cNS2ArOTNioyNsNInbycRJv4H2VXMkmLkIpZFQIRh17adLyWxvsMDfRoKW76g3odoVX2Rm6
 2y4Oxl+cERJymRCI3/ALDXiKm3x49TA=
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

Update pvr_dev_query_gpu_info_get to check and handle the non zero
padding field.

Fixes: f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware loading")
Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imagination/pvr_drv.c
index 2d522a8e46ad..566d5d373862 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.c
+++ b/drivers/gpu/drm/imagination/pvr_drv.c
@@ -365,6 +365,12 @@ pvr_dev_query_gpu_info_get(struct pvr_device *pvr_dev,
 		return 0;
 	}
 
+	err = PVR_UOBJ_GET(gpu_info, args->size, args->pointer);
+	if (err < 0)
+		return err;
+	if (gpu_info._padding_c)
+		return -EINVAL;
+
 	gpu_info.gpu_id =
 		pvr_gpu_id_to_packed_bvnc(&pvr_dev->gpu_id);
 	gpu_info.num_phantoms = rogue_get_num_phantoms(pvr_dev);

-- 
2.43.0

