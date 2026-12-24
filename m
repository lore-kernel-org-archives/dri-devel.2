Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0E3606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nDzZJaYY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dvo1fyxC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27D3810EA53;
	Thu, 24 Dec 2026 23:31:51 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F23F710E708
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:35 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOKlRl42524337
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UisBZX8u6X7+hMutZqFx+bT3a3NdbZo4UFX4iPsLfXw=; b=nDzZJaYYFCW0b9Nw
 pDlWnPA6idnLvmKDtj5tj+rGztO98Qyq0vAQdyJ7RLMqwDc1ANvBonYpx15tN30z
 ey8NKFTO1RwIIiUPJZDLTAHhbG0Upbdy+9E6rIEtNzcf4HxxFMfXcxXW36kl+1b4
 k+oSggedpAau6nUOZgOrJt17DbQYnEDmgWY/2EHaenpH2eqb2tWV2NH2JexiN4li
 oD4zQHbEfE1/HHX+e2J7m+bxzVxcSipNsJS2IDOnl2lVGEQCPT1FNzeU9A5Kkyly
 l5OkL5y8zKi8Gr2xC3mD8EneUdihcOtvqrg1WX0q66KVPF1ORFaR6Bi0CWKm7JQ3
 BFDIEA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamv9hg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-95370f75e01so446737585a.3
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 15:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798155094; x=1798759894;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UisBZX8u6X7+hMutZqFx+bT3a3NdbZo4UFX4iPsLfXw=;
 b=Dvo1fyxC/ANUvnCpOClNTOZn1kqrAeBsTZSW0va8CSGWa/luT/GAEutwsS908OgpYH
 votYTtt0iaoyBqrEh0j+eeoNBmvDuIXUATyYwCmuB9vcAmaqvyPPmwNMxbSJjhTaqvGo
 cm38AhSF9CYFwx08LyBQy2r4e6CBmoegu/WF20cn3yq7RbPKGVTWfWkFelW8d7A7P/ig
 ToEwzGMWV+wOGprwx2+NfTbSHfurEFiDsc90KYYAJ69uUOSinJdA+/BkJzJKj79GrITt
 Rrmzt8MTWGelGLqcXaZR+o7ALQ2oq9SifbGuL2feR7L9LQYkBSrcSmlOgVR4/42Z5b8U
 CeHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798155094; x=1798759894;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UisBZX8u6X7+hMutZqFx+bT3a3NdbZo4UFX4iPsLfXw=;
 b=UpTKrUBp0BJOEodov2tVIbmoqSpT8ASX0V7ABRrpV2W+WN2IlCIGTN9M7j0stO6U+2
 eTYrU5reBdoRB6ZKCtE+xthQJHzgg1y1LID1IUPrV0z2Z79eJep92GlL/AugZxhNGIVw
 dozvYGDveI49Qtqzd+A/pWHMh5p2rQGzDFR9990zdnDWslHrS8X0YYhj3xXen+9F12CH
 wF36fuQfF2Y8TWqbFtSe315lxRAAXe+UEuRjUnoiTNqTlDYVWzCA8LqxEcNnVzCx78Nt
 f+PkzrfwttjdZjJASoP89Ahxk25M2pR3HUwyZHD4t60qdCI5bGdJ5jblJIr6yYW257LW
 zFrA==
X-Forwarded-Encrypted: i=1;
 AL+hErFkPN1WAZ2uV0eQ3DVhdpba9PDbYa0zymfMk28LM4e0nG/7446HU+kPavmdIbUfZjTw0oPt6v8fh2s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFMFNJttIbSozsbRBJH3PXA+uoYeqWvXBfLC3tA6fQcpf939WXg
 052BRDnfa1R2D7HA1qNoHvYW0SKO/hHgxwtSe4FOpMuNMMAGLysOD2hwL8pFB3ES3Gz652SH1/A
 eyJKlYlFlYWm9UcxQ3oEiieew2IO5XgMumfnL0nayAM1JF6ER8hKJmCfwFRJ1hgaEc4wDMSg=
X-Gm-Gg: AZFdTZdaxFXozm5ln9gKBzVSWE/uhdcuOlAg2sjoTzTWGaAcbyY430thlLtfEFP3Sif
 3asKXV6zFO6UeZZKYA7kvh103lG+4zHpHw4F7SjzMb1VDCvP1q9Rm2ztknIys3amc4Nfl/OyH7e
 EuOeogILkYDAaIO3zpZ6UpGTIxz5SXVHc8GKB3MasF8PxPYjzDkk8yRmYl6vJ1MXqJr5+p2/w1m
 o94DnxqGJdR3nKpHEsF0M33K+FHmIORMFO0rvFMLEjG6SzA2lQ0yFl42qhOSz3bNTTQn1C/hF/p
 HARoc0Cd/JqSWP4QXmHOpyT5jKV8hAiwBdrQXZuksHT3aROhj/luRpTUq99zaLfDY2Nwc4XCVVP
 aeV/UMVv5I7Vt+B3F+m5o/6HWqrgaWNOY+KbY3Aosf6eanbz7BWQ2L04dk7Mdrs1PWAUxVEn+bc
 MCTR3EU28yNQzi2laMERe2srixgsVP3Mv8A0IVIeZnz13ozpSibchePdBGu9lBaGbXepGKNd3z
X-Received: by 2002:a05:620a:f03:b0:955:e447:d277 with SMTP id
 af79cd13be357-9562e8b3c3emr1984911085a.71.1798155094194; 
 Thu, 24 Dec 2026 15:31:34 -0800 (PST)
X-Received: by 2002:a05:620a:f03:b0:955:e447:d277 with SMTP id
 af79cd13be357-9562e8b3c3emr1984904485a.71.1798155093544; 
 Thu, 24 Dec 2026 15:31:33 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 15:31:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:05 +0200
Subject: [PATCH v3 2/6] iommu/msm: track a context master per device and IOMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-fix-qcom-smmu-v3-2-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Joerg Roedel <jroedel@suse.de>,
 Sricharan Ramabadhran <quic_srichara@quicinc.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6057;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Kbn93bRKOPuGrhRPOOj12pIjsMyuMeltjsYs6Zbfmz0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatBCU6d+2wAFAh4YSXu5TSdHrtDi9oSLHIyi
 lEjgKjG3TSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rQQAKCRCLPIo+Aiko
 1aN/B/49wl5L7nCRTV21YKH0P9Bqj+/KKyxvpoAwxl6RtXfXmoxkIpQ71L6oD/kAN/tnRsckTyt
 YPK6Xis7EynkKDY1flJ9Y3M59ce+vepY7V0gacwDqe58G2sb6401Jy8WkY89Otbd3wZ/wkNiPLq
 ulpQTrzscrNr6u8WXYdkMvhHtb7R9fs5Amdkbim2kcJwmwlU4i5Sabso++oOOOXxvdF6YjaoF1z
 kJYIYo4t2VN8At+OxcKWsbaHHlBdeCUc5gX57hkiYCy7Rka8hPxwT3JUeyaLWLrHAJyIpDtvN/P
 0lp6UbXOSpyw/0QAMLH1eVPqEBLlEDycG7MYgJJjeV9VHEoZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX2g+kZ46VPiw1
 G1JQ79BYCWfzry3lqgxAa6AuFOOskLWymTqMf2XmnXQVgVpACiswqRvJi15sVSykByJBzmNP73z
 m1WVhy8LNT0OepD6g3m2qFpTWlZU0+E=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2dab57 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=NB2GtN1_7RWpjchEhWAA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: FV55A4wU5lBySX857MZTemMSVF3XguZV
X-Proofpoint-ORIG-GUID: FV55A4wU5lBySX857MZTemMSVF3XguZV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXyaxjrW9FFqls
 ymIZhoPO51Xsdycf+zBE07BMrmW4GrVi6qwQMOkbpxn4txwJZ2kaBZDMoKRNHVXqJnuUfwT1Ibj
 EFABKc8hHf4IgRez7kYHsEPcI2lxiderI4BeCYRVtJrONnEVsWhuqCZLNXp0Avf6OHQrGhfxUHf
 mrLbaLFC441jWm0cLvSAMDU205pVqavWZruxBdQ4WY3/Y8IIqagWqTvGFg81TxdExaPnF+Tl93T
 74RqpzZbYUQD64EJnWkiSdFM9xfUruxtjcMmVm6CYaSIiD53wezdcPANGAARw9+2VYo4F0NnaiN
 0w2GKdT4rUPpJkVJ1It3RvhNL/DHEkIV0Yc5tOoDx2aUftPTRtIZbVUuOJC70k52f/uRIMOAXoL
 IC8GQzGNRVcZcgqpbbi5/i1DdBR+QoJaATJiByqr4KRX7/Mbj7BWLgs6FKyeKLxaM6D6BdnLeQ+
 joCI2RcYURDWmPcHD7w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093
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

insert_iommu_master() decided whether to allocate a struct
msm_iommu_ctx_dev by testing whether the IOMMU's ctx_list was empty,
caching the result in dev_iommu_priv, then unconditionally dereferenced
the master:

	master = dev_iommu_priv_get(dev);
	if (list_empty(&(*iommu)->ctx_list)) {
		master = kzalloc_obj(...);
		...
	}
	for (sid = 0; sid < master->num_mids; sid++)

Neither key is right. A master describes one device on one IOMMU
instance: the attach and lookup paths find a device on an IOMMU by
walking that IOMMU's ctx_list for a master whose of_node matches. The
ctx_list emptiness test is per-IOMMU, and the dev_iommu_priv cache is
per-device, so the two disagree as soon as one device spans several
IOMMUs. On apq8064 the GPU uses &gfx3d and &gfx3d1 and the display
controller uses &mdp_port0 and &mdp_port1, each instance carrying the
same stream IDs.

The per-device cache also turns into a NULL dereference. When the first
of a device's IOMMUs registers, iommu_device_register() walks the bus and
drives ->of_xlate(), which links a master onto that IOMMU's ctx_list. The
device cannot finish probing because its second IOMMU is not registered
yet (-EPROBE_DEFER); that tears down dev->iommu and drops the cached
master, but the master stays linked on the first IOMMU's ctx_list. Once
the second IOMMU registers, its bus walk replays of_iommu_configure() for
all of the device's entries, so ->of_xlate() runs again for the first
IOMMU: dev_iommu_priv is NULL while ctx_list is not empty, allocation is
skipped and master->num_mids dereferences NULL:

  qcom_iommu_of_xlate from of_iommu_xlate
  of_iommu_xlate from of_iommu_configure
  of_iommu_configure from platform_dma_configure
  platform_dma_configure from __iommu_probe_device
  __iommu_probe_device from probe_iommu_group
  probe_iommu_group from bus_for_each_dev
  bus_for_each_dev from iommu_device_register
  iommu_device_register from msm_iommu_probe

The faulty guard has been there since the driver gained generic master
bindings, but it stayed dormant for years because a device's ->of_xlate()
only ran once all of its IOMMUs were present. It became reachable when
iommu_fwspec_init() started deferring per instance on the ->ready flag,
which is what lets a master be stranded on the first IOMMU and then have
->of_xlate() replayed with dev_iommu_priv already reset. Hence the two
Fixes below: the first introduced the guard, the second made it fatal.

Look the master up in the target IOMMU's ctx_list instead, allocating one
only when that IOMMU has none for the device yet. Each instance now keeps
its own master and gets programmed with the full set of stream IDs.

That replay also means a master outlives the attempt that built it, so
the stream IDs it already holds have to be dropped before the next
attempt collects them again, or every ID is seen twice and the whole set
is reported as repeated. dev_iommu_priv is now free, and it is allocated
and cleared together with dev->iommu, so use it to recognise the first
->of_xlate() of an attempt and reset the device's masters there.

Fixes: f78ebca8ff3d ("iommu/msm: Add support for generic master bindings")
Fixes: da33e87bd2bf ("iommu: Handle yet another race around registration")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 49 +++++++++++++++++++++++++++++++++++++----------
 1 file changed, 39 insertions(+), 10 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 3c5e3e4f738d..70355384616d 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -603,24 +603,51 @@ static void print_ctx_regs(void __iomem *base, int ctx)
 	       GET_SCTLR(base, ctx), GET_ACTLR(base, ctx));
 }
 
+/*
+ * ->of_xlate() is replayed from scratch every time the client device's probe
+ * is retried, so the stream IDs gathered by the previous attempt have to be
+ * dropped before the new set is collected. dev_iommu_priv lives in dev->iommu,
+ * which the IOMMU core frees whenever an attempt fails, so a NULL value marks
+ * the first ->of_xlate() call of a pass. The device itself is stored as the
+ * marker, its value is never used.
+ */
+static void start_of_xlate_pass(struct device *dev)
+{
+	struct msm_iommu_dev *iommu;
+	struct msm_iommu_ctx_dev *master;
+
+	if (dev_iommu_priv_get(dev))
+		return;
+
+	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node)
+		list_for_each_entry(master, &iommu->ctx_list, list)
+			if (master->of_node == dev->of_node)
+				master->num_mids = 0;
+
+	dev_iommu_priv_set(dev, dev);
+}
+
 static int insert_iommu_master(struct device *dev,
 				struct msm_iommu_dev **iommu,
 				const struct of_phandle_args *spec)
 {
-	struct msm_iommu_ctx_dev *master = dev_iommu_priv_get(dev);
+	struct msm_iommu_ctx_dev *master;
 	int sid;
 
-	if (list_empty(&(*iommu)->ctx_list)) {
-		master = kzalloc_obj(*master, GFP_ATOMIC);
-		if (!master) {
-			dev_err(dev, "Failed to allocate iommu_master\n");
-			return -ENOMEM;
-		}
-		master->of_node = dev->of_node;
-		list_add(&master->list, &(*iommu)->ctx_list);
-		dev_iommu_priv_set(dev, master);
+	/* A master describes one device on one IOMMU instance. */
+	list_for_each_entry(master, &(*iommu)->ctx_list, list)
+		if (master->of_node == dev->of_node)
+			goto add_sid;
+
+	master = kzalloc_obj(*master, GFP_ATOMIC);
+	if (!master) {
+		dev_err(dev, "Failed to allocate iommu_master\n");
+		return -ENOMEM;
 	}
+	master->of_node = dev->of_node;
+	list_add(&master->list, &(*iommu)->ctx_list);
 
+add_sid:
 	for (sid = 0; sid < master->num_mids; sid++)
 		if (master->mids[sid] == spec->args[0]) {
 			dev_warn(dev, "Stream ID 0x%x repeated; ignoring\n",
@@ -655,6 +682,8 @@ static int qcom_iommu_of_xlate(struct device *dev,
 		goto fail;
 	}
 
+	start_of_xlate_pass(dev);
+
 	ret = insert_iommu_master(dev, &iommu, spec);
 fail:
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);

-- 
2.47.3

