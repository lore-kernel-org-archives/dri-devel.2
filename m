Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE729606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l0n/TnVK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LWgRndrj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BDC711331C;
	Fri, 11 Dec 2026 10:55:27 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C9EC11331C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:55:10 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pZQB2956647
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:55:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=; b=l0n/TnVKNPKf5qy3
 GW97wapqSdV/1PF293tIneBP+kWB6BSFsS4m6ZNOsuKDWqMhcMGNadjLqDTDwBYS
 l6YTszj3plY1ZAuV2o8UM2kpgCayEX2X3xHKY8rwlHemw1Zln1CCao2Rrkc/ARb+
 RywPimxfOC1oyXxplUD7hCd+SBhA/CMPVTk6tRPPX4+92KjmixUWt0kKpYwwkolp
 khhElN9pUk80hwcGiHCO7EMLp6CNhXFqK53MlRSuhCSwZK9jhnItYXUChoHI33Op
 1tbrNZv6k+BSGyYWRlGhkrOON5ht3kn8EuabUIxJWUeUh8uvMpG8KJCZQPvbCSmW
 TOC5gQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2nx5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:55:09 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b41333cb47so803837a91.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796986509; x=1797591309;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=;
 b=LWgRndrjv2LL/HuYYvDITtA2cMrzY1tMB5FrWg35FOpI83dPFs7KZLu5sDDAHGp7U9
 ZnM4LOXCUNV8opb5/o1j+t58yq1NohJjGUGJWDqCI981IfYMdGJssihl9XdWbH+peoQW
 KsMQxJsV2WBhPDkmI+WDZzuiYnz7XcXQgSoh6eFprfu+Nx6yMFz070p1XDcAY0zAyvMZ
 8bdap3SP9jWEWQKY/rIVHRy84Qg6Te28ACzeGtpnVucAC0X8FiGRrQHVeqQHAcoXzUW+
 Hz5webnsde3eZcIS/8Q/yW7q96ZVAM/lspSLeZ0ovNSIGaGmYxcvFMs8QXwa6IJcdx8C
 HLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986509; x=1797591309;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=;
 b=c05tmZ3CvBafXaEbfG992X0GkqIzOScFgWAh20wEVjpVWZZyZAWUVGlzcsUR/dnW80
 u8KPPlbLhjvxTe2q2yepKjZDglgZMXFeU0ZFTpBlwEO4GC+HIDWdj6zQzBdXIur7gydd
 YGsTaGsk9515E3K4fZM3WilvmA0BQ8eFSj7vpjP6J0EY+6MZEowjmmnfVs1Za1V7MVI+
 li/MkAwYlvvVKZliX+nea9UeXVe1yac53HXT74oy6jpq6O0yp/CtStAkWQqlrmQudDcy
 BUX+opE1LtqRYyFSXfp9frv981+tN7JEvjr4fiJ6svh9X0X9gjmMCf6FdbEqVmtIKTuS
 wHSg==
X-Forwarded-Encrypted: i=1;
 AL+hErGIfdEBysNhZY7RhiPoYsFvw8EGWshFr9qoSL/04ivfok7o8JGe71vlRIrnfRebeF61AElMQYnGejg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFQR/uVsc18G/SrXZk0ye4ylF2kOy7a6rQ7JNTnt9wVqbrIuN5J
 FHwXyvwaHMPi+MX7kd8nlWGDX8U3ZRHdb5BTQ/1vUwbJd3eTbIXCqfSmSy4BccyqUiH39hY2boV
 ZxiaxALMT/Vu0UasHcG5etWWAu1sh0LOOAzrjLDWmozf8pEmtRm5eaK0712QHsev0GILtV+DsFw
 bmLEg=
X-Gm-Gg: AZFdTZetKFPcUuVYGMQD9Q//xwt7ateQOids2Ed2bGwM6ffvpuqJzobQmmrH2z08ZtE
 KUMfTkWyKvG2DTPfxsaCZWjcecC6LQYFORwKUMst81tOFL4Gzd3Kc+TJhndPlaNaooRG4tdgZpF
 NNl/uzNtGz0nmuMMj5XphccQWRslkyClPPIu+aUc9f+hpGR/v1HttZ9jkUzlYMZyfhihUQ1azYB
 h9GYB1lnlUCDTvK0xCBlXJJp6eYJBzsgb4VebWxdb8DiBSunhw8XgAw1W/Zukg885dUrw9OMtwK
 IAJypbkt5t48tZIx+41Awen2393FjFNPfUxwVzyoOl0ktiNugULstQsBxKWe6/eTCVD88wdANmw
 Qv8p+tPvFrt+YblkroYe9MqJw1z1girObBbB/lqd6kvg6J0ZUYy4vPIt58Nwk9/SU7BpgCO+m+T
 w=
X-Received: by 2002:a17:90b:57cf:b0:3b8:adaf:261f with SMTP id
 98e67ed59e1d1-3b8ba41b469mr1807655a91.2.1796986508654; 
 Fri, 11 Dec 2026 02:55:08 -0800 (PST)
X-Received: by 2002:a17:90b:57cf:b0:3b8:adaf:261f with SMTP id
 98e67ed59e1d1-3b8ba41b469mr1807636a91.2.1796986508175; 
 Fri, 11 Dec 2026 02:55:08 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.55.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:55:07 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:52 +0530
Subject: [PATCH v5 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-nord-drv-dt-v5-8-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=js/42ZM5TRuRKh+ceK/4EKZGO3ocdGrqDlM65lvykyM=;
 b=HvGfNxWs6zCb2vm+hPjDoZ+CBHXTgsv1A8tXRr387+sfkn/1mUSFUvg1NFjBD4+15/qyy5ham
 gzp9vE3Kbx4CQhpIqkycnbXhirMjqO/GPjBvYPBKsFOZB93pCTRcKH2
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX7vyNziqSZi2I
 al3NLVZU6XdXNarJwjEExrPcWOkzY8hkyS0JkM2M13ACOBk4ZNPecaOHUxEuPwtwgcVmY7AKmx9
 f6FdhB3BzQB9V14Sg+tAlPMqv2z1MrpW/QRur/mvltVXNJ0FUvgbTUMYj39Hfyzx8xkW2S8h7Ru
 K1oY8FSaHwwUJOZhu2uEwPUl2yQqL6A8M6YnasBjhq4Pyrdcc2qR9v1fWEwYqzs1MQkvss7ROcW
 TFqME9dTg/a1/zyi4OKxhdzwUKZfyqzGLruKe07SOToWxU48Bw9bpcf17XSCVwHnMcu3e0i9ZM1
 XZdGPGJjBBLxB8muNOhaowCxR6abAeyU1AoEs699M5OysTpF5r8esFGiUkLoCjvbIHrryfloCQU
 wsAY4fTlG41cPsXhzqTzhedfby2ivMxOEgsh1uQRmGVFapU1Y3//NAPqcWD2H3ZLBfL7mh4grZd
 ZrRfJMd2md4J6E17enA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd68d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: JCaWJcJx8aw05cNOd0nWjwSo8FWYaKFY
X-Proofpoint-GUID: JCaWJcJx8aw05cNOd0nWjwSo8FWYaKFY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX+GMH017b8ZaX
 TcoQ7oLo15ys02QdZOPHgMJgsAlow7tl5wuE65gkhls3c1vaE/w6QTjezIThB4D9154rreru96w
 98C8dz+NdtBxi3JTnI4N6x0VB9bpK2k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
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
index bc646d172abe..1f4ff0a986e1 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -104,6 +104,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1

