Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD52C606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=SYV9qdEQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD3BC10FF6F;
	Tue, 15 Dec 2026 14:11:29 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75DAD10FF6C;
 Tue, 15 Dec 2026 14:11:15 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BF6gj7w151655; Tue, 15 Dec 2026 14:11:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=Q
 zalP8INF/mUXBVMY+jJQybA7Js0R9tpMI2dg3q5a6U=; b=SYV9qdEQJ5szgV50B
 VMp8akmP0/VxD5n16EpD9ih0bS8Mn8yORNc8lA+MSpNr6EL3thJ8jcTzs+ZXC/Om
 OaWzNqbm/hljw+tR4r9pPTzetU1FjruE88R2eXv1LSJo+lZCYl4bwnewD2EhQ8dV
 /zk/7ZId/pSmTHM1TirAl0MdmNTBpSZWAyP2DNq5LtvuqPIFdNh8diXKbK3tEUGj
 wXB/o8cxnP9m3AIR6aXNyuI0X/weR/uO1ISqHhrtTiJnuQtDv7QsAfdU7U488/SJ
 jtclNKGU4/P4E8KJg2FzWtsrp4GfmNuTuLhV68Q3VH9cLc99qwBZ/LQDE5giHfdc
 eORoQ==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80ar0x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 15 Dec 2026 14:11:06 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 14:11:03 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 15 Dec 2026 19:40:37 +0530
Subject: [PATCH v4 2/3] drm/imagination: Relax padding field expectation
 for FW info query IOCTL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261215-output_only_ioctl-v4-2-e66fa74df5d0@imgtec.com>
References: <20261215-output_only_ioctl-v4-0-e66fa74df5d0@imgtec.com>
In-Reply-To: <20261215-output_only_ioctl-v4-0-e66fa74df5d0@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, David Airlie <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
CC: <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, Brajesh Gupta
 <brajesh.gupta@imgtec.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2608;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=FSNaB6u0bjb0yhokVjyzcJWo76exaztgTPKapgVJlp8=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrIUpuXJnhJ2y4AAV2Op3c3zI0lMIHHe73YpEzs
 UOZMAAhpkiJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCayFKbgAKCRDQJndZfgLx
 cDaUD/9SrgaQu2q/8UYGqwc/TcaS90ihtYzB5v6sb1BoXtSyREyih70UFjV+fYraEuNqxeuDawZ
 61G6AjaPHadc4s7JVO0fKsNsrE/wsHSUGInbcXNSdAWGOCdTo8WDLrm1pzzBj+ket0CLu310/qd
 RYT6uEnRv6ITwDNjhn4HN7tScS4xeW0xYbD/vXkuwYj/hGArqyFy+aJgvDcJWQZ2IrSGI2S+v8I
 lNlRwHZdr+WEfrTTdat0+KsZhhHeaXjtPU6RrFk1I2GvH3mA8LgY6n/GVyXy2PD06hdLKU5cjRS
 2ShUIvEaaSe3b9y7T5TqtrAIJKtfUdjjf7RDJya0QoKbpJdjIQ2+JAKwVMypf0CubvrLdmJDbHy
 7tXo1KwQRT7Swb+g8vbmSG3vtqsBLNgW1HiIEs6+BCLUBocwUJ+Pyzwd/4xML2yYsnGCXjXV//f
 N0sNWszv9p79Ax1zULk880h78g50XIOr+n0WX/f1+oPuO94LtLPfHxa/AkgIuGg2vYW56M3NBaA
 fY5e1qSAWM/PWmlD/sb4Vz5ZDkj+oNDo87dvmuuohayB9FjAJoPWXNFH0PNVyu/2RsL3rfmEgd7
 hQJiUXR/awP7yTm18K40sdkAkvMAejxYgOSifnCd9Fa/f47kadRTT+gqUcullb0BY6Roiclpfoi
 eXWpvFiUjwGS0+g==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b214a7a cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=rgd_OF89eNYr-Cz0qhwA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: oVELtkCtAI6vyLaAgs6uivbbbbgEmZM1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX1kh03cDFCNtA
 CKB09GOOVqWCbseadWwLD6GbKGvceBy4hc3QBcvrl1r25m1gURj9asugm69Xyd2wUsSFF4UCuP2
 oJUSxaYIwg6nbBpLFN8W2bV9lHg+9F32RzekekEXq2FB9oUEWomghokRF2QRpjEA40ERfqqD6DF
 q+O/SXZ28avtNPcvij4ppP1lBkPqR2cxYhHcGSSz0sMK38A1axSKq+xIoABnAx/g+GIVnQVF5PP
 oEGIalNmZJS9+kjGIsuzXXBzlYBw11K32I/p8A/Z/FVXXZXqd0jZ/5rX+GsXTPeOkSaSSC0Nayv
 xz7wdvsAP1cPk8pny2dt/1RKOAs0p8lqPfA4bvCbTCkp6lrEy510KJQasAvR5MSyTwFTjZ+vDyd
 YPqLN7jebBPNwHtKawgMzQcbOYR2R6kmiX8CZrKJFaBCHPkWcS6qm7ZWtaE4uc+4n5udK5AOs7H
 8sly6/whB3nIj1aOIpA==
X-Proofpoint-ORIG-GUID: oVELtkCtAI6vyLaAgs6uivbbbbgEmZM1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX7Y15QKg+xqMx
 s4Qps6aP5UvyS/Jqdr/1+BfiBp1Abct5TjyWBLrfLnB9qaNSZ6kaRjcuIDqVMz59TR1UKE/Oioq
 bOD6a8HOs6bmI5asbaxqtSSnJL5XdFQ=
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
index d620141b5df0..d61539811166 100644
--- a/drivers/gpu/drm/imagination/pvr_fw.c
+++ b/drivers/gpu/drm/imagination/pvr_fw.c
@@ -1526,8 +1526,7 @@ pvr_fw_hard_reset(struct pvr_device *pvr_dev)
  *
  * Returns:
  *  * 0 on success, or if size is requested using a NULL pointer, or
- *  * -%EINVAL if args contained non-zero reserved fields or
- *    if the input object is smaller than the minimum required, or
+ *  * -%EINVAL if the object is smaller than the minimum required, or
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

