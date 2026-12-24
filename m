Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5FE606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PeyUcmFW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aPW32PM+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0F5F10E87A;
	Thu, 24 Dec 2026 23:32:11 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B32CC10EA53
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:39 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOKkRKg080078
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=; b=PeyUcmFWUtTBme1I
 xB7qNKc3XAX1eBLLrY23vXf+4kkbRA0q4ym2Rxoy6IhrQbDTfUwwDbkbU2+gCK2r
 lmOnwuuGx9+1Pj2u3ZNMJi6oJpfmehLf+0qxdtV9PpNT94J4Es8l8XwZ6OwwTd20
 +QA+NxNjHtqLxRoxdpyDIuKwaEMhhJlbIoi4nGfVz2zDawTln7gINYnqcyBdB2/8
 hNjAZkzU5Rz2Y+jH2XWKxMZCiLDysC79KAlrQqDU4iC/XCkw5/Q6ayzuzKhrQra3
 sg3/zKeQwg7l9SyHh04jcEAW52cs5O56V+VZLNCnPe71HZMgqD7t/K8PmVkyq/8S
 Wh2fEQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw73y6p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:38 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f32050e72so478470985a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 15:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798155098; x=1798759898;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=;
 b=aPW32PM+m+fjPqgWXEtfxUOpSg/WOO/aU6mMusA7kp9ENyICMF3fn+KjhX9b4WoLLk
 tm09viZu+YbGdwkmi62/m44ULNAeY6FWSP4A7ysV1Vv/2z9qBQwTCcmN7XYN+99nJaX3
 KSxLvptGzrHKJZPmIn8d7StClkWiYOg+kQwDAXS40OeFMB8ZxjXKvxPyjAqGcQ2oy0/c
 VwvWtVLwTWO44sV5e/YLObLfw6y88o1rT/QsXQ3nEHrz2ky8qNqZgQluM7d7MsRA4ouu
 5ri3WcJbi7HWKth+nM3Ili43Gj2szf/MIGav8nAIb2l+pwGbRyjUTfQNXooDkk8ZB/cU
 WifA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798155098; x=1798759898;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Zi9aQ+3L1EcTkRlCJG4QDQVhlVW9O1bsMAde57FYvDc=;
 b=Zd7Dl2J6PTJGxPTePiX6NXa5RuIJalKQl0cIMOVQ33ujmmVd/Dggn5kYN2+IgtxJyC
 fN8rqKocBzhppQOf2nQUu9KVB1vdesFGJB/8FmzzDSXollxfBiNHEAvpEbiZcYNRbGrW
 VVV1eUQjZ5xYrqitseBkivUp9q1HLqsA+pYOAiQ5QY+iw+MowqVd0P+M4YqZKGzBTGJE
 tcUTkgccWlerMz3IaOW5+Rp4eVI+igozlXIPGTG3M/GLTHwgLMG4yBwz6USiJ/cFZXcJ
 N5U8xUYMOvW82WvNuXjdEIeuQiWw7ziVXgvOygn+woVr7SjnilQNOaxYEJER2A0BCLHL
 kwYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHzgqqux7rIBif84Je+jSW5mRldtzSzYm3QYfrQSvsc4fObZQbbsFBBxPemCCUv81+UG1bHfMK0wbg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGSjSAadtSfNKdcBzqhEp62pMlII7iQ+0HJ2gwcLA7F4VqByott
 Np6ahyKVVzK8hYVy1ocwNvX+CT8d/JeJJRbGI+UzFW4CcsxwKxCrf4xEoLk5jFLNq7a6ahWQNye
 jJXW6WEbnnE76sLorpcl1kCnGxBtEOZLXcYZIOfe3MQR0NNCnxt8jPlybFj9LFi/sEligFcs=
X-Gm-Gg: AZFdTZdG2vt2FS+wDOaekbNC4PfL1gVxOG4LUC4LsGaKYh0kdCqw50IAmKEaNOdWPfz
 7Rkf0cQ86ai+5GgGJd68llznp26eXbSAseF4eDfclvgVoYIFSbMBIHa63qMGtGBzN05dPrT/tc1
 3Ia7H+ev3UTK+R6bfsIpDhdLRwD/8P2GTH8ie8IEjP7CYott+ahLwkOQdJiYwWLilwIO1E3jm0Y
 TaJyh/c8Q/q3J0EwyaNEX5RVDoukQSwIoivTxZDXFs2V+HHTewAh4zGiu145I5V1agJupAjD6Yv
 tg5NJw7hEE8+NbcC1lRLkFSTrLjqAy/YfGKXULTpHWmSqtHwMtvcoSc38Vrwy28wllIqtzqhb7Q
 XDdpb7PjHI50aZIUqQaTebG/eoygBhxM3I2KvxHAAI7o5tg+NO4pS51O6V3BUKv0TpW5S4H4dUg
 giCRPXYmNCwLqiQXEYbff1zlaeCUvEiLIZzgCXvWpxi0po7LYrJ7LBkAOLcT4eRygg/sy3cR5/
X-Received: by 2002:a05:620a:4449:b0:953:422f:871b with SMTP id
 af79cd13be357-9562ba37f46mr1886661185a.30.1798155098093; 
 Thu, 24 Dec 2026 15:31:38 -0800 (PST)
X-Received: by 2002:a05:620a:4449:b0:953:422f:871b with SMTP id
 af79cd13be357-9562ba37f46mr1886656285a.30.1798155097612; 
 Thu, 24 Dec 2026 15:31:37 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 15:31:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:06 +0200
Subject: [PATCH v3 3/6] iommu/msm: use the IOMMU device for page table
 allocation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-fix-qcom-smmu-v3-3-66f5809aaf3d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=VIS0R0EW2yb+wykcUg7sRv+J/G3XK9Z4kKONfF58Wg8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatDL0i8rD8u7pDtaDRYVqRLQSGDV1INviEBZ
 2+a7MjCLiCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rQwAKCRCLPIo+Aiko
 1fpqB/9Q+5eokMJ111qipHmjh3yj5Ja5BbuNV2FNPlVGueB/NhwbWePCpyjqdmOiTLcAbRphD9x
 /qkDlLAletYpKxTvLDj4nusvWXHOQnd4vdmpOUXTFlSmIkx6ys+9HpqQkWiuFXBrJcuKc444HKW
 5yp+0vlbIKEiHpqwyjwJvoHN2jz9i52Unkc+odPcrm5cubc7ssHSkJHo4KZqcle7cZ6SVpCLpEk
 ayUSqR9SR/CyxxTUgLV0BOLa0iWjWZCVzSNZU1v/G/41ByE4IFgPyjfH4I7pcpsd2Oq1jciz55z
 dvCWdVxwKv/AdGTpUZMD4+RybGQCISQJFZ24U/xXq/LATaW5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Vc5DhQXxAjYQ67u5rs5ENFivUHq3P33K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX3X+N3s8IbQt0
 onLUtfoOfyj0gctDxqygBOC8iuKcRXuuy0PHjr+KJb2hCs0fjFPNtAF8K88/dxuCyh4IbyX0YBC
 18vJh+yPctvrft0CAfG1tH3qKZiM5Jc2GC5mI37Cu7Pq/dgDOSetpW/4tEItTQM6XMNrgPaI7xk
 sdU6ay3eXV8ix1kSsyWDj/vlekLxot3HkIxXqLyqypTHhvyiDC9Vfgd8J0eZgP006++lXzYfOM6
 TAvMrS1+9ZHLk+f5vAGMaZoyoLBLQUi4ZLduwNQXl5hBT6Um16de1gplFr0rbTHgMCW2Av8PKFQ
 Ys1+lZJhP5ZmxCzq6Kd81chawMMzASSDucxmHMyjy+o75glLw2GYGpdxzMnkdVfEqeIi1nVqcz6
 15XN0OOem1770Y7ceJHkDJFs/nr/B/x5PViaPKA38oaynbB5EdcEa0xGHNdxsGJTWeMRPRYPbuk
 LfoB1qV77iTPMVKw15Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXwe1ly+fVo3z5
 A+H7vC6OvcYnQ6KBO5usKZ7u/mcUE7sQVdXJ9/U3oyUSQFgbmP8ydYWhLrSpqCn8vsDWzwvXOrW
 L5zhnHuxYcg54RtzvavH48z+2f77/Qg=
X-Proofpoint-ORIG-GUID: Vc5DhQXxAjYQ67u5rs5ENFivUHq3P33K
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2dab5a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=qBQ8OOdg5lpXHOzljU0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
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

io_pgtable_cfg.iommu_dev is "the device representing the DMA
configuration for the page table walker": io-pgtable-arm-v7s hands it to
the DMA API to allocate and sync the tables on behalf of the IOMMU's
table walker. msm_iommu_attach_dev() instead stores the client device in
priv->dev and passes that, so every page table is allocated and synced
through the DMA configuration of the device being attached rather than
through the IOMMU's own.

That is wrong on its own terms, and on ARM32 with
CONFIG_ARM_DMA_USE_IOMMU it is fatal. The client device carries a
dma_iommu_mapping, so the tables are mapped and unmapped through the very
IOMMU they describe. The mapping happens while the device still has the
direct DMA ops installed, because arm_iommu_attach_device() only swaps in
the IOMMU-aware ops after iommu_attach_device() has returned, so
dma_handle ends up being the physical address. By the time the tables are
freed the IOMMU-aware ops are in place and treat that physical address as
an IOVA: iommu_unmap() warns "region not mapped" and __free_iova() clears
bits in an unallocated bitmap extension, dereferencing NULL:

  __bitmap_clear from arm_iommu_unmap_phys
  arm_iommu_unmap_phys from dma_unmap_phys
  dma_unmap_phys from __arm_v7s_free_table
  __arm_v7s_free_table from arm_v7s_free_pgtable
  arm_v7s_free_pgtable from msm_iommu_identity_attach
  msm_iommu_identity_attach from __iommu_attach_device
  __iommu_attach_device from iommu_detach_device
  iommu_detach_device from arm_iommu_detach_device
  arm_iommu_detach_device from arch_teardown_dma_ops
  arch_teardown_dma_ops from device_unbind_cleanup

This is reached on apq8064 (ifc6410) when the adreno GPU probe fails and
its DMA ops are torn down.

Locate the IOMMU instance before configuring the domain and pass its
struct device to io-pgtable. priv->dev has no other user, so drop it.

Fixes: c9220fbd7741 ("iommu/msm: use generic ARMV7S short descriptor pagetable ops")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 70355384616d..ece7b2d4913e 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -43,7 +43,6 @@ struct msm_priv {
 	struct iommu_domain domain;
 	struct io_pgtable_cfg	cfg;
 	struct io_pgtable_ops	*iop;
-	struct device		*dev;
 	spinlock_t		pgtlock; /* pagetable lock */
 };
 
@@ -337,7 +336,8 @@ static void msm_iommu_domain_free(struct iommu_domain *domain)
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 }
 
-static int msm_iommu_domain_config(struct msm_priv *priv)
+static int msm_iommu_domain_config(struct msm_priv *priv,
+				   struct msm_iommu_dev *iommu)
 {
 	spin_lock_init(&priv->pgtlock);
 
@@ -346,12 +346,12 @@ static int msm_iommu_domain_config(struct msm_priv *priv)
 		.ias = 32,
 		.oas = 32,
 		.tlb = &msm_iommu_flush_ops,
-		.iommu_dev = priv->dev,
+		.iommu_dev = iommu->dev,
 	};
 
 	priv->iop = alloc_io_pgtable_ops(ARM_V7S, &priv->cfg, priv);
 	if (!priv->iop) {
-		dev_err(priv->dev, "Failed to allocate pgtable\n");
+		dev_err(iommu->dev, "Failed to allocate pgtable\n");
 		return -EINVAL;
 	}
 
@@ -407,8 +407,15 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 	struct msm_priv *priv = to_msm_priv(domain);
 	struct msm_iommu_ctx_dev *master;
 
-	priv->dev = dev;
-	msm_iommu_domain_config(priv);
+	spin_lock_irqsave(&msm_iommu_lock, flags);
+	iommu = find_iommu_for_dev(dev);
+	spin_unlock_irqrestore(&msm_iommu_lock, flags);
+	if (!iommu)
+		return -ENODEV;
+
+	ret = msm_iommu_domain_config(priv, iommu);
+	if (ret)
+		return ret;
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {

-- 
2.47.3

