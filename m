Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCD7606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XblhKLnR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCNsTUgR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED5E7113287;
	Fri, 11 Dec 2026 10:54:41 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6CD1113287
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:29 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8p5qO1483852
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=; b=XblhKLnR5F6J36g4
 yD/17u1ptuNOivGfpbCAALiLVbRpRPoroDXmTLKwjiWAQg+/Hop5Voh/Vixna/Bw
 8YWuUhCLhK1OrHClcNqhltiU7k45Z9kGpw6IbXnNHtphljRtmXUY0Y1sNr/w+hC5
 ppFQULbakayvwzNqU8fY+jl8DA99QlQMBqzvgXYL5nMEl/utyNFltrbi/db9dWir
 J7DuARLRnFYWSx8vYERnLqhxLgH5P14IXujHyXRsxElY33ffEBmzZu/ImdJVa3sQ
 lfbxnZHJUocyIE9DikFrCrNgH9Ih5jHzS0EY2dHAlCJGN1ZKYCz6RA0av3LiSGXa
 jp1zIw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgxrp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:28 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b40e7f4fa2so1192999a91.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796986468; x=1797591268;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
 b=UCNsTUgRnFlLLlontkwjE5JeVQo0YYMF5wQjg3FRD2o9MJk8oMjJtMeutErcKhuB/a
 +V1VO7gAj5QPtA3oRT3QFvPv0ki34z18F1NH5lQXKAlWkzNv5QeqAet0yTkZQuN2pGZr
 QraOUquG7QhTDdKtbfAwneCAvmzGlK5s7Vc7yFbgI2h9XWrNS+ZMrgfRRmjtLc6FnIxe
 sXEVEBTgrOhOgyAToFgvSU9er+oFEyDt3nQiXBx20Weg4YFv+iaw7GkXTfz9Vr//O6Jy
 rqJpSKEB/CXlgZehR14ZDxlzauJqzEU2DJHb2CvRhG0LQlLygDgswa3q/x3vFk7OVMjg
 Y/nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986468; x=1797591268;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
 b=XFvrOwrT/nFHDfTgp2VQ2RoZJVHrxm3OySDSyt6yxTS5KyAi94+ED42+Bu7z3/SY2U
 okP6A0jYTMJEj3r9093g3AEQRxWts4cfRW4wAxG8hJDKut9GE3M7B8CzcA7N281iz1Oh
 yac3Tz5EILcJeN56csqTxTU4Lg981deh7FcJrg03eGwOuku8YcTFEKkh06UH5Q9EZnqA
 fuF5Jo7RBfM1Zi7brYRFKlOX4Lle2opz4s+trh8rKi7pu2KGzWPNhJOLVeeVH+YJ1yJk
 gPBIgwQ72v9aIZ+ZI9NXxoxMpfkKdk5CleBiEzjoINjDSdQg6+oAuHxKPPqyVSHUGMTT
 TmjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGeUb1qOa6aiTHSxoR8dlyiwxT7iubAKt1D9IZ6312rzb1bREmTKr9OTMeMoMdy7jpUd88vdaj8gqA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEMrwoKsAPnFvTt+Cu0I6MZmpAOjkHxclPkOSFddFUC6vRrKWkt
 rpRDBZwXABeRmsY/o5uB3C5xrolO9Tr1x41heBDUuvZjAJXvXe/AIDkuJSW5CRhGn2NNKE5op2e
 Af9D0tokNGMRBtuDuLJEJuXdJySahpE7xmFlSNshE4Tk6BSk8B/YILQ5IdEZYCtX9x/mEpu4=
X-Gm-Gg: AZFdTZfUcrqlo8px93yE5GxlBnZqOuV6eo0SkuWefxw6ZlqbkOT/0BxL2LkQzUZTi1i
 Wq5QPzuRkwRW88/Ri7leRXtAUW1vjeu1IIRIGjvA9AxSZF4SADjpQPrN/zhDdV0f6m3lHv3jeFk
 Ml5wLSO6gONwP1ezdccg8xX7doltr7AcFsSeHNQFl3SpxJ7zJHbfcIYT5OLDQDkk48F0gFMYoI3
 C0HxyeB6omEvgsT83PdSKNOK/mlvkQazTvk0r+2KREjniv6eWMMF1UAvmL9Uci6WOwtApWQ3uei
 d+MXbOzWa/BqcsXPeKw3o95BGybrCbD90MrzUQ33PZVBvnzCs1cSX8eHuwXXMk/w4jvy1ejfVCo
 LdmR13mSRRkN3vFdNhsbX64JLXCkBtdHPBa2Z+rGmDGhe2JS/+pH3rFI1gnTAkUDssVd6SdlKc3
 E=
X-Received: by 2002:a17:90b:4d0a:b0:3b3:fc1f:a5ba with SMTP id
 98e67ed59e1d1-3b8ba8281f0mr1773793a91.44.1796986467633; 
 Fri, 11 Dec 2026 02:54:27 -0800 (PST)
X-Received: by 2002:a17:90b:4d0a:b0:3b3:fc1f:a5ba with SMTP id
 98e67ed59e1d1-3b8ba8281f0mr1773754a91.44.1796986467151; 
 Fri, 11 Dec 2026 02:54:27 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:54:26 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:47 +0530
Subject: [PATCH v5 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-nord-drv-dt-v5-3-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1032;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=eO/TJnZ2SIk/YJneXgxGAEfprr0DLuOEP6u+lHuvGFU=;
 b=OlX3DaQkR7kRGIUmvsO4COe8A6tjCgLpPxs+nbJqvU2NFBwbe70NiR3pwBlOcfW0jLiUxVhJy
 smy2jqy2JjjC3mVwX8+xEAlhHmcti6SQL6oUj3LqIoiehmpipnJFUFl
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: 4_HliFATf0hfjbNYZVkjI1TGspbNQriG
X-Proofpoint-ORIG-GUID: 4_HliFATf0hfjbNYZVkjI1TGspbNQriG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX9IMkAr57AORk
 Fw4iJ9IPpYJmZ4XwB05rT/9DsBNz/zTvdbqG7NA5jpkK3rqIQs+jA7l6DKnf7oDW+Vw2byhNG/t
 F5oJqqJi/8l07a8kMMlPwvBT6Cz8kWlV/qclpSNTb7fcfRL4UszASXneqj+OrrRJa7/PAfABd5g
 glAbM+tApM6i432B5CUI4oogkJx3fT2SkKkk55ablDH/KcKYiG4WAfjv7A8qd4494qFELXXXmpV
 O4i5m4ykf4n5bHVw1hE1FDEQB/1/fQa00fCBZ6L/Cxpyr5aR68HzjbTdNtDeL07anoj6+U1Aj2w
 on75HXZ8l64rZvG5rN6s2msSu7z/ETbhKPclh8q3RKKWz2M9gsxVhx5AtSMPUmir18CMIbs87+E
 wjMftYf5Uez//qirzOA30HQqQnfj+Uh71Wx235XIQyvGC/hBpSetnbkrRg2xgP7S2iFYUL+jKRc
 SMefRCFOxn9F2/DXkEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX++4uY6Ecs7EY
 DOMYDQlpHz37NvG2egfX6V5svkyC8nIqE+OP7vadNOvCgXqCM/2K5MFOgg2T8NZiBlpJnUneihV
 JSrW2m60z6WVzoLHl/kFGhMXMbTbsfA=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd664 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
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

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INF_5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index aa0cf0ec5b93..430fa02d18a7 100644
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

