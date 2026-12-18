Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8632D606A6B4
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M9Sk4UT5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnWb4Sa6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC09910F1C3;
	Fri, 18 Dec 2026 13:09:06 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0ADD010F1C3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:08:56 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BICbGeO303322
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:08:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=M9Sk4UT5J704nv/R
 fLvqv4Aq/dqLaqiTko1sf/1dKeETeaxKv7TifGaveqylu9tjdUFfXcRIpz+3bjz5
 s1WWnmY3PpvUhl8SchrRFMbPVPbHai+NufgHSw0uQEtAPIWqY5MQ6FSc7AQosmqr
 cJaxHTx/jBiDI78PbGPlJ89OPO6HCLgWHVgUlM/jtEjFN8WU4KK2gn4N4CckgM2G
 QyZkadPJHDWEis+U6RNBLHZ/hiY9a0ASy7ECWu8Ckp3psTO5xQq+LccGn5p32YHd
 jC6ZKLcDr5lskgdlsLrsRhwxkjQffV5ggzsUf/yJZfUFBIC+Jz+itm5VpORJj9zO
 4xVxBQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e046u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:08:55 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8f238eedbceso468111b3a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797599335; x=1798204135;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
 b=FnWb4Sa6idTdnwlerpzyVvLTCz1v7IoTrGy6G5t2JtH9F29cjb98Sswr0WLOAYIkSi
 KHQ3TKpZtkTuPGXfaIglSdclZ7BY08Wz6hW+Lg/WUZXO5lX7t8H8akaM8qK8axzFWk1k
 U1m+du48k7CpKOAcZHQY/tZPvMxxXARPsgZMB2dmPcXNXCbSA9e398WKOp+SGpO/f6Xv
 yarOrBFu1Skfm48Vcfq53OatMuFmkczFjFgNP7zxRUuaGM/y6xiuuxfqap7YmPIdMgpF
 NdXJ1MHjGNvGRzvonU8RTqk8rsOtiPOaX1iY4Aun8necw/JIy7wYnjuHW7E58uHRxsEq
 sciA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599335; x=1798204135;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
 b=dPOiVtU/VSM5NWmyPcDeAuQnIRQ5Y+ja35RKNxyw+Bqo0mfjTXkOTNLNwieQ+tGJ6Q
 O9fRHZFK84L6ewW3UsAYE8vTaAqW/uRPI4VhrKeUHblN/K30SqzE61AyHWOmLicNqOON
 khlkzsrbOLBo+PZEDGcW+mzQJWR4GMUYrxlT6C21PnosogxA/Q7pUKJAkBheRBwkYSdk
 987VUZVXFzAH/SGF2yqrzdC2uRqYbEWLiVa/GatG+IIRXKfgCu47x9jI4MG+oU9B9cTg
 Ry8a4pdfAmKu5H6zKCBVlXPngyWT+UaMASIy6Dez37dwiX5adqJIMtJ3YTPUBUaGxu7o
 JgSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHX2vnbaGbZS/uyBYmd7von6+CT+2iPE5q8lD8LVG2hXl17/HRymGTn+Mo62oPn2LSjrEKZ0km5toY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGBojQKGSP1mGUvD4vxgQb41fNN3lsyNawIGzIFC+0tbjSFcF5S
 mSiuHzHRaoP5pQ49lzxZIHth0M482Vk4zrszEL0xd7oLMPXUC99jLf4WAQDvruloLAd8Nnkyehh
 ekJMiL1ZG8au4Ootuf55hRMKdxZBeVqxbNVdrN9TR1LzFJSV2oto2kf4eGyq/0C3IGON8tSs=
X-Gm-Gg: AZFdTZeNaL7GFKpPMHHhBa5y15oqJ4ud6GBC8+xhlJlrOoMB1r+sntH4lo0rBo6C9LQ
 PGcE+XhqlUhTJRd+6lsl4nBd3QebS9qg5KWGggZihLyqp9LWQukbzulkNrsRl2mwwiFwNjkxSuH
 Qd+VkX9annWn4b6V2+rG6SuQqzNPJC1FcQ0iCRXRCYVlM6ktLTBEAuzB/qeDyxMW6aS7uuR709B
 mNHwIdwuo06aux470ugYE0r8tU2TPRQNa0zAdrApUUaEu3UgXzHA4+F/yFxXuzWn9b4oYdE2qrr
 tiicj03+ODc2l5DVR0jSbKi6gHfZ7rCTJURECb/QmSwAyEGch9y3U2FH8UQvRMAC31C/mahVlg1
 rNbN4kePZop9xVwSYN7GuCVw2VMrISAM9BFgieJa84zeO2oFY4plPVFNhJF82boE/OgRMDxJ2e5
 /LlUCOgRk7+B0=
X-Received: by 2002:a05:6a00:3c88:b0:8e1:5e28:e062 with SMTP id
 d2e1a72fcca58-8f2124b3241mr4408761b3a.56.1797599334763; 
 Fri, 18 Dec 2026 05:08:54 -0800 (PST)
X-Received: by 2002:a05:6a00:3c88:b0:8e1:5e28:e062 with SMTP id
 d2e1a72fcca58-8f2124b3241mr4408703b3a.56.1797599334231; 
 Fri, 18 Dec 2026 05:08:54 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.08.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:08:53 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:32 +0530
Subject: [PATCH v7 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v7-1-4c8863a69d98@oss.qualcomm.com>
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
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=gTh+LSLQdx/6LcHTICqQO6787FPKzMSCweMmzHZTv7DQxaEXb3LbUjhaeFLkQ/OhqEBVVnUTX
 38IvtH6tStPDp6oAGF+oa92HpjUAL34bg7lQLuMblh2DYzpEioVBfSL
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b253067 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: j8FKZMtJsx33DnGPmsrEKd_xOPJJvpW5
X-Proofpoint-ORIG-GUID: j8FKZMtJsx33DnGPmsrEKd_xOPJJvpW5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX/vE7PZzzs2Tb
 ptRfY53Wc0vZo5rBMDbyF5G2OTV4lheosHV9RGyj2QzC4GluopMauhbHXDEOVX7KlDPDnY6BUw5
 wWbtf/zUkJfIPoSeD2MZSPdyOL2j5qzRoI/teYBWwy0N+uRZ2S5gi9h+RM52uo5NHpXB2QgrANW
 A7goL/vgzN17jVcfsRI5hxGrQGgmy6jN/+rekacLT/HFwkaRNrNDREHa+t9+aRMPfO1lQjWX6vG
 UkckbElhcY2jJyq158qAboquOl3jKA367ro3ZHmIK3T8rOKy4THvpfTxP5P/KvWnOKAZEVwvDZK
 XxAvXHYu9YkVWRaEUSy2iy3mKTM5tenxRDwvA9h2JLJAmTHzlJyu+7CF7/6LmpqXLWlq9m6gQtY
 wR97Qs4XQcWfBziTngEVifvpGydwvWd1uTdS6I3kSIZXU4Vzg+mxy1gozZSHpZNCy/5RB1llBVE
 og46ht7a/hsBeaqSc1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX3IFt/4pFuXs4
 TAJ455q9ah3lwGPDP1Ohs8jIIMh81MsLTyHNz0RTB9FW8JdKE18+9OoYhU/IUeD78wj8iaFCswt
 rave2S6mFH6Sk7QrmWpzvSMGIUAVy5c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

