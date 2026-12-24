Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D21606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WB/8WdXd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jgvait/4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA62F10F0AF;
	Thu, 24 Dec 2026 06:01:01 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A03C10F06D
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:00:50 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5SW0g3722027
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=; b=WB/8WdXdSACfpqRu
 fe4riDzHaz12S8lnyloFWHhudl1Shm1VKV+QSdAqEA1BuQ699ZPRo3wYiWCFgvm+
 NCboWVt+3f/Fc1RQvyRL4rwzg9hF4QX88UXTtnMlR+S1m3tsiURTBurOgMNxp6Ge
 SuuUATpVm3wucSWX+uerLQ+XTwf8wUTrPMD4QEAAgzNCNRlLd4JM8IWzRZ2zfrP0
 xzy5Hl9B9RaRZsCCXV6E0YBeIgR+d2Pxefd6jR/+sjpqaOLKDq9s49wAS1S8J8R8
 /RCKij6G1BIFbg+MllAPsmId7BiKXb6ajBW/0pGFAc/qeewYqTncs8QyMFqUS6JR
 NXhe+A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbctgvm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:00:49 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b9b995a7dbso2255015a91.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 22:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798092048; x=1798696848;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
 b=Jgvait/4ss7tqTa1xscet5Oo24fOEMkT3PuG2xOCXaCWj7eaXLHZk08qCkRzLgyKf6
 6GlkJPgmodgaEY0GX2itwKwb3LqrPpdSfJ8s2IX1F5ILk13e73fjQ2q/H14XGn2S/NOr
 Lgxr1diypCCvlsFaJRMXAh+4T49tx4cpflcv+/EEvqxn//AVjoMbEAX/MdUBPalRXXoH
 LVvK22BdpPE60w8njvmmvyMehhXaf0tkreZK/+a0lS3NTlGoRcrSv4AfInZguI0t8RQ8
 tNrFK1pzImXYvzoqJfYV9vnKOo4vm5A/U/PYwjpcp0bLG2cQVhbbumfDRlKDtnh1XGZ5
 /2mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798092048; x=1798696848;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
 b=x7VIyYupefl2UGHXRtcnvbjBTobJjsUy3b0C3XulWr7U/1GWLccAVHB1l46DGHAsxR
 N9JKFtHCEGJ0lO1zcnb4jrwSY39nDhqt6hskWU0L9YFfw1C4lljOtKsdmlo1huxZQS5a
 +LbIbMa1Q1mrBaXd7DX4HGQqsbucmFIiSyITcFKA0FqJJQRpY6cEdSNtZOLrD0N/OzDs
 SQAgR8yI5n03DESFYnlRNFAnYfTfh14h3NEiYA9au81wQMpIP57nmLppDF86aVG9waXw
 mkioTro/IZ4L53WRq4Zy1KrrGmxjby4+x6RvYgmrvq9n2asRuPljCo4pqCMwEqwSa/Nt
 WMQg==
X-Forwarded-Encrypted: i=1;
 AL+hErEbEpzHxoP+GNdhyW90sjOXOnmkYjepW5fUAW2j+8v88ZZU43y/3LbLZsm1DMgKpAjeXMYMyizol9I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFvH+/0MQeg6/+XJtPq554Nb1JGGfhi7BO4iUoTEO2vkaTq9RrE
 S1LCWJT9jKbrmeJ0Lma7WShFTW9eGm5af9TPISolFg5pdFG7sz4rM/+sw/ovO+FAnpWD8p1LrdF
 o6j1q0saBjCl13TrG93UI7SMeGnWmu2g0ADZ16caqZV9lSJ3gp1jCUa7iKnVvbu3a8BjRoJw=
X-Gm-Gg: AZFdTZcGA29rrpRGdvSusZ15U39YDycWRZlnQvtUCEb+SpTWaTP7KaIvWTfWUlan+dt
 /DY8+Lots1A4nLK4VDnT2YGZMgZ+nRUaALkxDx1S5lb/gDoH4cICig0WJtCm/5FPTXjA66xVi/f
 9HegV8Aj1PgJWUtiC8nUMcyFkQe9YgOdKlCAXHWhU4Sdh43RKOHFFN8qcEVW9OYrwtNW7JFQQ/n
 9S6DNYGik67372UQIejOF0+U49LgvTQ3D7QSY8k2OZnMYuqzjcrEsyaJ6HNvsIh/PavBhEoYmGJ
 I3v4+2yXT3DjgFtnH8vrCnLZd4eyDmNbkLlLIypvcIl2ix/R3ltKrcw0QPGMzRh2tswpSvljeKO
 oaDBfWNGEhXmwJjkzTD98PK4nvUDV4Qs24Vro5sHyY1814PYU5mSp87YJg5/D7K0HOGIrse4tQk
 RshT4m8ecMo/ORhlKDwNw=
X-Received: by 2002:a17:90b:c05:b0:3b8:dac9:d328 with SMTP id
 98e67ed59e1d1-3bbadd467f2mr4680366a91.53.1798092048222; 
 Wed, 23 Dec 2026 22:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:c05:b0:3b8:dac9:d328 with SMTP id
 98e67ed59e1d1-3bbadd467f2mr4680328a91.53.1798092047685; 
 Wed, 23 Dec 2026 22:00:47 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 22:00:47 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:19 +0530
Subject: [PATCH v4 19/25] drm/msm: Export GPU component matching helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-19-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jean-Philippe Brucker <jpb@kernel.org>,
 Sumit Semwal <sumits@kernel.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
 virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1828;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AjlG6R+6ThUxOIMtim8G8y03J9b8sk//ac0hM7AwAno=;
 b=tUkO+apGqiC1YM2ZVA/Ba/r6hLEKjaYWmSKC97zBCq1u/M6ZlZ9gP2niaSKQiJfYCuLJ42nGy
 Tp1NH2nZGZvCbo+IEIUeYEyGHu0eluIn1/xoO9qCBJX2PpeMnth4jlN
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX4j25p5dp0e1a
 AkW0Vqd7cHW1lirqjFV3icYsAIoHH4qKEZ253GWXzYo9T3kCokPuwx30apkiJ2wcvVYpIHFg/C1
 i2YtxbJSvFGmGV5I7OjJsVik7oBHNLc=
X-Proofpoint-ORIG-GUID: BVIzroDJl4MY2cDJFI8psqNKfLhJMulx
X-Proofpoint-GUID: BVIzroDJl4MY2cDJFI8psqNKfLhJMulx
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cb511 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=mz8N674Hdxlc7ZGPZMMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX3CZ16B7jodzI
 Czc3Z3tTyBpkJo8N69GtMGvS4iDiC1qb5tZJngnLB8ru+a9wSfC3c/oRhN7vbZX3WDznlTohhR+
 aeFKEUrYLdwue33HdUXPp4aYsyRNAX3EqAUa7vuzfgyPxJ89SIagCRCOwHaDm4zupq3eHPE2ulS
 4Z0CG6keeMmF6ttUqMwpSw8+ChvXhzxwjKSgiLEAq5v2+vmQgdRfO18bFfb4sFIqax4RzkiW3Fe
 +Sqxd9qBrAd6qaBi1ANKYAsBMsVHqPuiFtuADIWNChAEQzubqTegeLXvPgpsgVyTC38gK638Eo4
 3EfjUVs2rvJtRd+sFzD7fuuFPCuVMIGFMZPZtQMTIgmTwZO6n5g4IDg/RRNrgQD2GiqK+u8ui8/
 0SKUMdI60AnkmzWgwj3TyqD2M6D23xcFWVPekMr+pXV/HqVTx/9yR0tkJJmSSODdZkPYBxb7LrK
 o5O7kwpRzPivNp/Ke6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023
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

The DCP DRM master needs to reuse MSM's GPU-component matching logic.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 8 ++++----
 drivers/gpu/drm/msm/msm_drv.h | 3 +++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5..be00e72bc624 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1103,9 +1103,9 @@ static const struct of_device_id msm_gpu_match[] = {
 	{ },
 };
 
-static int add_gpu_components(struct device *dev,
-			      struct device_node *gpu_np,
-			      struct component_match **matchptr)
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr)
 {
 	struct device_node *np __free(device_node) = gpu_np ?
 		of_node_get(gpu_np) : of_find_matching_node(NULL, msm_gpu_match);
@@ -1173,7 +1173,7 @@ int msm_drv_probe(struct device *master_dev,
 	}
 
 	if (!kms_init || !msm_separate_gpu_kms_components()) {
-		ret = add_gpu_components(master_dev, gpu_np, &match);
+		ret = msm_add_gpu_components(master_dev, gpu_np, &match);
 		if (ret)
 			return ret;
 	}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 3357c32ffd21..102b855129cf 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -526,6 +526,9 @@ static inline unsigned long timeout_to_jiffies(const ktime_t *timeout)
 /* Driver helpers */
 
 extern const struct component_master_ops msm_drm_ops;
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr);
 
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 

-- 
2.43.0

