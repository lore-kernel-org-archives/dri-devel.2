Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB69606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iDquXalM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11B4610E548;
	Wed, 30 Dec 2026 06:17:28 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C69B110E4E0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:17:16 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU4rPk7736586
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:17:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=; b=AIlmLPqxvUPfRHxy
 rZJTvr8xqiPzGd6+EgBEBhG/wyVioRBaXNUldqzfzYay9c55abiiO8q25/SwYGn+
 v2m2hWHktmkP3RAbiFHksr/SdpJfTm3Rq3l+01Hi90t0URq3AWWSnpicbmAfTFFH
 vCZqRmfUHXizaTIuXQwTaN7L4NcxhSygt0sDQGkD1B+OfO3zm2pMUU/8Ts47A9CY
 vS51Hp7h0rBKXtP82FcoyfukCng322qoC5RVXFHMagrOnt8xhRK0MRGKd7iaBjpJ
 oY52vjy/soU1aErdDYlAOsi5YCRzbDT3M6brZDpvoquz5YohSpJ8JLuw5NUoGS3i
 CePRVw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayr83p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:17:16 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8f24b1c3349so4144891b3a.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611435; x=1799216235;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
 b=iDquXalM3rfoAuAgoe+9Rw/h5PgMwBTD85ygfXVl0snPEEIps9trwzBQyTdxUbz3HS
 pgYnvAevCkexbvXa+uvYYHv76omhEL1Kird2LN3WS5ZAPrdwK56PgpRYq51LokUKqtJd
 LSd03MGz2+h9L/9of/T6d+kDOkaaocI4Mi0voWsXtl2U/kBFRfkrIKpmep2ZJtaAsiix
 Wpb66MgEkmJjigl7VW6KMXihP8ysZEionj7hWaZmJwRo1SANc749WiMBiXimcN4bVGkf
 GMY8j/yoxJ3e6KiIbI53yP53xd/3ks6yDeeAZp8CfQ7fisczxdTxh7cjyxaDFkIWAvMh
 4Oiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611435; x=1799216235;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
 b=NBwdYaqf5fg32+3agj/KWCmJE2bwplSyQoIP8foIzktZEn+R+Z4wqOGXxdjLDedhIf
 OQDG3/8bOPokQ8NheB4BXajRhCysUaynOVnh6eiNPUkqtHCdAiA88ksXUsWukpaW0pmY
 x3iLT+bTCFh7Q/SXDbfM+Mw7CT3CQU4/vh+xDCcWdGVagemhInxBhcOVd/ErgUGmlLvJ
 4b0zBI3ZSaSOnMmRhIgTrIijqQGYVa+fJe76XZmJjPBJXnvi+Jz0zTLy3i45OwtyP4I4
 GSNpI7k4aDaEx4byjwUStLCEriGtgq5/1hxPg+USVOEt3vWvZMbhfgXuPhnrKqRTwasb
 qJCw==
X-Forwarded-Encrypted: i=1;
 AL+hErFm3tg9985fl9s2UaWz7MING0vuGHj7YFpXb5jHG6T3LqD5PWhYa8ty5I33IFUKkaTeOiJyqPKpjRU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH3jfBi0kKdhEs2e0xvrTOCdiJmxrpEQazDJ0b/4m1ijz52MOrN
 ZzzLb6P19JR0e1qbKdfNH/Q7S4EimsxYB5ZcljAhWpN6hHGMcv7o1l3dDbyetfI5ZtMzDX0nUab
 DML+X0sAFMtSSgzGQhT3jFp8fWAFY44iGXbzGKpQLkWB3MaWcBanYxmqXDc97pibYVMejZM8=
X-Gm-Gg: AZFdTZfovB/B7fo6GRDjMVOvu8uS1bX52rL2Ti0WfFISxuCPZw9+ghAH2AtXsznEjcW
 1BXVQtZFC/iY8CByI+cNDsBxX5VIuFa/qkXJWcxE8X5A6EwMM+pRf/mN2Qrh8bmARg6xity0CLi
 o9NnrWgvQymMie2VowooW5CIP7BRQJfkB1D0zqkcaXTNjvE1B83dL4ztTDGwwvyeASkZEjYNYj8
 tokv+Yp4GrYv+o5nsNt7UKRgKvkSKI3kjFwDipZ37ki4Msb4FlyNkw4+ZVxaihqZmF0gDzDXtl7
 g6WTpk4Xm8qZKBymapIdXilCXp4noVfJerL/nopT5T34IHpJTCINGmGdJfnYz+WMmMRHGjlm1eO
 VB2At8i8Hrp8XBOplVxEni2KOjzuti90SwTOFvyqpERO6G4mzSycR+xzjndMrpsH62G2JSYzVeA
 bMz4kgMjkC5M0Rcwy3FBY=
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id
 98e67ed59e1d1-3bbbb48d277mr19283304a91.24.1798611434625; 
 Tue, 29 Dec 2026 22:17:14 -0800 (PST)
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id
 98e67ed59e1d1-3bbbb48d277mr19283256a91.24.1798611434114; 
 Tue, 29 Dec 2026 22:17:14 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.17.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:17:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:58 +0530
Subject: [PATCH v5 24/25] drm/msm: Register the DCP backend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-24-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=903;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=XytBkmrDXXpB22bCBA4FFRJIczZTGJ2tfvMC+hBtirY=;
 b=O+PJrNQD8gOWZVL/UI8idSOxPzcoBUv+hthyGzA5yUR279dL7DAxfYzYPB9huetskK0WzENSq
 IiXIs0mNa8NCE+K3qnMbY2WVQ6uruRHgHg3bpo/vghrAJ1d3KZMSikD
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX5W0eSMj1uQcB
 5eM8xCDrSZiDCCPSXQSPCkmKHZfMJf1ND8vRwW4lMCnBotG/pIet25lbwa+wwsc4DDv1MTHmmHP
 A8oxXD0+ilYZBeaTYcWyIIoeEX7YaxE=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34a1ec cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=BMemq1xz1GlmVizxLk0A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: KabTsiod4d5bpXOjx7lROFePlZuCybci
X-Proofpoint-ORIG-GUID: KabTsiod4d5bpXOjx7lROFePlZuCybci
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4TBgoT0rTxfS
 5QlT0kMVrBEcbr90TNmXmovX8i85sAMsDhaB1j+x4kjXLChXV3bz7tkppv6sLiLLXTkXplfo14r
 gco478jspv16KHvKKjONHgy487iP/e9xpzi7Iy3XcLds1hZJiu9iPtT4Tj5LAiAhVu7d6Xis70K
 5BAg+tsFkpVQxm//4lubETYHf7LEfn41mVeH6zaOLlfym6szvCIvSyntXFDDERetiZSVo9e6k0g
 LOdc8JTVZstvgLfDNIu29dRrgHGTeMevSAFvInyQaM9DVwtN9/Vz/L5432sSXkfyv6f3XEn4GM4
 /FIMbxSk5Dd497tQM5lI4fO7LmetZDwLpXGKLAglkQT7Xh0yrtbObaETBubREFCKtSyqElcjuMN
 UlXVnPmbCGSVKHRuPnrxmWWHcQ2BZ1h6JMqK4gddeSbsZnilGX/ERK5+eFcNXNuPuvWMdFHq0Xs
 kW6CvRnyLenz6a+go/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DCP display device is discovered over VirtIO, so the MSM DRM core
must have the DCP backend registered for it to bind.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 20bf751fb360..3dc1fedf0650 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1222,6 +1222,7 @@ static int __init msm_drm_register(void)
 	DBG("init");
 	msm_mdp_register();
 	msm_dpu_register();
+	msm_dcp_register();
 	msm_dsi_register();
 	msm_hdmi_register();
 	msm_dp_register();
@@ -1243,6 +1244,7 @@ static void __exit msm_drm_unregister(void)
 	msm_dsi_unregister();
 	msm_mdp_unregister();
 	msm_dpu_unregister();
+	msm_dcp_unregister();
 }
 
 module_init(msm_drm_register);

-- 
2.43.0

