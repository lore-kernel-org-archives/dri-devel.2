Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31AF606A338
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=ucWbidUv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 336A910E9E8;
	Tue,  8 Dec 2026 07:13:12 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 806C310E9E8;
 Tue,  8 Dec 2026 07:13:05 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6B86VPNA2538751; Tue, 8 Dec 2026 07:12:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=q
 G2mB8GB7cL5ufcMa/53AEaRWzLUvmQvtpoH0vTrnb4=; b=ucWbidUvyIkf3WPS2
 KFCK0jY3hVXOzy2l/MQY31MEy+xXVGUjo7W6t9cc1vjpaWcxsWfffN2A42IYz0S4
 5vvook/ZKaCK4ZRaTqG29Fb1UaeCVeG4Fmd9nW0AwA4dKwGm2PFWvPdEj4aTg3aE
 bFG6v7G3D9sXO+2uqIALAmyW8Hqgd4RUyjUJ1O9gtDz7uua77nBtk77TYA9XREcN
 JCSRJG9dfXmXgYM4SaGZgxKnHvCjr5BGA7rE3tA6bk5s4MDUp7+2fYDrE4W2Cz4w
 f3nU80dTstI7kitsf1j8vLQRcoFVFILyTH1l2RPzIb/fMmSLh0ktzInM5EYOTa0g
 2hR0g==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffgfn6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 08 Dec 2026 07:12:55 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.158) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 07:12:51 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
Date: Tue, 8 Dec 2026 12:42:20 +0530
Subject: [PATCH v2 1/2] drm/imagination: Read complete input struct for
 runtime info query
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-dev_query_ioctl_fix-v2-1-7a878323c189@imgtec.com>
References: <20261208-dev_query_ioctl_fix-v2-0-7a878323c189@imgtec.com>
In-Reply-To: <20261208-dev_query_ioctl_fix-v2-0-7a878323c189@imgtec.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1226;
 i=brajesh.gupta@imgtec.com; h=from:subject:message-id;
 bh=appCyoj3wpLENiX2yLj+WlekaNtTEKagNIqeyVQ+K8s=;
 b=owEBbQKS/ZANAwAKAdAmd1l+AvFwAcsmYgBrF63vIkO/DYoMHbwtkjBIE+mnMAOb4FYHQTJJo
 yBIneQyROqJAjMEAAEKAB0WIQSQIkZAwD1cxcAsz3LQJndZfgLxcAUCaxet7wAKCRDQJndZfgLx
 cDCKEACkh4aQHP7gxgc94XDpz1pkwC21414DTbfly7M47FNB+veKEoYSApi7TBriIYWR1ZBnnAj
 fmd7/9tht4NQfmzZQ3W0YN4xq5lxffCeKoc3IhWG26bAHDxsIteYbp29ODaMK6MXDW7xWiXvk2W
 E5VhFoeBB4FrT8F3xVLIupASyecxjwrd81O5NLFUnx0N8xXpPCrcyr6Gl2cjp3jJ6WYXRQEZqLU
 QuO9FujrdhP7BNNgxyKhfncd18fjyktXuEIQaJ5CNUGUejZCP5huSUtmx9VaJ/F3yyOykLHldUh
 KQ1tgsuaw+wvH3SCqGIUeX1bs6MqPFND1YaE5rMkg/82YkusOgZc4Y8dYfJXHlw797sP40pByc7
 bwW+eTPAe2H0InGs/ilpQuiHpO6VexyFEXngUd1cmmckOGB+Z8XQLkWl/nnDBGPJ98PQNMIcGqP
 F+IrLTV6aXE4OPLZ8I7CKtpROqNoS+5vqqOL7uWfRhAZWocQACvRBXsmAb/tRJEaxmkB/ZzDdKm
 WqWvnwr0RAtUZwCp8yE3x7MUOqCMcw5derPNPtJnhn2UYa7qgT1HCfW4/8jJKSInowVI7gU/CHw
 +tqoKyVT7ViPcCw7be7FzflwBYio3b0M3v0k0NkqlNXf+aPmW+sgdvpykbkjBhPNYyJcO3jGsbq
 ljfD1O2BWHJkVqw==
X-Developer-Key: i=brajesh.gupta@imgtec.com; a=openpgp;
 fpr=05BAA300FD5C580EFD3F8D2F073292BAD0D39671
X-Proofpoint-GUID: 5GwkYTxKTHG6KcjTfkgOqBWQ1_C6SvoE
X-Proofpoint-ORIG-GUID: 5GwkYTxKTHG6KcjTfkgOqBWQ1_C6SvoE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXwXtFg1CkbX4P
 XfyAlt9ySlT7HtTVnKsee1QjQwh4YpUarxqLt6mVoE6uDcf5Prrr3QY+BmbogMExHKyLvysTUv0
 KAA2cWZImfrbBLKJ04EZu0ZeZR7JTFVVfI4wFyRupog+3ZnQ9/ysprLaocxmMzETWAPpwEFqmoJ
 jrkvnj3Manpr6x6zdu6994U9mWXqNM+eDlrycKvDlDVn5rdc+2YXv9/nmwYNwMCMy450hie3sp0
 Rmw9Ta1JV7NRDRSuIeRXZNz6xlFpbnYgD6ur6MwFo41o1aaeX/C8a0a8aExU8B7yKjXR2a0Gacy
 WBm/2sYSB9s0LJtwjsG0yFu+jflk49wV3QW7d8gJkx4MtIe5Irin8Plz49i1JTP6l8QeyEgXq+m
 DZ5eIqRiO5cHrKnCxPXE2M8q/t+3X4C4KrD8W8zSc0VfhYxtVjRn8Kin6uenY99mnvxzouFZTe6
 6EHgYYNXcydoX11ASpA==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b17adf7 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=x1VBDH5lXswA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=UomxNyvIUvY7Kk8kaWEA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX5IvFmFkkqEIr
 StyVtvAMnj/bHrrsTMljz6o4oDRHrUMwvca1PLriSefugEwGkGzCbAaf0DQT9Uia4l0YQgr217n
 JLR70wFM3XW+T7OLPKw/sHvo9LpZcrk=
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

Read complete drm_pvr_dev_query_runtime_info input struct for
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

