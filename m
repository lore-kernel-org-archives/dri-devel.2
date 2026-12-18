Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43354606A693
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nwm/fXp/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdpRL5wu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6D871136A8;
	Fri, 18 Dec 2026 13:10:08 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52A251136B2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:57 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBg3fx2620350
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=; b=Nwm/fXp//gsfo7ga
 Y07cBrReURJRnDJ4uTRk3IJKpHAXLv3eZOF306DUEILymeBUcKcDtAVgXt6tpZtm
 wu0LVZEuyhLBg/r/4Vq6YFtOcdhMRbG4rYsFwoMVJ5Clm6pnjDgRkBlRkv6A13mW
 ocuapTdybev0f5PufEf7n+dTRwJIvxhOEWRIVl++047xA3V/dSxVpLhBXqUr4TIl
 C0PsjKfXyYLcwkDIl/6A7SMYY92ecA/xhZYg9qOOSBMJGlpNuYLJFsY8+xBOPd/T
 88Etq6Q4gXen9HGKa0FuIsyoACyFQkt0aqwAd3xrOBOmb7aF120V356WGad15N8O
 VO+aZQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abtsw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:56 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id
 41be03b00d2f7-cd60e4e8bc3so1476087a12.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797599395; x=1798204195;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
 b=DdpRL5wuz3/75LUMDG2SHuDRSbwrXN1v2yucqnyoYTnHcY6cblaJv2DGQK8lqsYMu8
 S6LOsGT5beBpCvkpW9K8/AgNWt60JGk6hppWx1Vi5C2/mLDOFkvWSCjgQFijjJN+jeH2
 YUYK3pjgAbGjzdUD9kJZStITwrImyEqtRGU0UhpVBiNmdPAXAo8c31S0FTBdxpyxhEPF
 4GKfGUQewjuN8QGNTQsUCdaBjhqGyHtLogwFD4WAjCPkcm0vjbs0WWDfHibECxV6wpHB
 PK9ksmbiOJSD/cSExmwNACOMA/KTnQDGypH9Nee3sMPwByFRsr9828frTetttguiWeRF
 D9Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599395; x=1798204195;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
 b=dUlHrXw5QHeAWbpv6577k2IyLN3Dc/RFQKVeUIdyjTDO2Fzicq6teNmY+At0z0yFv3
 /T+UHkHZsip887JWO/zp/f/XjsJM1nYSc++B5SAoArDaajneojB0XXgfybAA0tArHowZ
 bgxTWq3hAkDkLKy/AaoBecdNjmb/J3eF5Reay3U2iWKEHNTJJq8Xun6BNRH/cFmw/n3D
 p1TqjN8IKOpQ4yEYVcA5JtLLvWeMWq7pM8PdKsGbK9e5ZwJIST4RmUoGtVJBlUTjnlyz
 yFiluq3GnceHl01WJMZMSWBxJ8d0fZe+ddVzUf/yN+pqwJtk2snuRYq1zkxpO4MCp1nZ
 SeeQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFrmM8SN0FM/ZueBpuH+unskdg3qBEuqpTG8I23XwNftpvJT6TH/OA1cUAyoXnzHGkc6gp+xL+6Br8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHz1p+KWmnPclByyeorDnGxZASoDZ84nlGdT7gFKmROqAZkX5CI
 zBirw1W9u5fsefRLgbwr8wpp2xGeCIuFqnTZP/Z3n3Z3Yh44Xsg2elpBqGOWUpLWY5hCLf2V//4
 m20Qqil04ufy2YZrVGU5ap/iYklBIK0UpVPT8t/YgpmttwFTCTKTIir0gbrXh5q4Ml+isuZI=
X-Gm-Gg: AZFdTZcub1JD4FrGt/i+TiMP2OA4sY1yjBRQjTD6tgyhLZ9tz1pju8tt5hJ5ODpij/y
 aVk/WFQWabqmHefrIo3ld4KqSwGqqtRUq6WS7JF31V3ZcnVZ3wevQmbP1qSz3eJWMIJiOYThHMm
 6TT0Wbnyt6zRJ5SvBK782tc15OdGio8MMP30ydZFuBeOOYBqc1LGyxynXP5DYewPDz+HZnq1eUU
 IJPXxb+A7B4EOGmhE9Tu/EOCiiHKcPr3hrNd2zNdqVIdeAZdIlQp4tbPdkMZV8J2UN+Jdz1LeF3
 9IUGuEbeHu4qS0oLoOpdwgoIoDySGX/0BTcBSStupExmZphA8BRdF3918YrqF8CsDX8WlCVasT4
 Uh5AphelqPPzW2PcUyH6392ba3K+nuXh1Lr4e74zRJP+56w81B+O8ZGoGHDFWj3YAAF83e6ofcm
 sGP4/r6/lDO+w=
X-Received: by 2002:a05:6a00:2351:b0:8f2:3e79:758 with SMTP id
 d2e1a72fcca58-8f23e7908demr149542b3a.45.1797599395160; 
 Fri, 18 Dec 2026 05:09:55 -0800 (PST)
X-Received: by 2002:a05:6a00:2351:b0:8f2:3e79:758 with SMTP id
 d2e1a72fcca58-8f23e7908demr149485b3a.45.1797599394690; 
 Fri, 18 Dec 2026 05:09:54 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:09:54 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:39 +0530
Subject: [PATCH v7 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v7-8-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Nabige Aala <nabige.aala@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=RvPNO+KwTrTfKoqbRpwW8qqFMx7Lx6FmIBXHmSwlWL0=;
 b=3vFIiM/+xM0ORfH1mvlO5g1TeezVaG1Q5fMcFkNIu5bkCptzEE45xAyFeBQ+dx7HsSmyxKchk
 Nu03Kn0SHIIBVHbpZOMUQsCgImUodNkjumYc4bS2Dm7VMQBpMHXS7sH
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b2530a4 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXxmbb6DQG6AAn
 r0gdiYW+duPcAMiZqueqWgsaJKupZoq2+N8fEf9+XKdwspwtbuwBEvoVu4oLc6m6qCIG5ceXfLI
 VbNv3YRJxjIeTSJz4cS/d9opegIc0Is=
X-Proofpoint-GUID: 1MNGaQ8OzbxVly3lvusH2OLRMEMmdfzn
X-Proofpoint-ORIG-GUID: 1MNGaQ8OzbxVly3lvusH2OLRMEMmdfzn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXxPt9/qP8hugt
 RarrKY76tHklqBRDygxlF9BPw+CSoaf4Ts3Yasj+INqgmmSrqCX532y2dYXMU+h0uVnC5+HSz/E
 Wy17worKEEgpGoIOsQwF9YYmiIvRD1W9KTrJ1xXj3sCQ48dY4RMFOGna6wZnOmRj4fqT9JxS3TC
 0V38awZ5S1gm+nfdKJL8uGZlr86IvBsZsBih+0w9BJwzTLnnGJ7+K322VlqvTe+2KQr6n5rRKK9
 ecZgDtK4NyM9O7MmSOln0wF41Yr9lldXa+H/woDYTNxCPggX1yClz8WWG4jsPpxK1PpT6nWn8lj
 WHVuG31QAQX0/yR7CVNMRzfXiplJYgOgZW/vwbZrsqdS/eMz1CfiOm9effmWluV3UGO6OMth49h
 Pd05zjFfp8n7ZifkwjkEiFIsqpe81BrHkywfakmWn/dC0U0UmhAG8MFT4SwuXGRLGvXZxsCVp6e
 OLoXcwJ/cqvsWvOzmEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052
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

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord has two MDSS instances, each with two DP controllers. The IO
start addresses for the first MDSS instance's DP controllers are
already covered by the existing SA8775P descriptor table. Add the
IO start addresses for the second MDSS instance's DP controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bea5fc1561e2..f482368d8a14 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -111,6 +111,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1

