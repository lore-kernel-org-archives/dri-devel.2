Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320C5606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IkCwig/N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIN+RX6j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3850610E708;
	Thu, 24 Dec 2026 23:31:57 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B81310EB4D
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:42 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOKkT8o2795426
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=; b=IkCwig/N/IkkYWvF
 DLAXl/nHTc1KAtjYKOdDoH+z3aXNxokqS6nV9bAXpEk4xCca44YnQK2jwFi3wVY7
 PfMXBTmogoE/9dF5m63Rje4y50QvbnLPfLLUhJgNJeA9IFj5C/V8GHmNpn1J8R9f
 61QjtPxO+u3ZJXFtZ3KQFC6k3hf6DWgW9hwpfNWJMoV8T0oY5xoyaZgYQgbLd6en
 m8KxVYy60yHYPC7myUe85oSGLpHmKFXmFoCWRz+V7P5n1XV6TLH4dYHDHJT06WAn
 MUgPn4i+k4FmSSJdBBsFoXWP26++T7c5kuBU6TqL0rqikxLW5JcaNorxPlho1HVp
 0koJog==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js2789sjm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:41 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9541f7a9888so446584885a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 15:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798155101; x=1798759901;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
 b=jIN+RX6jxcOUqx5cvAgmFAl+gKkSF0guNzt+yFKKxQChROy5s/YIFYrs9xSXT5JZbl
 +u7/HceoALf8pjeg8tDdd4xuCAMqZc2XHihjnrs5fDkumh0MxX+ss2viqIl1iAXtcGkV
 CvL0JfeqAp7Pn2oZPRH6D/0qlTYwkfSdk8GvI5oCji301TDYPjBC6YI0A44uLTQigjxK
 WBbZOoUg9Ff36ILvB+FdqHHYJ+GT1SA/KWJpnX3Qs55rG61umpFX2OJHBIOG2IhwWVAw
 wRUWNMuyuZNuioFASXoMMIxFX5/ta47frFs5gAXXIoxCZ7mS8GrnpmL0fJwPCA5Y9VlD
 EVkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798155101; x=1798759901;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
 b=I+KpJ6S3IGqoUnVI2nLRnnC3smtP9uTLRWnU2djG4xg5Fm5sB9QiaObyNEgRm8dM17
 QT5d6B8n4Oy61uwIXxZ2xjV3eMpwVwrcq7xB1AuBVT83dhaE1AofKUhOjQ/MLMq3K2EC
 1wJytYDVSt7XMo6hacNpf9Yud3WkcaB7RJRgo/04NQCCP/lDgJoxuUoJx4Zj2ynipkZV
 L9D2aMbq0UcT8kBZlGAMTJfXAXLTqg2UdDoq3nZzAbFasz6y2K0VBG8Ms3Qs20H7hDzZ
 D4E8u2nNcQIIQuYKZ6vr+Qw5FevVcAnmonYD4Da13x54RVYkuPDng7pPLi2b+PIZ0Cmf
 I+Yw==
X-Forwarded-Encrypted: i=1;
 AL+hErFktOCp7dj9Ix1yxoIFdt1XJZu7vztCFDZ0IqgoUPIw/Prl6s4ATyt8WiTJFPaG3sxY/boKSx1+Lho=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHMOn7ZyaDl2vg4rPiuy36sdmD6IaFPG4muiwiHFxjbiMo8eSc6
 /3uAS3Yt1S5cAMkOEo4bNqYFmBotgqbn2SVEiVVPQf8TaTf8Z764ixi6/E2D95ZV5xwv1jQ1u8X
 s58MD2eZuXy3Bebuot7mv1pjJpq83YQ8V5FQAEZHhT1oooa1EucP9QdKEyK8iAszzu755u5bHoJ
 YjH6Y=
X-Gm-Gg: AZFdTZeKNGivF1KFMQF7epvXsyOARy81K6UdF2Z+43SqP2qfi4P5VLJY0L79rWJ4+dA
 +UAzP1cXJM9xd+juAvTsz0shHUCQj3Pxo8AV1QpWhV8IjG/yURfF4J/a28Ndc6abWfHn5NDxPxK
 l+pK90uP8QN8ufTRUfz82X6DyWUva3p5RrrB8A7CI6EorapArAbknh5G1N0RfL0od7GnONt2ZI1
 +3ojrSgr/rLHXDz9hYWl4yNY+MT9yGwGOflWm9NlPTD0DuP/v/u5HkSr9tXTV+FYo/u1v2BXpOe
 /pW7bqTS4Dz4/zCMJmpW0TV7EO2wl0CO88KZzjcyFvaqYioVM0yH/a+6J5Uhf91yEu64G352GsV
 QXLjlQXcE5M6dclC5ouvPyI+BxTKPzWulpRybqX2tBgII/oEtzwJa1W31l7uZ8VVi9lLYp8schU
 WIDRBSRQOsK5eibLMPLsZrLQAILfQYr/miZ5oPGPhB0iFw3nWRofAsqT7uevBBFK7jvjuFNt9l
X-Received: by 2002:a05:620a:4610:b0:953:ed3c:5479 with SMTP id
 af79cd13be357-95629a30f61mr2018652985a.5.1798155100817; 
 Thu, 24 Dec 2026 15:31:40 -0800 (PST)
X-Received: by 2002:a05:620a:4610:b0:953:ed3c:5479 with SMTP id
 af79cd13be357-95629a30f61mr2018649185a.5.1798155100345; 
 Thu, 24 Dec 2026 15:31:40 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 15:31:38 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:07 +0200
Subject: [PATCH v3 4/6] iommu/msm: tie the page table lifetime to the
 domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-fix-qcom-smmu-v3-4-66f5809aaf3d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2973;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ihF2plhr26lkSAQ+EhNSu6kELoeSrk8sidzjN3eFg20=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatEsT4hXiwatEgCpq5GIrItVEtErBoEbjThf
 S5zc3qTt2OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRAAKCRCLPIo+Aiko
 1UcjB/4gV28TicSIu09sqm7dHJVEy3bN7+wkic7M7DhTMxLrfSQd81zCIkCNmNC1iPT698MzGHg
 jrG4zuvCLHcqDEKFeTmM0SZ64Pfyk24ZQ8iTaWlAKWi1GQJSG0Nu4LF8Zs5HdcOyGMAwNToqfXx
 Jy4LOXnbwahMHgG1XdNk2le73lXZ1ZNC/cdI+mELbM30gt3gclb+TnYkgSsr+itU/2/3X8ySBZF
 8DtXI5mU21BoTCY7zEL3DSUrPZ8M78KBwH5j+5mL0dJ7ktS04QbeW8dnMx6lirLENnTZWPwhaO8
 bpIkJMDE5L11y+7CI6IdVGrcviKgowjc5NK2W0+cBEeewajN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXzlvdv/Ju94a/
 WqUMPKl9MGOKFzvknSNEMYPT69CD5KahycCgdFwKNQO4uR+NfpXKaoULMR++s5vleTtQXB4kS74
 B/kkOn8QcRdTVr/7GvaZYHfSJY+EZEWlVFSC8xNASei+Br1h61TjzQmVCjqLxVqoE0TuIxMr+20
 5gH3JqRDi+zsXmrhsoY4Qc+cxXNT+rS7lTxdkMO73x5yu40DjzQ3+rUZhvhsuZQlRuRLsr6YiAF
 hkBpiSOPKDIlPdGt6PNWLPVYcRC2Kyh/VhI9VVaVvBA9nMY+pkWJmvIN8SY6tOqswuvFGaJBtOw
 4WQZ23+cfAH+DJJ4RsuSCgElhsu0X6zw1sDpTsM1IyKIntWKYd88kd+Q24Z7GgTI25tQGcqgGjU
 InvTdmQpkuHeMtQVpbJ4P6jr5DE5gJEV2SXnVJcJcLwSBi8Rhs3DjlXLQAEb/8b6D69dazhOpA2
 gceEf3DDKrkBQFsliEw==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2dab5d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=AT4KFUPcHIxQAe9--scA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX1IP+cvt5Bx84
 g670S5UciyGRuceY07PeJsEmc/+nnFdKbSx1RS+wYNd+Hyjf/gRwJTmW0T654Jl5aZ+SzeVR71R
 9FAdRQES1YvnvBaAx+LCJJJLV1cCm90=
X-Proofpoint-ORIG-GUID: i2Ibk1LEf1smkJ-Vc4nFZnn9B_OdsN9S
X-Proofpoint-GUID: i2Ibk1LEf1smkJ-Vc4nFZnn9B_OdsN9S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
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

The page tables are owned by the domain, but they are allocated and
released as if they belonged to an attachment: msm_iommu_attach_dev()
calls msm_iommu_domain_config() on every attach, the identity attach
frees the tables when a device detaches, and msm_iommu_domain_free()
frees the struct msm_priv without touching them.

Every path that does not run exactly one attach followed by exactly one
detach therefore misbehaves. A second device attached to the same domain
re-runs alloc_io_pgtable_ops() and overwrites priv->iop, leaking the
tables the first device is still translating through, and re-initialises
priv->pgtlock while map/unmap may be holding it. A domain that is freed
without having been detached, which is what happens when a device is
moved straight to another domain, leaks its tables outright. An attach
that fails after msm_iommu_domain_config() has succeeded returns without
unwinding it, and the tables stay allocated with the domain never
recording them as programmed anywhere.

Allocate the tables on the first attach only, and free them when the
domain itself is freed rather than when a device detaches. Detaching one
device now leaves the domain usable by the devices still attached to it,
and the failed-attach and never-detached cases are covered by the free
in msm_iommu_domain_free().

Fixes: c9220fbd7741 ("iommu/msm: use generic ARMV7S short descriptor pagetable ops")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index ece7b2d4913e..31eae65abdbf 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -327,11 +327,12 @@ static struct iommu_domain *msm_iommu_domain_alloc_paging(struct device *dev)
 
 static void msm_iommu_domain_free(struct iommu_domain *domain)
 {
-	struct msm_priv *priv;
+	struct msm_priv *priv = to_msm_priv(domain);
 	unsigned long flags;
 
+	free_io_pgtable_ops(priv->iop);
+
 	spin_lock_irqsave(&msm_iommu_lock, flags);
-	priv = to_msm_priv(domain);
 	kfree(priv);
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 }
@@ -413,9 +414,11 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 	if (!iommu)
 		return -ENODEV;
 
-	ret = msm_iommu_domain_config(priv, iommu);
-	if (ret)
-		return ret;
+	if (!priv->iop) {
+		ret = msm_iommu_domain_config(priv, iommu);
+		if (ret)
+			return ret;
+	}
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
@@ -466,7 +469,6 @@ static int msm_iommu_identity_attach(struct iommu_domain *identity_domain,
 		return 0;
 
 	priv = to_msm_priv(old);
-	free_io_pgtable_ops(priv->iop);
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &priv->list_attached, dom_node) {

-- 
2.47.3

