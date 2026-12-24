Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A60606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIGEUG4Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wiym0iJd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E37C310E5C9;
	Thu, 24 Dec 2026 06:01:55 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8C6D10F0A1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:44 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5SXE63722037
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=; b=lIGEUG4ZeBaDbY48
 6ttZMWwJe4uOg455S4l1mRezaPXB+FgbiiSkRZU4KA3HEieaGqvuHpKgI8cznpGy
 psMDuerr8J0Thsfpd95nyaOm+IshYPywGizWn2maKzJso3d1bPLOF4r+iSpxVegr
 RN/lVFDKwY54qmt8cqqguECW96FqeVFhzHxg/lKnsZOwNuTHEL2x72x3bDJwzif2
 w3TUUk64OWVLLKaSqcl1SeIAx9vEidPKuRqoo3fAiXeNSA+QY7C4vwcmVoPhTuAA
 FunLPwsuXT+A0WokBeQ3U7syEelWHD7fqhv9OL0U3JXXi9KraPzaW61rg4wE+FtZ
 fvAssQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcth3k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:01:43 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8e119cacab1so2108650b3a.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 22:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798092103; x=1798696903;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
 b=Wiym0iJdWAja3Nxof4E40s0YOhw81QEw6I9WJBoA8PYKcFhNdoaHbnzdu1Vb4Q2SG4
 mWmUXg2fcMIRtO2vI5Tig3XOoT5ST4BYZFjXaXiU7v5L4NelvyrlyPP0IddFvEnMrJIG
 lIkO053gJUT8EFsCvAueZIPS9evRnzfPm92PyDiM1ZshB9HtCl2JpoE43XadlJlZlkT8
 BNIX1RAGHefUG5ezHpQKJiVcCrTy67pDXttux1Vs5E/7K4NB8n9HLfdn5WRogsaifXGP
 wLKQ4IgUMJ/FX9563XI8UCQ8j3fwDKvBTNQcUJdRK5y26Xrqmdha9tEs7mSzyNlGd+z/
 ovEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798092103; x=1798696903;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
 b=IjN7rmVlhkO9PnLk6rG5o/SS1qAatA9y4rG7Or5mqjasS7nX6xCofxSEcXolCGuIKP
 Zni0GEMt3rEzLJ4KK4bzCQtB7YsfrwNFWdIuMx/nVsKWrlUlh3DNc0LPCt0YKZv/sVD0
 wxSZxqYw115/Yf+uQ7f+n9lWD1No86WUV31luqGYG3G9a9Za/oOtKJ1wc4uovhAgZPXQ
 Vachjv9OlAzkhCpk44gU92rAlopjSGpzQoum5k1qimBQTjb8Tib7Bw7Vrh8uDPjld0lL
 k9nVcr0cOpcvm9Ii4G2HWw+p6+bZUrd/jZ6z3JyiKgKJlsmbaio4TbjKIqrBsQzTxy7E
 hHiA==
X-Forwarded-Encrypted: i=1;
 AL+hErEFCfO+7weF9NHmhzSLKej7hVCmg+JJeYccfovjJXbivsHsfU4m6x/YdfF0Th7W0Q+aOBgAenb91g8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEDJbW/lvKs6GVoKCJVrE/F+9oYkwVaji+XUd1t4SerxybIHxOs
 VbaFdfF4DSd73hgtKQHjKwXgidR8sxIN2wSdaA51SFRQwOTExX0iyYxyuePFnVghXGyiC2mACwE
 V5M4oXmetkuTGyZGqQVvMi1az8iurrYpQF2JI2uMFZcqDvJtZ08f9oH0DBwG+ZHt1faFpq4s=
X-Gm-Gg: AZFdTZdQvinlXZCqC1eOjyL2Oms5A3ntu0MeXZEIN0QMO7bGKpmJPdlK8QS3N7uBYMN
 88JYRlWGKmvsutcoDyhYr/5iMJ/RJoyh6qlo7HjsyhGtbjT6Kg+PiTTtq86IlAT16vgPj4Eh3z2
 KmTeyoxPrNEsotzbbibmS7pSEgrDnhxkJ6aX2MhaBxpijcI5WsmOFXgF/zaQ96CzuOii2vKAEvg
 PTduWDVOC7mvRtJN4ZzYieb7X/SWlJ1AKyC6dPQPhvbAfqkbSCRVYCIEh+7ZHvB39BdDU9oIHHM
 ali9j8LFxE0YbE6qohG+PiNpATBTsupZnXZvC7ySSRgBPtSLKCG4SNsCIDgVG9iwoPJ8qTTzg6M
 cwVtHRMFdRTA7FehZGjG7yfyO6MoqQDVsdpfWp7vCewRPAHdOO+YCW6rLM8KuTOj1AqlRUlGmJi
 nNZ8upSh+E0DqFCTOmYhM=
X-Received: by 2002:a05:6a00:1a92:b0:8f2:362c:4701 with SMTP id
 d2e1a72fcca58-8f274e02030mr6812541b3a.36.1798092102749; 
 Wed, 23 Dec 2026 22:01:42 -0800 (PST)
X-Received: by 2002:a05:6a00:1a92:b0:8f2:362c:4701 with SMTP id
 d2e1a72fcca58-8f274e02030mr6812479b3a.36.1798092102170; 
 Wed, 23 Dec 2026 22:01:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 22:01:41 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:24 +0530
Subject: [PATCH v4 24/25] drm/msm: Register the DCP backend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-24-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=903;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=XytBkmrDXXpB22bCBA4FFRJIczZTGJ2tfvMC+hBtirY=;
 b=8WYplz2YV2QCbsG6xZKs5cOCHD24eEExUaFQhq//1nONkQN8oZuTpRiEJJp8teeI5WdutOiBr
 5zvzzCIqB2EAckpsghxiwJX/NT+ORN+zn0Q2cb1GeWh+JptrDP3lI4U
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXwNNBGXp0/FBH
 NI/eEiUHy3zkRyvgb7bE2j0Slmo2cjMXnqB58cvw36jbi7gZxIXIwONPNrWa02k63pzcEXm/pyE
 NISl71pCHfr64sXZWfm1UIcF5MXs9C8=
X-Proofpoint-ORIG-GUID: sjDEHlAT9BylRJ2VaarSv79KmpUHgTjM
X-Proofpoint-GUID: sjDEHlAT9BylRJ2VaarSv79KmpUHgTjM
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cb547 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=BMemq1xz1GlmVizxLk0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX+w3dd2/gYgOo
 C6ePSbXgvFDJfWzTcCE/brEKf2ffqUTkqKoliMBSN8XUU652MVqIeK/9NlwbSwacbV/rbQ7beiw
 w5WU3SHVyF/5thDtlUzpHyUcNng4kKu4UeAGttTEPgGKfzpENCrZbdRblWLXsJ/ivwJb7bB8BVf
 W4nWwKuaGOlynyVeB+cKNfkNP05bSLADOHXeBYNtqILqMmjvsRcxIZZ0C1SCehaEtxNkOGxHix8
 USo23OMzwszRTkdGMnRHDxaP1F4VMr7LUXFursmmUK6HIFiUZ4Nb2yGOR2T1PENQOMqHY1ZUviy
 ydark7ZwhXjgjIrQo8dg3LFh/MHBQ2i+2o3CHFcG0zS8vgk+jlDAu9CzL2RMnkFG5pmdx/Ku6uz
 uBzjkfeR3hYlTF2ChkUjfoe+MsHm4mGCRc+JYJROAzwmLUreFO25Bdq3Stc1lHUGSIziJThsA+Z
 dPU/5VhFYiqd4wSK9sQ==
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

