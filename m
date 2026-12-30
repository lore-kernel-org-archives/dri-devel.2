Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0C0606A687
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FTbjDria
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AD6910E4DC;
	Wed, 30 Dec 2026 06:17:16 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8751610E3EF
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:17:05 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTNbfAQ2379573
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:17:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=; b=JmghmioRfKeVRKuH
 Rll/CQoIIFGZRtVOtpTk8vUYrXTh6FJXFlHI0PMbLYJmcgCk9GgFcVChE8MlSlgq
 +EKKF1l/uf58SPH/6C74tAHhRq62N8BVlnMRhxqaweyex3f7DQdbEtd3cn0MgmC8
 52V5YNOvHA/v1Zkx05sXXkRPjK0UqnYU3gQP67/g/EttX3HC80yuw2lxZzfV2ux6
 I2jiKTBtwIIHGQ0l6MKqT9wCUNM38Lb8thM2P75EwWfuc6IxL2znllW45uF7wooJ
 cT1ilLKdOyoGqlpeyo4ej8g9uLl3cmpnHy2tL7WV4FX7foiTOSu/X4gDItdQLLA3
 p3N+bg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevsnch-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:17:04 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso5565119a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611424; x=1799216224;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
 b=FTbjDriar4gnNBA/BFEI6CR9bgYgHCPvrYKmP2lEqvU08MtM4GG2LFV2XkWWDlBrRz
 nBteUfJILU3tOCkjFOcpjMwbiZnbLPanq3uz//Ua9kZq9OO4Rkc58t5YH8evVkExdCA1
 P3kxH8ZKSGol170gHewZr43tGlHgluH8KbEZjftzhUzzKFcD03K91vv+JB2cTIYC2fIq
 IqdRopKJiG/7P/IS7AoUQ7YXM83i2LpYnIr/FxqN2uUPfV1zM2fW11s/EOPq+7FifHc9
 yaXKeFW8hOUmScVbhsNxy4wNQBsRFn6xJcmeYJXIoXKhlp8jbbnyeihf8htPcANu9fu9
 2wJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611424; x=1799216224;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
 b=fA9fkhJRFUe5YzVeU8tNfzEvruScibrko4ewYAXIXks/LS8qHEPVPcZ8O8JPZzngiy
 8klQuQ4324JiKid/QEamacNqSygU1aFyv91el3A/FOs3sfHE5tLPq6tg13Yg+K6RfsjM
 G5cL8yQrmK+OH4FwjqfnYox0hxREa44yfKKPjZgZpFOxBu3273Y+hxkRs4poVGe64sjI
 CnmWqzVsfQ8mCNwrqV74Wj9Ywkngrrwrth2MseB6BOSvVB0WI/PBA+x6TvGRZdnfhDYW
 EOGtQRrKAagVw/clVNkPWq5/4UFMRgIfXXbw59kAc7KFjMkukQfSjXyrHt3Xdq6WH5qk
 +fyQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGpsFexvjL5g0kRX6bfIuwDxt1FvHAMEfzeZUZyg37HACvuNG5bEY6TTBNSJ1mdVy+zmHGSEq/uDO8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFAWacamBuj3kHH7LStBYX5lWDz2FqragtHlN0HdPIEU1mL0R+B
 yoEi7f5hqAVfN6Nc8SurK+EF/7FecWbTHoOvZFZIMGQuZgyODdbVW1L/Qxs55fkqwAsV9gyBcr6
 J2GLLucJ6a0iuRAnp3qq9SMuGOuoZUsuEAUEVoASwtOJxXEBFyaUhyrjbZyDpg3WNDABN0Qc=
X-Gm-Gg: AZFdTZeZKbyDmBBvSN7XibhsTqoHt5BRTwif7pA0f9pFOY5CvlA0piHXHWGB1YUlwbD
 JBWrytPeY4hLXHejLljwdbr/uNypso+t4mY4bhY4KNqVQD44htwBkJpp4yM0YUvUtjgp7ZEuU8o
 iLCtIYUayNkvHTYQ0eDzM/Zs0Gx7tPERfPAUqyS0hqrVBVbCvdVnIoYNatlp+zZHtQh2Ksm/G2I
 vbBwpznlgYx7IDIspI7FgJcqdoXWCZLKqE7Cqrp5E/p7n/+Qu4MieDYorRGPyen0o5CzrvRCpHA
 F8bmE3JK9TCh+6HcRFrM+O4PF9dpuHWF7fi1qTyrtQe70xTRq12+d3xQ/huN+LADVALCHZp8kM6
 51dkTnu64UF+kxerOftRIHiSjpY1J2XiS3VVP1tmmQH5YRAkmWtikaP9+ihx4F+peFKZz1aIA72
 twPWJES8+u4aZzB7GpvHA=
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id
 98e67ed59e1d1-3bc8d0b0203mr5959853a91.1.1798611423870; 
 Tue, 29 Dec 2026 22:17:03 -0800 (PST)
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id
 98e67ed59e1d1-3bc8d0b0203mr5959818a91.1.1798611423356; 
 Tue, 29 Dec 2026 22:17:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:17:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:57 +0530
Subject: [PATCH v5 23/25] drm/msm: Support KMS backends without a display IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-23-a036104d5bbf@oss.qualcomm.com>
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
 iommu@lists.linux.dev, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1173;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=4zvsbHzDiOvU3xR50sPnnab9GszVtSZiEsDSit3TX/8=;
 b=nw6OrUFbSdF1En56O5Ew+fTtAfNC0SrCCdHFgqwO6SL3tezH+luJg5BOkib4sP5akoTy2+vdv
 bz+1VduIMyLBcDJ6ag9kNY3GUHOsClX8No8zL4Yeb70LHV57CsGumDk
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXxO8IjZOSD/V3
 xCXqyWXcuu2oO3D9idibYXxYUv+n3jzG3hxg9YIGHa5sSyLlfP59F+2xs3MxbntqOPrOX2eIqne
 jmX0HHvn8G3uLsfwpDXTeEg5UJS5f/Y=
X-Proofpoint-ORIG-GUID: euh9BdkkHc7kyUzoVZpP8EJQFql0Tp5_
X-Proofpoint-GUID: euh9BdkkHc7kyUzoVZpP8EJQFql0Tp5_
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34a1e0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=g9RcmOnx5enkyd0xrYgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX00T4HjO1Fi3D
 W/HwdrYQcgJkRcIKS26IADdyFBiteB6w044KouPolghZVOWQN5XjjZHNHtH+ep+pZ9YWsqqiI2D
 0HoEv4NQuCjftGgMLhPPwd72ShyNMyZ5NAE5816L4eumy0LldRcTZ0qUbGVH3psoXfas1Nojprp
 Z116tnWrUrbc35SrygvmDOLyyWvuUHI1pegmWvGKQn6kgty+M4aZhRZlguRzFR1MdynopicoxvN
 lPp2U0IcdabyZh6p1qw/FKRvI405b86dsNF5f6keWUxjIOhsPAzRF+3ifgH7tsyF/+srMk17hCz
 f4BWA/G6m5Bm+eaa1EATlMJrqphRYW7LG+bzxCFCF2Wv51TknLTj/nD94e2pO6FNC/ZKkJCRaKh
 GP5IFhe5+nrgLov1K43ykQiPQ2vfLalaaWlCP2iaaAQ2hpD9qDc7yvCHX9Av3A/E12OG1Y8ITcr
 H54nXAIn73XgqYIG58A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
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

The DCP (Display Co-Processor) KMS backend receives display events
through firmware over VirtIO and therefore has no host-visible display
interrupt. Rejecting it during common KMS initialization prevents it
from using the MSM DRM framework.

Allow KMS backends to use IRQ_NOTCONNECTED. DCP receives VSYNC and
frame-scan completion as asynchronous HFI events over VirtIO; its IPCC
interrupt is reserved for power-notify acknowledgments. Existing
IRQ-backed KMS implementations retain their current request and
teardown flow.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_kms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 9fa770db7a48..5b57f2ec77a8 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -72,7 +72,7 @@ static int msm_irq_install(struct drm_device *dev, unsigned int irq)
 	int ret;
 
 	if (irq == IRQ_NOTCONNECTED)
-		return -ENOTCONN;
+		return 0;
 
 	msm_irq_preinstall(dev);
 

-- 
2.43.0

