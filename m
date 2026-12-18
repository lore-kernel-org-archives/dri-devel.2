Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52026606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TWuEoF13;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LitAsTR4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B42B111363D;
	Fri, 18 Dec 2026 12:36:12 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35AAB11363D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:01 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BICS3mm1633509
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=TWuEoF13/MoqouCu
 +wr+GUWsUVf4yBGkmjvlEJu3A2EsZUNURWgfzqOniv5mOncsaQPm0vdVK74MIAbG
 HeSsADDD0V+oTCcsigrn/3ELEPj60oAT5aSLm5TBFMes1YbV3jP8G/3OYVIyzvzp
 Aedf8xD/b9ndZAfBHSxeLkNyuA20jlBFq566X5jIGZ6q4OKgbG9/36lly9f4bz/4
 xjaZnPKf3K9kkrt7GnIOhqtM1w5ARrhjG+WSJXTah41+D0Cq0Co6BzvZLlaejJ8C
 87dm91Jc5MbuFrtR3fY8W5SkEdSQLvZYh7xhob0XN9aVkBzXCIIYsLxmLJCrthsk
 a402ow==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r1bt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:00 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b960b7c547so1914197a91.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797597360; x=1798202160;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
 b=LitAsTR4Kvd1G3ni/ZKKxEdEOYTslv4ukC3SDtMeSRN9mTVDR7juPGLHyBk6A6vLKb
 mqRb6O4r1uuRI5CMDKGgn8ppdc0h1lBa5mne8dbu2sygLqlc7QySLjpfswBmb1YayoVS
 eK+RlPQhJsdO8EDOvUuUQ2EA/3u7m7SK7KAIKUt8zhWqC7pie39NRNtaxof1fpEZRIF0
 mhFSr0sdttthGkwsxjJ3lTziwb2w42poM9YqUJyxJdDmF44mHLg5iFS2tn5vmhYeWeK4
 9uACJAh/mJRPVzXxFNzLSdnueB8p+AXKBezvSFU4nj/Y4kNxCjbo7H55JWm/VwzEzxJk
 l2mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797597360; x=1798202160;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
 b=qz2LzIOADfa3Acl8Ci+BlLpnrhLQU1rXJ1rVaiXsmN7ibN8qCYi+30Z1DjCHxVDA+u
 TaUXXXEOHWLD+vEG2Igm71S3j1o4QTqjsz7tV0oILxSOKEaVfTh6QhvX5fiJQ+0XNrL8
 RvkCr9vp0X8RapmlHn5nRi4ZCAO82hKlFgPykY9bmZDfrRd/aO3FCaYdlNrL5wGkOLj2
 EqBW/3HQvVKdX+Tae0NwatpuZr02gLK3Q9lLqvJDqGA3LuPNpPCK91/I5iBQWX8iqIvs
 OWGTGWaDocPKERrDCkcbcXjEVuLFCdhboB2an5GG/nL78mimwAEiLjh0JyZIe0Jcs5Uj
 WUQg==
X-Forwarded-Encrypted: i=1;
 AL+hErGpAz4fgru9sxsYi4gyjMtJOVHtAYGBJbAklsVi8uiGDS07HDqESZBjnCB60kbOBOkkT7DigYWc7a0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGpq2zcj4wCElq836j/y8kfuJCaZRjlj3X+5Plvyo8TgDAEJXKR
 rjEJL6Z4QIdksyRLFuUt97nY54+MTQuY12EYiNR9Inw+t48m68bd20s6Bz5qndhF5hZepBfzmRH
 QxkfjgtrG3soBFJ1jtO3PyDdcvz3EDfwSGsYStymiITSZVNu/UIZFTNsrsW+gsqbNZmRJW1U=
X-Gm-Gg: AZFdTZevjtLye7rO9zI8gPUe0yI8xETxHq5edUt9lgHeOUxx5gO3ML1I6T2mnWv4wg+
 Ghrc+eThBqZww6rz6X6W85V5gGLVy2+xDSwi+4cW0nF3ikSeGjNVmTj+qQj9LWXMvjiyuiylCD8
 qhCVrZe/Ia4hxvabWLorD4tL+ULftkAuIOI/J8oqSUnMzrNSdRGt6qaTNea5/SAmQ+tO+NevM2Z
 k6vp89ySxhuXSBR4+dti5QOvVIMDuBSMkkwI/7tDde5qyrNmC1bGUn0q+QiNCpsLaeu7+bRk56+
 f75oWeI9cbyENpvq6rxp7D41BMgyox6jBgcQyGZ6RBBYB3/Tz3tmuxsY7OJWBWtfIf2J4IdRmjn
 KlKs5XoSqqixwHx+h0UpHJezr2IkAR+ZRP0EHOkX0orrhdmdflH3+FjFGJ2hxZSyecdjKnpt/Cs
 crCU5kDu1G0KY=
X-Received: by 2002:a17:90b:2805:b0:3b3:b92a:aff9 with SMTP id
 98e67ed59e1d1-3b9702df4femr4627908a91.56.1797597360039; 
 Fri, 18 Dec 2026 04:36:00 -0800 (PST)
X-Received: by 2002:a17:90b:2805:b0:3b3:b92a:aff9 with SMTP id
 98e67ed59e1d1-3b9702df4femr4627857a91.56.1797597359394; 
 Fri, 18 Dec 2026 04:35:59 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.35.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 04:35:58 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:36 +0530
Subject: [PATCH v6 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v6-1-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=FipNF8DV278DQC4VC3rg/RWiuRHoSFTNzMjMXwS/K2Y1I6Wil5o0tWlNGePSd3EZA7iXJ12WW
 1MhhBKrzrQ+C/DofO0d4MFqy+NJ1Mn+3jrds2Gd2ldhLGI5g4YrZUIX
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: pPhq1ZDbHLqN7YX9yYvxnMxdGX4h7bHx
X-Proofpoint-GUID: pPhq1ZDbHLqN7YX9yYvxnMxdGX4h7bHx
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b2528b0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX1SFsremk62ny
 pRmtor+p9uK9thhjQ0I5VR699dHR3ZKPwMU9apnmaAurdjZ+SF1TRrGgiYfawC3Vs5NYCLi05c1
 oYoDwTi88ASk9Yljf2m8N517lmK8TozilcLexAQdHQVapaPIe8CeOFUQNfRfIX+adytEYCs5r4m
 dlZYqr89nzs1VYwmLNG6ygEQsdYLmcC4nv9XYg4IpsUeohzlaMe52mo2r/9C30fbTrrep7hkolu
 wHvaH9RfpRU2Gcq3+6U9IPZIXdUMEz+5iqYd9ohF0tRCrZ98refIBkIuOpgoiBpGJqhM6x/72qK
 Bnxw9f0X1ra+3T2XiABEeeNDaAUVs0SqziRzhlA3rKK743TfGzotGNyBQU/Vr3rbairowQO/nbG
 SRsmnOkm2F51xgnianAbxcATLpfh/CW50XEbz5S5K+4YQBrqTvnzO9CaWJRpGV9/odztP3YOJdj
 XAl8GBXt5xpkZp3bnXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX/GT3UoI9RogB
 X9lmhhQn3UreM9NnYe20vc72PCDNwLVqoKDKMYjB4b/QB516sUv2GhZLI2H3JJAoQy8BrCsj16W
 kHv5EbiG0MEUSG108TPQtnEAcnNnHc4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050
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

Nord relocates several PHY/QSERDES registers relative to existing
SoCs, so it cannot reuse an existing compatible. Add qcom,nord-dp-phy
to the compatible list. Nord also needs a dedicated ref clock besides
aux and cfg_ahb, so add it to the allOf condition that requires
three clocks (aux, cfg_ahb, ref).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
index 0bf8bf4f66ac..0ff07ddcb76f 100644
--- a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-dp-phy
+          - qcom,nord-dp-phy
           - qcom,sa8775p-edp-phy
           - qcom,sc7280-edp-phy
           - qcom,sc8180x-edp-phy
@@ -74,6 +75,7 @@ allOf:
         compatible:
           enum:
             - qcom,glymur-dp-phy
+            - qcom,nord-dp-phy
             - qcom,sa8775p-edp-phy
             - qcom,x1e80100-dp-phy
     then:

-- 
2.34.1

