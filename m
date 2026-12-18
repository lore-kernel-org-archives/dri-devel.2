Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA77606A687
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N/IiOqvH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UNFLA145
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1B8D10F288;
	Fri, 18 Dec 2026 23:06:46 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92EF810F278
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:28 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJR6nK106509
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=; b=N/IiOqvHfDvD/NUx
 U6A2X7C0bLY0Pj+Xr/VhdlDdzFG/FRbvubHj1/a/ksaGO+QvyAHBP1kYx1zXCC5C
 /v1E1a82kU9GMMMEenXTf7OZ7pZsvmwl00fgJujC2fKO+KZyX6x4wCVyal0hLwys
 3xCfx2886r+gL/WdXZqQqC6kybNCWeL0vxkTLDNY7AvlO7XoPPFqHs8UbdLkCrp/
 FCuLmtll88ei0zPuGsFv958IJaLfoIlIxOaPwzepN25pcHZ9xUvJKvS5UcyS+K04
 V1jsnGc+W56KNyGDBZBnEEiQ68CBYCb60SIclCDLwR7P06Gl3ALJAVwrIjnnPF6C
 sKlYTQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjup5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:27 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-9a18d4e2c18so394947241.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635187; x=1798239987;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
 b=UNFLA145gQzSbKcealuKGrJSLaV+f8MLp9gC5H1VFKG1mqh05E9l1Qh9nAxFeTVjFu
 gxfLs0rREQLbeMwSu0kiOSptcnv/M++Kwtmnox2GXpvZICQWwQm77yOVTO2UqebC3Yjh
 8ermkz6i8+2rcQKdFihzWQKLibvVlyanyFkYeR22atbqFANAXHEqczyRcX/xOzc+CmT/
 k/xYsbroc3kV5D5k54Ni+HE1g6JWRJSnWILwhuwxR2QaX97h8ckw6sjDqVxCiZR+984X
 EMuoKUM/T7KzcHDj6kW93aF+qG1aZ91X8xISTrHKrHp15KYmq2ES1j55fxHOlRFZbo2w
 k7AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635187; x=1798239987;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
 b=UFa1//bBKpyZGRYQ6AoHBRdLnGevT5qmbLg7KlZJIMUvZDyP4gOURiwDaTOaLyD5U5
 WPK0JDNjPfRvaG5xXmyFSULORvKjGl//ceU0KCmh7fmB4x2aC7ZepuGw1d0zuhUENjh0
 7zOLLM0YZ3i8LFEdIL5G6J1y0IYf2pjDchiMIm1q8NstGRdT+CU0rEPpuvphiOXD+XBa
 jYyJcfEn2cQNu5Zm6UFLr0zCaoivuvQr3c9zgJemiXvtrYca4pjT1gBxegnMx60DXsbJ
 YWDmuIa+2czqPgMtR7fOU1myliITgBM/w3yZQOyz1VJPCEBMitUTJeiqUWO7DeB0soAG
 EBhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHh7+J1qgBnjDvJGjmWhLk4rxJHf8/90BByicLLBqrc63Bw52gcVGAGIh48KfKyDBqkV2RqOq8zJu8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE7jJa7B2xNhWzwv3Z0QrLjdGDsNWbn7Jf1Y4KyJKDNoOXetRXc
 GscpypxzR28lW3ERA5v2I8FbJ9AqB4J443HhZgtuP8WqQumZ80ndKJnYqsrWr3Srx+CrZT5iTQa
 yL3yjcQA/MIgMNd7jTDuzJGoPNHFmcEEw53VZ0glzLF44ZZ1KYYZHOsLcupJ2CKVbLlALVns=
X-Gm-Gg: AZFdTZeAY8bmhA8hHmLmo3eeaoK08U0fjeJqBOrcBFaclRphIBnYcerh/XGKfHAJ7sT
 AZTa9FwSp0lYaMRZSEGoN5fe5oSp+cCDZrLRfeJjPJQ/qrzR8HlaUXvZAhy8VGABt/rfUk8ixzV
 /fNWr4zSSaS7L0xvzAZDKgEfN+fXvToRm5Qp9Z0JS6ykAwY5aWF62FHqF0fCjaYtmy0aHOFxff8
 ZW76ce2mzpufSAbzdPpWP/suudctafrRtT6Em7BRAe2krb28F2RVKtFH5UeL6yTm/TEDJazbQ4e
 G8P7IH/gDU7CKeiTPkDCeIn6KUwVIVmjg1/SzHsLhLs8QIK6i53zkaOhfx3HGtW3/gBgAoAV1FD
 qHdVIbWTQpQ+m9/5HQACLCI1EHIe5b8mZpRQCNCKZQFJDtFB5Qu412UTKTvGknBvWfjr/MxhcmD
 sE0/u3cuXDajl/mLY4CMaWS0sQoRikp7h+fYfnl7NLYgPeocXiFBbaNFK0oLMHRl/DQQ94hjIz
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id
 ada2fe7eead31-7dd908971a4mr53547137.22.1797635186529; 
 Fri, 18 Dec 2026 15:06:26 -0800 (PST)
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id
 ada2fe7eead31-7dd908971a4mr53513137.22.1797635186020; 
 Fri, 18 Dec 2026 15:06:26 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:06:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:54 +0200
Subject: [PATCH v16 10/70] dt-bindings: mfd: syscon: add the MSM8996 APCC
 global block
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-10-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=983;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qLxAPvJ0EpGqyBLpyvRcbXuuq2tiZ6yUV2qnKHUKSEM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwi48lcDkDUh7l3gx/XT2OW4B2MY3usiFidR
 VXSZTWP9UKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IgAKCRCLPIo+Aiko
 1apJCACX93NeZyhSbFMx6K4LWwuE5Np+DGnE+0ECIGSMOidFoApCwVh9byr85YK5VB6Mp4cFdxB
 lExs49fR3b1PK+QfUBJ3MRnKLlBuLch+1/rOh9ia37E6IylEkRKXKAXpVGQfZI7I1k+BpLmnVKq
 q5mvq1dCbAOS5ZMue57GTL9DOEx8yk2SpMJpBDakxx4D1lyQsX8OMoIGfwfsNbLs3bNASZX6dZ+
 KSZKApbxcLhD/sCPMdRkq0AeBUzK+7cSPlcz8JbYmyZ/aELx+U+m3XHfTur5D4DzRYLgEOFidxi
 SPzNkWdGzvraF7ge6AJPMNW6vCqN3PXyycQB7xuQ48pLlatc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 0AJuqCxiRlUMrv5IjdPdZDvBDRZytl5T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0cO+//BrxyPn
 h49T8KMh+FX62ETpk2UFh9pri2wxfxwb3FTCzuxgL+xNu1jl62C0LSQbs0O+dUCDC+IpUPEDNoZ
 4LLyd+Quhd7aWfyQGgwkvV6mCroyMO+b3yzJf1LNP69xzYqkcZVW4pLWVr5oJmQdxLfHH6XUB9/
 mecL7S9JisVQ4JjK4MKRb64BD2g06R42KcI1xp601VLgBjLgykv3Xkfn0cLv/4XHnLqcHYB46sp
 JPfOFm/amCMOJe+vZQTRaossCuMHI6V/nhU7oJcxHs2ghVF/6PGAL0UT5/hnTSsx00IrVBAYoIz
 QAfsqIBO/jEO5S0GM2vkBWAHPZtxxKsVfpS0Ra07nTJ6l4Sgwi06zxHdFagEvdSmfBjoedRt1R9
 cW3EPk70xUz2UhzcbpU2olg51zbqxFNQAwmpTz85D2ssksXZPjGX1HVG4ebB2TwWA8FYep6CTZf
 ckMuOEDf2LIJGXv2npQ==
X-Proofpoint-ORIG-GUID: 0AJuqCxiRlUMrv5IjdPdZDvBDRZytl5T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4qu0mObG54FW
 QjPxR4d6eKv662MiL2P3wQvStivH6kzqbj4Qzrg7DQhwXIfhOXBtpwUZDjbh2cM2UXl4RoXYoQT
 nB1/OMzKg4cH/G5iTgIAHS3EiaT+6x0=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bc73 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=6yU68FyUe7NTxhNvBrQA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092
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

The APCC global block of MSM8996 holds the array power mux and memory
accelerator selectors of the CPU subsystem, which the CPU CPR switches as
the CPU rail crosses their threshold voltages.

Document its compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..4be7edda3ff6 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -115,6 +115,7 @@ properties:
               - qcom,apq8064-mmss-sfpb
               - qcom,apq8064-sps-sic
               - qcom,msm8960-sps-sic
+              - qcom,msm8996-apcc-glb
               - qcom,msm8996-saw3-cbf
               - rockchip,px30-qos
               - rockchip,rk3036-qos

-- 
2.47.3

