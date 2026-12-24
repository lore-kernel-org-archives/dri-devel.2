Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4A9606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BB1vHj1d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MxXQTkHW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D58E10EBD5;
	Thu, 24 Dec 2026 23:31:57 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FF5D10EC03
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:44 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOKlRQB1535133
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=; b=BB1vHj1dk0OZvxHx
 DOg457qaDPpHaryngoxTm7QykLXulJ9RzGH70dhPBL2UWrh1RN2lgpexIH4iEX+p
 1E1oly8XAZEKW/dpoRRCVriTpC9G+S2UtTulVfElWXZtG5LyBrS7QufyRqCN2QKP
 1sgDsXnlwimKmhXEAf1s00vyvp5WSGl11LhnXypR9m8SJdhtp0zplqluI22dms1G
 QhKmgqduXbwDroQiIP36J0qqNt7mbF9W5CQAVTgcNJsppAD8g5irPTRbfUcnXlxp
 7iR70bjDLIIUvJphNouJxeX8AZaiWG2aJq5wTUtnf/l0HdKaDYhL3wt4VdOld5O/
 fTgBsQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g00cm5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so623045885a.2
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 15:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798155102; x=1798759902;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=;
 b=MxXQTkHWW6jV2bnAqi8gNQeR4vn/oeuVvHS3Zuv01LP7WNFGCpMI9YD9PC15bW44cn
 Uvzi/fUt5mSKtY0s2iAhnFaaqb51Fepiq2KtFh5WIjzO5HQyAWT5aokDZD5y4JdnzQ5h
 xX7hg1hzjDI/tUYnNG0+QaGCXd5B4hXjLrXB3La6xJdGGA6PQXTdMQD4uXbcyn5r7qlj
 LeoqzZMpQYkRu0u4HUcTCxN5yKhh9slfRA9yZqfDmLdflBMzDE5pfiB2r0/HbrGzOcnd
 1gSQOgHl3D49qutSX0iKqmQtrkzD87B3GU3rUa6JwcL4x1KZHqbKXkXfRP7uUi1j7ptF
 sbbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798155102; x=1798759902;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qYCTd2pOgspHkLBiTQhG+fuis1nulAcSPH4jsldHVnA=;
 b=1IE3Q1/hsIl4l89LofXHxkvIreR2xy09RshufDmxQcb0A9dC9VfoykXRddMfaaV8Eo
 5ZAeDDmJD1s+00MAyF/XNb8bVt7drH9HzPFcO6WrjzGyU4IPj4ETK8ERXAgUGnYOCpFg
 ueq9IQHiXhpAoaiPElYApZvSIlkWSvDieYaZe+YOT6B35z84c6kXwe03aJcxdt+NU81v
 ngOW0QFq9H12nB9CCUJ1NGWhqVdh+iqJeBmeDJzZJVAzs5Gekq/hksSDweN+eug62myl
 YW0ehjLH1CwEnaSKwmJFz+9OE0VisBomEKTVBKEGW9wQDbJGAO/UY01ybU54VxZst6wo
 iCRw==
X-Forwarded-Encrypted: i=1;
 AL+hErHWFtKqfpaIpr1nAzHyZvLTHjlHhluxU9GkJ7aKJ+Q5J7C4isGdF+nwlQTHh5zPt8cq0M7ZBtesmh8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFhTG0rOxvaPffppsmaylj6AS9cBzcpWK5XVxM+R41sT5HlJJbZ
 zvdyv+v/WZzrQhxMINsDb9MQtbqjH64k2PwhGzuyEwv2oUwPLCsU8txl9a0N9o2iPhK/Lx+KpyS
 Uc5TnSGoXZZ0PRbHgB18w0ax19YdscAKZeCdCLhp63KLWoGGJDd67TkNBrjbDebzNtbqkEKI=
X-Gm-Gg: AZFdTZesZ4eIbmX+cC3FjK8U9y4Rk7pZZdW6Fzc0e7uIYPfboI0igi7pQMWBSHVJhTi
 XyJZ1YaAYKoC1oVSgGFnHiHLW4VG72vB91TrbT2Qy8+thTGSm9uynah8Y8epoWPd2JYeR3oDj2G
 mrDgoeKqFXgBAIKQQhLEEu9LVA03Uxr8/wocVetJlxP1ON1p4+DOA4FyeMVf0v97gIaY+P7XJ5X
 ASbTN1qaSFuQMKXndUn5OTrxtuIKZOuqEVBAPiW5HEsAePxqDOgvtcXT4DvfTuce3rnaX+vt71f
 nrWZRrXYgvwqdLOn1z4Oa3xva1eIcsTNE/38bcAiHgFD149SSv9dxDDaXu32PxwbMIP+qNWcx3s
 clX4iPiWVFGQR+cpZilxQbZwhQ1+phbW1Lim4VCEmw0X7NfSvXjzakzGiqicKtNYFgbZw9MTJhG
 nCuPLtVsxzuc3rHDZI0wBX1GEI8az1m7x+LaEfTouaq75BteRaXph+BjkrXUB+WCmTP3j5uAod
X-Received: by 2002:a05:620a:31a4:b0:956:67d1:765 with SMTP id
 af79cd13be357-95667d1093amr1896402985a.42.1798155102401; 
 Thu, 24 Dec 2026 15:31:42 -0800 (PST)
X-Received: by 2002:a05:620a:31a4:b0:956:67d1:765 with SMTP id
 af79cd13be357-95667d1093amr1896399785a.42.1798155101918; 
 Thu, 24 Dec 2026 15:31:41 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 15:31:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:08 +0200
Subject: [PATCH v3 5/6] iommu/msm: unwind the attach path when programming
 a context fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-fix-qcom-smmu-v3-5-66f5809aaf3d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2651;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=TClyWOgi04yrZJMghYFuuoZ5mDuecEgnYUszM+k1bWs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatFsiMHm4dl0kGFC83/ZDy4w+vhXzNNRAtRx
 P4P13i1FaSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRQAKCRCLPIo+Aiko
 1WhWCACN4MMB4TDj1U2pXcuojLEb+wGTnKPEQpbKQP6hU4rUcov3upnZm44if9WW8YqIdxBBjY8
 MyHV8267L9iRXDLPyR3141CzARTbP+6PThZmNjBBTcymHOVYBKWGYJV+6fijijVFB67CQNdyCBT
 DYB0ulBYizlQsmwaTBWc1X1XIou93ZJL9OIj38Gfebg4o29rrc1tSvW1AwBGgAsktd7iQ9jG7YH
 DCohOvjdxVboR1E5Bd5G0uNeaItCq1P6FH7Jf2PMSYgZkn04jo1nbulsAlX26pQrfcsPfW+zpdR
 RPZAwdpacZdiw/P+Xa9JwAJaSGbWgpTsiAoxhGBtCQKYE4P6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX8CIE87s0iLN3
 /HVlFcXMhP2NWv7zfJj7p+gpeIT4dJxrZYmfmzaTWqHpNcEGgwpYyOdapE0Uzh+812R2/s/s5XR
 uNFdkhbj/zw4TkRw2sQec7qvxFNp1H1kxjq6b6T9O6CS1j26Ec/DPEHGvgLGVZnURVCRbnZqzvZ
 z6zatvFoB4yGdAajCcX2iqcVCEoqi0L1t4hWRCRUXqVOnpNGR/cxpJgRL4RkjeWmbgRz4WfJIlS
 iYwQW9gXSm6hQYi7U7Tn0pTLY0Yer0ki9lQUphV7lVZ97P2m1IetnyknHJ8cG87vBTet17RKswC
 yFhDkpWEBmtf3I6sLB20eRndtJN2fp/2Zs2TkPJKIgMlrA7tsGPCqGGCzLpUtKwkI6gc+76Zzpl
 V3PCbregJDhqgmSC5t9Uykk3QhXX98W5zuIAKQmqfBOZj4bV6OEqEQKOvVJcwSAGz8mGFvRxV0F
 9N2S+53SZcKxZbPDkCg==
X-Proofpoint-GUID: T9ppRpOKc_kvLlaVuQ51IHwnEi7dwJKT
X-Proofpoint-ORIG-GUID: T9ppRpOKc_kvLlaVuQ51IHwnEi7dwJKT
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2dab5f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=AT4KFUPcHIxQAe9--scA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX1OPBX4xyoBbg
 /WEfc++045tLwiHiO5IT2VyNptRzjRxN3aZJ4JhWyuaBvVC1BoY4uX+vmYmhFZOv1NE1VkBQ8zb
 HvHAUTtXBqmzoIQjTsWAYQ6hwb5XI1o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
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

msm_iommu_attach_dev() enables the IOMMU's clocks before it programs a
context bank and disables them again once the context is running, but
the two failures in between jump straight to the exit label, which only
drops the spinlock. The clocks stay enabled for as long as the driver
lives, and every retried attach enables them once more.

The allocation failure leaves state behind as well: the return value of
msm_iommu_alloc_ctx() is stored in master->num before it is checked, so
a master that failed to get a context bank keeps an error code where a
bank number belongs. The next attach reads it as "domain already
attached" and returns -EEXIST forever after.

Disable the clocks on the way out, and only publish the context bank
number once it is known to be valid. Report the error the allocator
returned while at it, -ENOSPC when the IOMMU has no free context bank
left, rather than turning it into -ENODEV.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 31eae65abdbf..dce9aa5475a6 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -422,6 +422,8 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
+		int num;
+
 		master = find_master_for_dev(iommu, dev);
 		if (!master)
 			continue;
@@ -433,15 +435,15 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 		if (master->num) {
 			dev_err(dev, "domain already attached");
 			ret = -EEXIST;
-			goto fail;
+			goto fail_disable;
 		}
 
-		master->num = msm_iommu_alloc_ctx(iommu->context_map,
-						  0, iommu->ncb);
-		if (IS_ERR_VALUE(master->num)) {
-			ret = -ENODEV;
-			goto fail;
+		num = msm_iommu_alloc_ctx(iommu->context_map, 0, iommu->ncb);
+		if (num < 0) {
+			ret = num;
+			goto fail_disable;
 		}
+		master->num = num;
 
 		config_mids(iommu, master);
 		__program_context(iommu->base, master->num, priv);
@@ -449,6 +451,12 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 		list_add(&iommu->dom_node, &priv->list_attached);
 	}
 
+	spin_unlock_irqrestore(&msm_iommu_lock, flags);
+
+	return 0;
+
+fail_disable:
+	__disable_clocks(iommu);
 fail:
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 

-- 
2.47.3

