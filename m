Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAE8606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VWOA/8bi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LCZ/eOMx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E70C113697;
	Fri, 18 Dec 2026 13:09:24 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDC0311369D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:12 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfsmA2436770
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=; b=VWOA/8biRCLF2Y3p
 j3+k9A+S5OmST6BJOUVPA+Y+BoCrNEixePsp0iAwRWKdi7un+XsGc4Qx4WIliaV8
 OOFuJhTu04j/jOWuBYsKb0WXqCSi0U/urs1V72jKALAZs1KlaUI4Jz+uzuwO/8m5
 Nvsz6rhM794QEOq+0QIT4Q/k0OKJ3YaW7vGoRWY/LwMgzJd0ZiS4p2cGPsR8vtQC
 zw2G0b1l9LUCPq1DHmydQEZ4XNQH9klu5zs3VwmytKh5tOdgjYbDimJ43XrlDUt9
 CBQt4LA5nrLEtAH4dtFB3LW1pww+VFOcxpVLYW39J6c4Fji3A4uOQRpyV1qWnjaZ
 MEtbuw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2rpr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:12 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e052d513b9so1452104b3a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797599352; x=1798204152;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
 b=LCZ/eOMxJV09u13SIwNDgnJ5NlQfs8kLYfsCGSN8bw1pT7D6p+3IeFn6kvYy0yabH/
 1PNVYkywsrAMpFrO1Gtl0bP9HcgM5z43PP8TTkRwTh/P8tbcWQHKz3rNlF9t8ZT6MrFj
 wykFuIpoO+0hLElNjDK5WcZUJMitp3+8mQ++plDMv6AG867D9k/Ezmbm/oiiY0omErhQ
 ENcKbhueDDHCQ4A1V605eR/CcDN+cBLMH01ly+CV75yp+44B5xGqwvkc1iCUNYEa+Po0
 hLOzV6E8BgUfnZVWAbJN9AuBbU/GDVduOyEHnxlA/maN0d5CeB2jfyatGm+sReNqVA9z
 2lPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599352; x=1798204152;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
 b=jh7Iwfhz4m45LpKEMPCKAJg+Row4ip0AsuqG0+/Bnr0sb/6CJsfHDrz7yDNXzZbNir
 8rnHDBhmEyV8e6V1SYzQ8XPxF7+wXRU9McHsD355HbbejvR/FvSNBd9DCaWDrRoZgCam
 uegoDMS52XjfuncU7/BN4bRZxhmhAV+DIozlfFuQmcMdEtMHk0DxuxXBWGRoId08cN0l
 c7rb/ABfb9BsfWxk2wzm+dfo+1Bf54wJujr4uVOIq0opANYoHW0cEwtGwklajMA4jYy8
 e6Bxj47eILZqgr2JYVbCGHsJuQgYjgYrgzIngtlLByjKVcQyzZX0AM4zb2yAMzkfbwRH
 ViGg==
X-Forwarded-Encrypted: i=1;
 AL+hErGLTTyT7m/HI5S2qlmZ2xjw+ML0XetF8GWFjrgIf1XDrczAqLNaj6FJXqyVkUuJATWi10LemSZs6hc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF81hAW13VzqfFRvikhV+T+wfvk6mjqFlh32nTfse6d0CoHhb1k
 8FCkaIdy7LaLur3iM77LvlKznwZ8E6nHPKrnS8J8kMb9T56cbUH/G/qMEdcUK/BdSBZgDNsQiuC
 85YS+exDJukgwWfKcnFPCA468VrW0h0fh6qB85plYbJ0akj9kBUxiVESEfmux525ZRGHLHnc=
X-Gm-Gg: AZFdTZf6jujDludm+8lPcgrQpHQgFhX4a8fl6vtDud77LgJ3pBIgQm4PiDD7l8vaJ3Y
 58dAQ30lZrG7FgX2RMS5SRJRfxBhLKfN6s4Sx56f+p5y5lbE0Gg+iBUw/TV4gxyicZT824H55eP
 58F8xgfhQi1UqIZTlea/LYBcr7+P0qYoneuzojh0NVzp8OPmUQrmhWlyw1AXBbPfXp2fjGbd24o
 xLQH6KIccXmmi73bNZ1dO24EbHYpFYRQ7sYT60SKSPl4uRPVTpUDQeolWqJXllbbCfNkRL53mKb
 8HkSkQb66vZjDnZIfgLgQOhy7uW2bEVS3D0n8YQhYLIuj3ZWH83oYUDtfnt58UmP7DqzteCXWSc
 GgUEjOONE9CbB7eZHWooIDmJ/4xiPxxF8ai65T080TX4/DiBxvrVkI0Lx501y0VWqL6UNXNkoxM
 4YK2Z4qmQysH0=
X-Received: by 2002:a05:6a00:14c4:b0:8e1:1559:8fb8 with SMTP id
 d2e1a72fcca58-8f20ff3da8dmr4462235b3a.18.1797599351481; 
 Fri, 18 Dec 2026 05:09:11 -0800 (PST)
X-Received: by 2002:a05:6a00:14c4:b0:8e1:1559:8fb8 with SMTP id
 d2e1a72fcca58-8f20ff3da8dmr4462206b3a.18.1797599351001; 
 Fri, 18 Dec 2026 05:09:11 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:09:10 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:34 +0530
Subject: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1033;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=97GWNP4IQ7JtTDZlSHIiENcj1pqRVEarHw2QvPKT/b4=;
 b=ZC5xuc2ElsKhKXm41ptB/+JUbS71ki4ZN4lrAVwq7mvOGWBL8REqb7u5vcdPGot72Mec0A9VX
 OmbKwG3QaWRANdunFvW7WF9w3//U8StrBMYcjKUyA+RaitQwEEkdhhk
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b253078 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX9COi8IksA6Jp
 RakDlaRCjXtLdYhZNq8qu3B1jkASJ7mZNPC4Epx3mRMGtXIboGRQsbDag+VV1vIJKLm1aGZnhGv
 aECTZxI5Vl6wzvmd4J3/PxvfVHMhQrLlZKV5l5yaP2MlELND8XxjN1H6BOWCXTwP2zXMdZScCgY
 32kb2ZuYAb6LOq8xcUF1uloO3yJjGkALJI9W/VWd8r8/EpLi3BHui9nPGlmZ1woUamHMtMWTnIa
 pXrO77tlF5Uc442k3JGInHVFntq4dBc9FCi09PXpC8aO0N9HPJ1/aVx7K3XGgXbKcJKyNkrs+61
 OiBStDyK9x1wC7hKPmrjfZlAMSn9BxcBtiA6MneMtIzGHbYYyD8n2s6wXNjD7LAd+ld+gJ+moAR
 feohcAK7z9bFAJ2xXPmSY3AVcvT8mjj+PdqlM4vFd0KogWFPdluYp49WAJlB1pMl6zGE1KtYsp2
 S0fmWVU9nBkipRhgmTA==
X-Proofpoint-ORIG-GUID: UmDQ3fd66FpWP6QMWTMW2xDYhPtmTMMz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXzCkM/0Nmqk9O
 ILnxoEFqiesfMvgY3Vs8QTdAC39v3s16HYhlGX4r/nSaeADD6hdq1nUIIjMOqmcjPDjIu2Sz+/I
 VHqqi9cWyGrhS2j6rOtzGHkUFh1zd6I=
X-Proofpoint-GUID: UmDQ3fd66FpWP6QMWTMW2xDYhPtmTMMz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052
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

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index fc19bedfbc0a..a77d3b887fa6 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
@@ -19,6 +19,7 @@ properties:
           - qcom,glymur-dpu
           - qcom,kaanapali-dpu
           - qcom,milos-dpu
+          - qcom,nord-dpu
           - qcom,sa8775p-dpu
           - qcom,sm8650-dpu
           - qcom,sm8750-dpu

-- 
2.34.1

