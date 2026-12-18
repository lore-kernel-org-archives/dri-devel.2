Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7C9606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XgLd9ksp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnMuFduD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE45B11364E;
	Fri, 18 Dec 2026 12:36:29 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 084FB11364E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:18 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfjwE3727253
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=; b=XgLd9kspTgp+B6xO
 fFz92Nde02KXfw7FQ2UcnyYwqnxOna+bpPzH/FQbj1A7RtMmFKPhWkixO6J7PeFW
 Es2X0TQS+2bqCPGaLqQhjv4Cmg8rJt8LqHGEzznPfCOEK5+/Xbiiz4pe4ymIxfZf
 EYmdKIqpb7WtJiZrAaibBii1rPLpzfW9X+pLSN3kyG5fenZBGJHtjjFejPolZ2Po
 xfPQQjadnrQlSoEHeYfbHDAL59fIpzD/E93u88DOiaExfkUqZaW3wwYhTcs4mY3c
 53iQt/9tpEEkDF1bNw7EciITmhkrf2tdKciv1736SAvK8Y8T7b/2HtmvlxGts/Ev
 5bOakA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9fpj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:17 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b505a2bb1cso1778984a91.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797597377; x=1798202177;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
 b=XnMuFduDVk5OMcJRds0qBIgCZGTiFpWNRYFYEnwlff5frcfxoThl0DhaWyMcok4275
 xxOnyD50vzXOQN0ucflxhBftkiFVsjltf3lCVG8bvy3hNU7f8Qb041tq4e+ow4d2G2ee
 AEQkGFK85VnM5gbw/mjsmw80zQVtt2bljbaDe1OUfhcxkc1XEGtGorCzbTUE9Ddnrftg
 5rphIX8h4eDy9cKHCPJpgGDQTAuEPvjVMNd2Gr4TsksAMzElcOTTrPJXWF8ikngRRmny
 hRd/mOnfUz2Ly9gILEQPNNXnXNYmt0aUwf9MKrHpbJBKFhuDhSsaWymjrtIAJI5vTgHP
 wBpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797597377; x=1798202177;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
 b=SefVoQD+pDsXF2TpsDUa+ZW2cwX1pxcewOpfREFDS1LZWxxv6oiYcbOK6gkwCL9W/Q
 5gjIDOtfLbxeYDkDPPJFm7BxWn29/8E88fJtBWXE1p0FggSTIA/jj2tKwlnjnLPPra0N
 mFJXgM+jbYPlmleeTE7dv/1umzk0zV8CkIbfvKTmestCkH+rdqt1sbRTbv3PUpGojzt3
 R+3vI66eYdj0kdt1At08QHJLswWB8Y3rIZaIiOXYmSaYjC43quTurO8TKFExrlZW/xBk
 OtHDAZcMfv23AJ3g0FmCUlrCbGXnijBZjhZksYLWTqbYDG3jCc3OYcDKpCtVe2DH9zin
 XgWw==
X-Forwarded-Encrypted: i=1;
 AL+hErFtfOAY5cZ8KEBFSZAvSPZqxUBqIXx9ACxlhWaKJI/4dmD4PeWWODB2rBXlqbwosp/98Crk+vM2erI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEVs/8jn+ddhsFPzJu3e+QZmFp7dB/3E+M5LPzfu7Y4SCq677k1
 v4XyZ7iDsHhXuv44/IMnyTZC9tcs82HBulUF+Kd2GmBPPlIEVxKesXq+kcABWcZ95rJxq23cCJr
 vWoTeu9p/yKGXEvASs7WCNX58KyGHC7hTOvwcWEvKFxEcYpwMluu5gNMwKXVdGvPELwogi/E=
X-Gm-Gg: AZFdTZdV1faxNqEClX8LX0TT9NZEcykbC+p1/D/h7VqRpcDE+KLLxFOD0lMfdq4j5hE
 Dt21R+R5O0otOp1VmfKR5/cAsq7ZVEzr9Iwy5Io5x8S/ckFeqLC4Io5WVYR1dBd1llBnheaQtNZ
 xH+44KcyDDK2U9LPiJ9i1Mc9M4EMxIkKOV84VYzLubkSyBzSGzJPDZChE6s/n6gwgS7SKV9IaD5
 dALTZPQjYFcslmgooVFx0gVTFi8hVeYOI01UGdiu9Oz5w1RQ5WgK4iaBrqoiKPvkNjtpOO46Sp/
 kRXRML8ZQb2FBb0hdLH8DL1Etrh8nSnxWur7IfDDIL/d6eR/IAYa4OXripKjqlwco7/UMsL2kSg
 RU2913tfYs/bpugfFH5dUkhHfUkdxv+6d0LcM+O6F1tmF38jbSbaUCGfUftT3yDPk9rtsu5ROgi
 MnNG++4J6j1qQ=
X-Received: by 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id
 98e67ed59e1d1-3b9701fbfdamr3525414a91.23.1797597376739; 
 Fri, 18 Dec 2026 04:36:16 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id
 98e67ed59e1d1-3b9701fbfdamr3525384a91.23.1797597376140; 
 Fri, 18 Dec 2026 04:36:16 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 04:36:15 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:38 +0530
Subject: [PATCH v6 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v6-3-ee40272a9c80@oss.qualcomm.com>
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
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1033;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=97GWNP4IQ7JtTDZlSHIiENcj1pqRVEarHw2QvPKT/b4=;
 b=vWZ0NdCD4rhYu1UVY7bJSMcJQHwT3IuVq+xs8xoP9oBp1u6NZ8OkUki0j3ubH25BPL/g3SlD6
 x1FUp4cOHhBD/OItgCgyoxLc4eEM7SKb1f9y9uB62jSGpi6BRM6aLxV
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX03GUqdGinpIa
 ZVHc7DymBKBzdFDaHzZEZqHbI8E3CANHSbx5uHEnoEY9pSQYVYbTV2sjvs3UUDOO9H8aoUGAZrT
 NlIDsu9R89baliIFF1iPZwBrmhfGG7mWPYJjONj5PRfeyF7h4DbyHqa74gCWgFoZJySdGUCS1HU
 rMH9A5ndQV3ZZignV1RvxzQD4hfIj7+oLYT1AhMF1U4mZNxK8H9VgNotA7XZkJwxLQ5q7jJFGNF
 d7UG3M/A1o4jBmOI6WkO5FiBn6nX9ixMOrwVHvNHfDcTF56rV/JfS78E41ZjqTltKHt4U7TvEDK
 ScPwFMUYxxov/hASjyX7Rw55nNxX10nCxJCXCXGiLASIoF33oEHAdlOysj2SpoDAF5VX//99YA1
 8V6GlHZBrb+7UYoOWVcXSqXf7QQavHX1sJ4IR3ID8VctnVWEG+VGZvTEA/CNXKOOC+JgwlxQXk/
 qERdop3bPosnTfvHssA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b2528c1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: VRklRPcb8F_DrDp298nOihqixRuhLhmq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXx77gYOyKQg4P
 RvYd9AowODkNBHLclUQhenwyRbvFh632vymd35/fJtQSQeMP3VUVsaxpuBbPmjj6F/Moc3vWpOn
 rABpKpt5muVcoOqX3t9ggSFXDzobpcE=
X-Proofpoint-GUID: VRklRPcb8F_DrDp298nOihqixRuhLhmq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050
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

