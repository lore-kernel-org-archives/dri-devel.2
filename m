Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832EC606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=UVanJ96K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8DA310F761;
	Tue,  8 Dec 2026 07:31:35 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34B0110F7B0;
 Tue,  8 Dec 2026 07:31:30 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B84uBMs2363714; Tue, 8 Dec 2026 07:31:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=d
 0Aqew4I6uI0kZ6ARbBV1ynd2STzRe/EwMGfiwdpW3o=; b=UVanJ96KZtt727AAi
 IJeM29SGMtCdxgVNDKtaLnlU8qYTPy7qeGI4dk1knlo3yE1q30P5J9HRyRmMYeWm
 xgEGfg67LZTWkWWmVCJQZPSrHOGzHPB9sisVIUSzDzJZHvXjHE2Qru14M5fkiWlE
 VUi14Fy9Pv1hIjd0hgX8o/akA7chNmm5KHeXL50vdU2vbRJOf7INIXby/DUFHzw7
 zpncJkX2BikO2wvWxXYD/spteiigWAzfaeKw5twE/ZJ+6EZ7y6JQXDgh23P8cwHK
 8y4WcO42HLZe2Fwdh5peaK54FP98HtB8n3Zo3OveBAMjjuHLGHilJHM912UIxos8
 4SvDQ==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffgg0w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 08 Dec 2026 07:31:22 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 07:31:15 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 8 Dec 2026 13:00:57 +0530
Subject: [PATCH v3 1/2] drm/imagination: Read complete input struct for GPU
 info query
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-dev_query_ioctl_fix-v3-1-faf5c5fa4cde@imgtec.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1222;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=+ETEixKFH5ScqW8pvGiQjtkTkdyUMWgx6wGi0G8A0/M=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrF7I/UTSXJqzK3Oa4ThDl3lCEaaYikRmOC94oe
 J+0NPUZ/4mJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCaxeyPwAKCRDQJndZfgLx
 cISoEACyNZT+BvWlndRz44RjdwduU5n/Ja3UVKFpJuVC7lYaWHYp3YhipaYmxvKQBauJF5cjAqo
 wx+ufIKGzLkXjMEHf6qWWmyrbtCmFPOqwstrJCHzGfSHXoZxAkAGsoK7xAn5GO0RTKZ8KwalVOn
 /9brBlt8UK717NsRjDfnI1+5pdHxRevB8h8WmUL15JNlf3aQoSrepmnwz4ks3UbqN1TOkgxmtiM
 YHYrGqJBn22NotcFWkNYEUbEidwC46dmyDUU91qYW17lSgxPVqn9HfrsPOebtuyqpRwzcISuBqr
 zJKqTMRGkc1nWTjt6hGKrsP12pIR3R+PxWEA3IGK5R9rOBsyzAVsK2+xcplnRSSZXesM+kHmjzz
 bimOLEt1lUX7/d6LXFIDb/zNGUod19ncVmuiuUIjRGu4zA6143fKEdEpwqSJfQ/tnNAy5Y/Qzal
 Xg9BE35ZpucUEWvbkUw4Twi0asrq9eevMss7xaKgBGXR3qetF7ZldpjW16zc5lrFNUXXIyUiZH2
 weBTTQkjvhYJP2T+szHRWSuCCpnGO8x10MB7x/75yKuWMN5JgdCYPgtBKTORjHcl99AudR51e2N
 gNASFZzwjiTZcC8Dxm58QhaLy+7JwFOoN/BsxLR40Vo7QoZcznSWtb+/rZ3JdCbz5rDJFSea3Wz
 1y8xRmToO9lLwPQ==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Proofpoint-GUID: U7U7BfHnchclMbpoyvOywl-w0H7Xbz3c
X-Proofpoint-ORIG-GUID: U7U7BfHnchclMbpoyvOywl-w0H7Xbz3c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfXzeKgX1ua2MPy
 K7rGkhiM/AtzU3pom83wJjETP3dohrYxmRlyhG4UntEaM6CH67JPeKgsw2DuhCKKcSOyNOItcTN
 ecA3MYtcbZU+PVwUKQug4SebFZJ/BrS8amEe4F6EmF0zUS8XZyvzBtd4y+ac0W6Uk6ch1kxaRnx
 wETqg2/L/WFh6yR9WBk7jDAfjzaMVLlkma4HE7MOuphngCx2N8BswsUSK1N95RWtdLtmDoYfM2w
 pfRxej3oGr3uakZvVfguoCzPlIJetKks58dnjzZ09RFFTuN0Trkp9w5cE33Dn+JLJ35foKtGMlf
 RjP7uGlBIawcVMWdyc7IrsaxYLzT8umzNM+oMRHbSlcXDgyi+y39OQjJqYXtkyOYcf8qkP8Q/kT
 SvKLLgDSDKvWL+gbcFRyIGyD5sgAC0FbLjYGrVuKyoYmGJJuMi/iSMFW20XXFwqqVS9eFeUGV4t
 zcUc6n7XZlQNk/im/ow==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b17b24a cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=UomxNyvIUvY7Kk8kaWEA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX0WQ82e8mSYAN
 bTuksp67SeOYQUnT4jftGsXq5GVTXBt58oz8bE/AmLOE4FyLcsms4OD4GjPMFwndaF52DdefyMo
 ZNKqbwcMnKAJ1hrg+I/33Uaq9I13I+s=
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

Read complete drm_pvr_dev_query_gpu_info input struct for
drm_pvr_dev_query IOCTL dev_query to allow validation of padding field.

Fixes: f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware loading")
Signed-off-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_drv.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/imagination/pvr_drv.h b/drivers/gpu/drm/imagination/pvr_drv.h
index 4e058a6fdd5c..d28301bf8a9d 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.h
+++ b/drivers/gpu/drm/imagination/pvr_drv.h
@@ -61,7 +61,7 @@ int pvr_set_uobj_array(const struct drm_pvr_obj_array *out, u32 min_stride, u32
 #define PVR_UOBJ_MIN_SIZE(_obj_name) _Generic(_obj_name \
 	PVR_UOBJ_DECL(struct drm_pvr_job, hwrt) \
 	PVR_UOBJ_DECL(struct drm_pvr_sync_op, value) \
-	PVR_UOBJ_DECL(struct drm_pvr_dev_query_gpu_info, num_phantoms) \
+	PVR_UOBJ_DECL(struct drm_pvr_dev_query_gpu_info, _padding_c) \
 	PVR_UOBJ_DECL(struct drm_pvr_dev_query_runtime_info, cdm_max_local_mem_size_regs) \
 	PVR_UOBJ_DECL(struct drm_pvr_dev_query_quirks, _padding_c) \
 	PVR_UOBJ_DECL(struct drm_pvr_dev_query_enhancements, _padding_c) \

-- 
2.43.0

