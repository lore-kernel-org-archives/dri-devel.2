Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2AC606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idX8oFrx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNidrXmA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D032112601;
	Wed,  9 Dec 2026 19:26:40 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF9331125FD
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 19:26:28 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9JKUF71658501
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 19:26:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=J9zelvfkRzW
 Dv38uYA7r4ylfWsriF8ohaU82kQQxNhM=; b=idX8oFrxtP+tRdNiZW0Q8n7gh9a
 Qldf/jWlTY5C2soimiW739BlXQlabxOhcIDe1Z5V34J7l1UNwgxWCvnYj6qWGq0l
 7vAUI2LAqV9qgW8CWU8cilXHAIEFdpoxKpUulcNrkj83FSogooMIy1lkTd2RJZu8
 hsksGD3xfnYsL72/PpA/NQ+mCuey8ccpgrM8peUnJVn0BfDZtqvbgl0N6ebTitSs
 HmOqOM95tggpvrIrlo8D1HV9bsOGIMgY3BhMTI2C1EgTS+HDYeluqyg/mAWiEsKV
 Ha28X/Wq2vF8X5FK5Tpl62i4mKL1eESJtvZmGMg3wT788nlCRMYiQrRtVbw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv9gvk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 19:26:27 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b40b011aa4so610751a91.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 11:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796844387; x=1797449187;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J9zelvfkRzWDv38uYA7r4ylfWsriF8ohaU82kQQxNhM=;
 b=dNidrXmAnIZJgUlBIau+zfFpOG3ffYa10VU0NZ0+r3DBVTnwFZPEmFgJiN2XvXVKjQ
 FmwbWPPttamAdW1tEPEvTz2nh359BYPYMAehZYyR0TaSqtA74dzJV4KFBJYHFLCEwgkc
 20FHYz4z8/dkNhTDP7V0l3PZ0cp4GPbrhAdStjHBQlcfTTxMKhnI2l8PdV7zOcLBly1q
 70K/jXeKrtYtjEqzBTcK6IFSj0lNha3SD2D6IDEn4VOcf+tnTdB3nlWmQ6DWKnkC/Sq6
 QF8PJrnJ1DuX+OoX3oMjKb1y9eSnakoZLrCVFmRA2uRq49TdfAEzlAZI4wkGIbfRmfjl
 ntVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796844387; x=1797449187;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J9zelvfkRzWDv38uYA7r4ylfWsriF8ohaU82kQQxNhM=;
 b=r7opRYbLea/hil6Dozj4qTErze04aOH6hl+jaC1M5gm1ICS9Tq44CcqStzXwkFD9My
 hU9gIHdJgljveeV+5IXEExTG+KdMgnAgPAkQY2idcl8ei7TujTtC8uouWa2bMg7MBbQD
 5irkdS37+KSe95bLP9/JU0+SH3oc5TvbBgmleQC1cvUcPLlAqOzpA36Y8y2k639RxRer
 RjYYu0dFrpX2CihWj9J9eyUdPOR4Azq635m5khwj+RhZkZrWEZRs9jYeqX9/fuCGA/AZ
 c6D5UaF2fUd5i2W9Ur7OQ1affK5YD8BZNMfMVDgRiKiNdAcXamy/D1G+BR30xHH5xAni
 Hq5A==
X-Forwarded-Encrypted: i=1;
 AL+hErHfehMC5/s2xEXlR5ouVU5PUJWBNL5rY6UlvZrO6lQz9RmMT5st2Btz3e/xRt9dHKXtS7bGLko8M2E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhaKyKcJ1scsuWuBxQKnZ1T6a34/F+QS8jxPvBvEMcJZ57JKab
 H6iNrXKaMZvV65lQRGD5YeatGXj9JpJSQP1X0n5hSKAUMQFObjz/kNpoks7zXKW1jjEmegw4i3G
 0sQD6Ns33/ZXLR2x4W7JPcXYo0kCNiwZGiAa6rbgFwk3GUiP1cu1/UohE/tcQV1Mvx1DWe8s=
X-Gm-Gg: AZFdTZdrMmHaqT48+ZCpW6FTjDkkJqG9LMlLuDyn/7/hB0dOSTHapkMPpJsrA9qvrjR
 TiUVM6zU4lu7CkhYu8qmVU9B16ubGN/KknnMAsZ87Hlv8nwDZB9BeeYQAG9J9yAkbtwIl2lOvH/
 KPXXcbfve4EVmY7dwF0GxTpdwTQIFew+H5tKaqAt6Y+0ooPOLfdH7yeuPwaeXa5rwV8ZG4M8rsw
 g/om1Gzmh7p6LJxaMhnK73TMqyfPkmmJLRhY6JrmhnG7QjP3F2whp2QforHq16wN7v7KqL8KJEX
 SP9eA/ojzz02wXTUdJl/x8ZE6CRJgo/fDrHaDc7aVyEII2V7KPSM252mB57kfQCfxDDHcAuy75m
 WUxQP56wdHJSoN1+zhXDs9VqBT4SbYe9+W3Y6iCmUAu/7ytO+wWxj4IGlhglE4Zq4P4MrI6z2v/
 cZ
X-Received: by 2002:a17:90b:4a8b:b0:3ac:adce:60be with SMTP id
 98e67ed59e1d1-3b86f361753mr4188154a91.21.1796844386553; 
 Wed, 09 Dec 2026 11:26:26 -0800 (PST)
X-Received: by 2002:a17:90b:4a8b:b0:3ac:adce:60be with SMTP id
 98e67ed59e1d1-3b86f361753mr4188116a91.21.1796844386024; 
 Wed, 09 Dec 2026 11:26:26 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.26.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 11:26:25 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 "Bryan O'Donoghue" <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v4 8/9] soc: qcom: mdt_loader: remove qcom_mdt_load()
Date: Thu, 10 Dec 2026 00:54:50 +0530
Message-ID: <20261209192451.2978605-9-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXxZV71M9G7kPe
 IbwBdIQgg3Up9rGJ82dpGNXSb8eGb2Byl4Zt8W7PGKeo6nrgWQUABIy7v5RWnqSKwZSFDcImJ+h
 UDoB+N9EqL1fs2/bzUkqBlnZLoDRia0=
X-Proofpoint-ORIG-GUID: A1iUDQhfSO75M5UoNATLmVoF4fQFPUpf
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19ab63 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=GTbpKQ6npsRNubDcNtEA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: A1iUDQhfSO75M5UoNATLmVoF4fQFPUpf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX7Bb6HGRQP6SR
 IHpduG+Vuxyw789EwITRh+fsrJhthYbSLBt+EE29gwwMu8cX8GEAUlPwBLpsz0TTSitFBlDXaoI
 RIEOPwR6bMZ6RUbL41CW2Fk+lX9ywqi/1MDjz691h4eZN6m7iISZ5mwNQvIVYBCXGGWpLUEqlxR
 6mQQEoTtpTeug6npK599l2PJmrw7Zkm4iSgFbYLMLUzcBgtECv2MQifJT4vejdVHjciYb/3II2V
 V+WgUe26kRBiGvILI1A12cIhjwB9BIj1Yvs5qAzptZYKnyp7IMVbS18fmN/mED2Jw119ZiO0G5/
 1neYVyOX6CcvHdCWcETWm6TGxum9dNRwBhbHyJoMf96kd8zJHT47QfwYs/Whb9JUBNCaysSsTMZ
 +maHPwihibBuJ0NH7NfNBjIsZR1lLOJUDByqMReUY43efy+piZAGRRBgH36eE+b1EHrS72yYRWN
 3pIxOdRjWZPxRwLGrNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073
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

All callers have been migrated to qcom_mdt_pas_load(), which takes an
explicit qcom_pas_context instead of a raw pas_id and delegates memory
setup to the context.  Remove the now-unused qcom_mdt_load() wrapper
along with its EXPORT_SYMBOL_GPL and header declaration.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/soc/qcom/mdt_loader.c       | 59 ++++++++++-------------------
 include/linux/soc/qcom/mdt_loader.h | 12 ------
 2 files changed, 19 insertions(+), 52 deletions(-)

diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
index c6ec67e1da09..fd638833b17e 100644
--- a/drivers/soc/qcom/mdt_loader.c
+++ b/drivers/soc/qcom/mdt_loader.c
@@ -329,7 +329,8 @@ static bool qcom_mdt_bins_are_split(const struct firmware *fw)
  * @dev:	device handle to associate resources with
  * @fw:		firmware object for the mdt file
  * @fw_name:	name of the firmware, for construction of segment file names
- * @mem_region:	allocated memory region to load firmware into
+ * @mem_region:	virtual address of the memory region to load firmware into,
+ *		or NULL to have the region mapped internally with ioremap_wc()
  * @mem_phys:	physical address of allocated memory region
  * @mem_size:	size of the allocated memory region
  * @reloc_base:	adjusted physical address after relocation
@@ -344,6 +345,7 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	const struct elf32_phdr *phdrs;
 	const struct elf32_phdr *phdr;
 	const struct elf32_hdr *ehdr;
+	void __iomem *mapped = NULL;
 	phys_addr_t mem_reloc;
 	phys_addr_t min_addr = PHYS_ADDR_MAX;
 	ssize_t offset;
@@ -353,12 +355,22 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	int ret = 0;
 	int i;
 
-	if (!fw || !mem_region || !mem_phys || !mem_size)
+	if (!fw || !mem_phys || !mem_size)
 		return -EINVAL;
 
 	if (!mdt_header_valid(fw))
 		return -EINVAL;
 
+	if (!mem_region) {
+		mapped = ioremap_wc(mem_phys, mem_size);
+		if (!mapped) {
+			dev_err(dev, "unable to map memory region: %pa+%zx\n",
+				&mem_phys, mem_size);
+			return -ENOMEM;
+		}
+		mem_region = (__force void *)mapped;
+	}
+
 	is_split = qcom_mdt_bins_are_split(fw);
 	ehdr = (struct elf32_hdr *)fw->data;
 	phdrs = (struct elf32_phdr *)(fw->data + ehdr->e_phoff);
@@ -437,39 +449,13 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	if (reloc_base)
 		*reloc_base = mem_reloc;
 
+	if (mapped)
+		iounmap(mapped);
+
 	return ret;
 }
 EXPORT_SYMBOL_GPL(qcom_mdt_load_no_init);
 
-/**
- * qcom_mdt_load() - load the firmware which header is loaded as fw
- * @dev:	device handle to associate resources with
- * @fw:		firmware object for the mdt file
- * @fw_name:	name of the firmware, for construction of segment file names
- * @pas_id:	PAS identifier
- * @mem_region:	allocated memory region to load firmware into
- * @mem_phys:	physical address of allocated memory region
- * @mem_size:	size of the allocated memory region
- * @reloc_base:	adjusted physical address after relocation
- *
- * Returns 0 on success, negative errno otherwise.
- */
-int qcom_mdt_load(struct device *dev, const struct firmware *fw,
-		  const char *fw_name, int pas_id, void *mem_region,
-		  phys_addr_t mem_phys, size_t mem_size,
-		  phys_addr_t *reloc_base)
-{
-	int ret;
-
-	ret = __qcom_mdt_pas_init(dev, fw, fw_name, pas_id, mem_phys, NULL);
-	if (ret)
-		return ret;
-
-	return qcom_mdt_load_no_init(dev, fw, fw_name, mem_region, mem_phys,
-				     mem_size, reloc_base);
-}
-EXPORT_SYMBOL_GPL(qcom_mdt_load);
-
 /**
  * qcom_mdt_pas_load - Loads and authenticates the metadata of the firmware
  * (typically contained in the .mdt file), followed by loading the actual
@@ -489,21 +475,14 @@ EXPORT_SYMBOL_GPL(qcom_mdt_load);
 int qcom_mdt_pas_load(struct qcom_pas_context *ctx, const struct firmware *fw,
 		      const char *firmware, phys_addr_t *reloc_base)
 {
-	void __iomem *mem_region;
 	int ret;
 
 	ret = __qcom_mdt_pas_init(ctx->dev, fw, firmware, ctx->pas_id, ctx->mem_phys, ctx);
 	if (ret)
 		return ret;
 
-	mem_region = qcom_pas_ctx_map(ctx);
-	if (!mem_region)
-		return -ENOMEM;
-
-	ret = qcom_mdt_load_no_init(ctx->dev, fw, firmware, (__force void *)mem_region,
-				    ctx->mem_phys, ctx->mem_size, reloc_base);
-	iounmap(mem_region);
-	return ret;
+	return qcom_mdt_load_no_init(ctx->dev, fw, firmware, NULL,
+				     ctx->mem_phys, ctx->mem_size, reloc_base);
 }
 EXPORT_SYMBOL_GPL(qcom_mdt_pas_load);
 
diff --git a/include/linux/soc/qcom/mdt_loader.h b/include/linux/soc/qcom/mdt_loader.h
index 74886f772d46..f49de7b388bc 100644
--- a/include/linux/soc/qcom/mdt_loader.h
+++ b/include/linux/soc/qcom/mdt_loader.h
@@ -15,10 +15,6 @@ struct qcom_pas_context;
 #if IS_ENABLED(CONFIG_QCOM_MDT_LOADER)
 
 ssize_t qcom_mdt_get_size(const struct firmware *fw);
-int qcom_mdt_load(struct device *dev, const struct firmware *fw,
-		  const char *fw_name, int pas_id, void *mem_region,
-		  phys_addr_t mem_phys, size_t mem_size,
-		  phys_addr_t *reloc_base);
 
 int qcom_mdt_pas_load(struct qcom_pas_context *ctx, const struct firmware *fw,
 		      const char *firmware, phys_addr_t *reloc_base);
@@ -37,14 +33,6 @@ static inline ssize_t qcom_mdt_get_size(const struct firmware *fw)
 	return -ENODEV;
 }
 
-static inline int qcom_mdt_load(struct device *dev, const struct firmware *fw,
-				const char *fw_name, int pas_id,
-				void *mem_region, phys_addr_t mem_phys,
-				size_t mem_size, phys_addr_t *reloc_base)
-{
-	return -ENODEV;
-}
-
 static inline int qcom_mdt_pas_load(struct qcom_pas_context *ctx,
 				    const struct firmware *fw, const char *firmware,
 				    phys_addr_t *reloc_base)
-- 
2.56.1

