Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3971606A334
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=ka+XU9OV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 103AA10FD0A;
	Tue, 15 Dec 2026 13:33:14 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F7EC10FEE6;
 Tue, 15 Dec 2026 13:33:04 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BFDGpZV883338; Tue, 15 Dec 2026 13:32:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=L
 E5WM/o60DNPyIR10gz7JQlTkdpP/U9B0vhHeF3KA8c=; b=ka+XU9OVo1YP+ix2b
 mSoB3LWaxtbEzrwxXE1ULGYe6nw4rHGNOTXtI+Q+f5MEEhyXqbH0zQzIsw80yUic
 hNnGWBhtq6AK2IP5N+11ORdXw+gQZFCqFhmhOdg903DVQsQ8CpTKkpzzk5KBrs0q
 F/wSUz/R7dMunAJf2IHAbZ7eh7ZtIMDKnGmYf7h00cOAmvMDb+u8aYMF1NMUeZO6
 58I9FnB1KbJW9pHOboGbbsgxry4pVDBSe/9VZ4id1cCFZtpaYdQweuGkWlSZpSIE
 bVON26rYLsYvOUucGE9pXlQm8hdTjqkJhvty1THAnAgF2ni5NuVAhusZEnfIis5w
 W79ZA==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80apr9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 15 Dec 2026 13:32:56 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 13:32:53 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 15 Dec 2026 19:02:34 +0530
Subject: [PATCH v3 2/3] drm/imagination: Relax padding field expectation
 for FW info query IOCTL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261215-output_only_ioctl-v3-2-c9d5bc973ce5@imgtec.com>
References: <20261215-output_only_ioctl-v3-0-c9d5bc973ce5@imgtec.com>
In-Reply-To: <20261215-output_only_ioctl-v3-0-c9d5bc973ce5@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, David Airlie <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2609;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=v7UT//zZ5bod57iurh7uSB+pwZGfa9hJDLeexE39FiU=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIUF+E1CtJQGEwfByw+tegbKhC+bWuZIUAb0Av
 xszkv4x51GJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayFBfgAKCRDQJndZfgLx
 cDXqD/0dKjdfTgsA4Z6lfbBv9R1+1s8v9xpvJhQrljwS/Lg7dIlOA4LlJFJmC5hbASFzzXiBARu
 V1LFWwpEYD2fty/IGnfcTPrvfAtmTA8BHZ8gZVUMI7VMKobuMmlRvikfpkmNl0XXQifVhZCKedi
 oO9WH8vldxwKsYpx6CGKHEL6n49gGZ/c3mJasGcKXJr+7QMncuotykAnMxVZaQcsRZfCAzk9PYT
 fPnVJNytLCBxOykv0v4QovNi3y5saBZWqPA5l/yfIzbyoi/UMpt06+/bNFKE9aIZvubJdz2GJKs
 dICfJ2xCTQmeNTdFCdd/eHlB+DbzMnrHfpqCrzlIBY/mQpuSLkF7mMvAVPAwRzUrsYmFBwyXG7J
 qkxrdBhLyTyt2t8fdYKGbidl4bSADcvDa7zkA/5gSRU237tk6g4g42MAkOOJcDeKIKbs2Dgzr+U
 AdO8PCUa1xfeR5YPkd+H7pbgGJ7vxbXu+zczsG82b4QyKzE9FfOkhc/RS1pg78xjDZgkJFJzAjV
 l0pquzdOT6eqRv0akWQKBafWTr2Ec3Z4xPv6CeKcr9MiRTbZ+s7WN1+U/QoUfAi7eMu6HeW5jih
 rezurmNcGINufr6ktZ42hEwlKisFb095P3xLDD7JpxjlLIUz9yQC4gisdoGZ2U8aHel/Rp+miGo
 om0r2dUoAyHHgag==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b214188 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=rgd_OF89eNYr-Cz0qhwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: A5f7k34F8szd8_f1axDH-dr0Qw5_7wsq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+8Fcbg29mEIn
 +3qF5FT2V00CMX/StAj7IxDCErkJLl0SnibvVMQ1nHTfKL473AP7wRVv8HNQue9I9bqRARAfmxW
 pTVtRdF0cf29bJ8FFVhixQFVMucG/iBFJe/bEUhupDLEY/6lQP7xCHWU4REIqBzWF4vZENO/qkR
 pM7OCh+J0D7ufamZKfNpARnbW6OtsADU4c7iuy+VvtlLVf/vbrv/iDiPoz9+gHtpHsUlgKdhrZZ
 VuBOyO1Bb+95K9soGzkpLsjDju4hVVkcc1MrrPwfYkS3EKfjVzAVBP1PO7J2XWfGfIVpEcnKXAN
 MGKMQWeZQO/xyns72ocZq6jlwYGMI902dMzsaozXC1FpivkInz2BNcEN/XGECEL8xI1oOtrcKqW
 8udzPf9YlBTfaVCIShztylVVczYhsCAzaMs/IPCJbaLoCCy45hK2YermvKTcLgkV6+Ynrt+2dB0
 WOU0VzKKNgC2mXD6K0Q==
X-Proofpoint-ORIG-GUID: A5f7k34F8szd8_f1axDH-dr0Qw5_7wsq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX0LMMLY+BWTml
 LFmVU7LSs6U23pTVAqb7Yek6Tl89UTaMTwT5y2NGur6vZkk1Pbv2Vp3RzXFZ0Cq1BfIGFjMe3BS
 1Yxn3EbCTrAxByLNky1c/FuTAvooogY=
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
 drivers/gpu/drm/imagination/pvr_fw.c  | 9 +--------
 include/uapi/drm/pvr_drm.h            | 2 +-
 3 files changed, 3 insertions(+), 10 deletions(-)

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
index d620141b5df0..adea3e18e89e 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -1526,8 +1526,7 @@ pvr_fw_hard_reset(struct pvr_device *pvr_dev)
  *
  * Returns:
  *  * 0 on success, or if size is requested using a NULL pointer, or
- *  * -%EINVAL if args contained non-zero reserved fields or
- *    if the input object is smaller than the minimum required, or
+ *  * -%EINVAL if the object is smaller than the minimum required, or
  *  * -%EFAULT if local memory could not be copied to userspace.
  */
 int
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

