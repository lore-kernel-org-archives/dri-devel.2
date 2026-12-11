Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93169606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8TGEfhH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MvCFSIaF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB0BD1131D1;
	Fri, 11 Dec 2026 10:54:24 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A72621131D1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:13 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pnIu904599
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=j8TGEfhHSoSP+VaW
 sBJ/e1LvzumQkMMunICGovhsmINh2aL/UXLgGarFoK55WMGQYpESA8EHR/1VyAX2
 M9XHx5CICorNILmT8eAIW4+6eZhKrcYBlRjbvfqsi18OcVVHWqKTkicX/kvOig68
 dJB5EXrsnOn3Q6Xot77tqEkVVlwX//ui5giUDP0czF1XwQlZxkhSZYn7dbP6E8eI
 642Zngmos7FGROth+hgW8/RiC0GsWooZt62B9CQJgS8o/RvxuHpDNBp+hG9t9hYY
 CFX7gfWt3vlTzpHJb/jyQe/8g/Y5H9poh2SA1/UIpNrUTepeGNrYhkrOY3Hvfw4R
 4vTxqA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa3hh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:12 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b626b43b1dso676620a91.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796986451; x=1797591251;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
 b=MvCFSIaFaXa+8VyHHTHxDBU4VpXe7rFCmS/U7yH5jayctBUKIPXp8x2YYLqKvxYrS7
 GLvWfVPyVMyzJaKFYNl4TJD7zds9pzfSyDkYdfqGG78jlAeJ/0No1NCeiP2r0ObNNNWo
 rHmY8ASEeQWo937NdyrtSAeRIMkw6qn3DkxrATwCPw2jyQ0bL2mPMsnFGw3ky7yturO8
 OJKf5Y+fNC4WTziO+1490MfqClY8WiEe+GJT+Q7VfqmPZrLH37ujg6ewPAzPCxzJM1ao
 t6dveoDzA4WEE8lwJqcTc+0Qdkm0ajnRBS+4Nc1bR5+2f3hzOiNlJFVNCx7UEluvDBPs
 mvKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986451; x=1797591251;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
 b=O7ZQWfK37jF9ILCwVVsxy15NY6lXN9kOyQ2jfwuoJNjpJcsWTrLPuIvTUnNpCH9jE3
 FuJx+t8YF2Xte/1ZuEzOcZBBTgWf4jIhujsBBF0oSQf4RrTjYgQSOiJEXJN8IKvlVFOX
 Fq7eJf0S10ktD3K5Apm70hjLCI8nhau1SuK6oYNqfO5qYFKtfrSIb+Rz5crYQ6yvdmHn
 UJKoujUyKNJN98EqOo3l2NDsVHWpJg0m4LqBJJtBY5QR1U7BtPjfLPyynIQuEv9X3W+Q
 xEvyCKXuZ6CPeoF2WZjfkaFyyivzgd8CmBBxR31hSnd0IkAPAL63MuRqtJuGmUuaPSQc
 7nXA==
X-Forwarded-Encrypted: i=1;
 AL+hErEvA6xcNvc+U/r91YSAWgIKixBwn31jDuRi80xVHNipRo97LNN9U22QPcm9b/dji+kcK2JwKtvamZ0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGkPms4aegzU+nA2zpDRLljPouNWLD/lshIzd0tdVIXqZ12YTwU
 vODQ0bMdFeO7QnNxMGHgNLm5E+cSCrzmT2bh3NY0Y3d2ffvzNuJ4D3ERs1CHu8aJ5q6zCod+nCK
 mO542eTjwfMY30ObGdmdyDjAuywKVU/3Pz8u6OlQpnORmW/tJ3hrrwNrdt+Er0wGCO3C7yL4=
X-Gm-Gg: AZFdTZd7sywDAmVQJARQQaBTgheTuFdxod6/BDRE9Nbo7HtDKvqEGcbhDODBgARUyK9
 x6VbsqLeizddUSpveEDXvL3le5Ixk4DAdoTuRoQFxAX/AfrlOdTCJ93T30lbXlBI4+wCUaUJ5iz
 d5RqJNjgt8340MO79iyKWYqPsvq5EQxmJHLZj9VhRmLtgPpIgGATMfUKgUcVSewqjWDlu+CRcC1
 EAYue4TcViIy1Y2l06IfEMlxkPD/MIwcBl5caehmyPaPse3Tdn5yzkPP28E4ElmBXcPN4BUPuPv
 jnjY0m0fBI0Z6kjvdzUYbdC/WiDlh0Lzhk1llGnQ7k0XQtMfI2dgrWOoPJzHW3yaRRYPIMITtK0
 BF9aaD/aHgt4W/qPRauJZFl60j1DHXENxZCXVt2GtmvHSDXAwZJhcGCJPQCFIvjaOpSgf4uv107
 Q=
X-Received: by 2002:a17:90b:2248:b0:3a0:d82b:237b with SMTP id
 98e67ed59e1d1-3b8c2fbfe2dmr736085a91.25.1796986451155; 
 Fri, 11 Dec 2026 02:54:11 -0800 (PST)
X-Received: by 2002:a17:90b:2248:b0:3a0:d82b:237b with SMTP id
 98e67ed59e1d1-3b8c2fbfe2dmr736058a91.25.1796986450676; 
 Fri, 11 Dec 2026 02:54:10 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:54:10 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:45 +0530
Subject: [PATCH v5 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-nord-drv-dt-v5-1-e33a86730caa@oss.qualcomm.com>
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
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=wyHN32OxiJFW9qc2FhCg9yD0JZVS04cib3/J63OZDhCC8f8ViFp8dKNqExh481k4+ypzJppT5
 VMO5JOG/RzBAcL8T2QIJ7nt1hG2LVWrqVobf4s3sEV7N4NHriJGV0oP
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX8Qw4OjDq2D/9
 QHk7sCkt3tsFOgyRZY1GYjCkzB7rifwxJlfNOdiYiF8k4QZvDNwMFB3sAgtSd7nCRRDtrQGAcx2
 GDuWh2zwpdN7aN7hcBxeNHj7ozoGkBc=
X-Proofpoint-GUID: HQlpmtvgQFkAgjtdQFY7Xd-QH5JRNJSy
X-Proofpoint-ORIG-GUID: HQlpmtvgQFkAgjtdQFY7Xd-QH5JRNJSy
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd654 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX7xu6Lo2b3GML
 XruNx1mQDtcH9ZrR1Gi6Vgmn7sWUgOIz2BhY0y+aehbOf2icvIzI+0ngwnJVNcUHQkDEfHBoy4Y
 quK298QB9ferWDmuX3qBaIvgZbfiZJGpiVQr4ovLX0vkIGNJOVWzuRa5HCjJhvJZe2MuV2GTVpK
 fwd3zgVVPk3+f+3NPs9+MEHniNYxRFSZCZdAPy4Vfjbr4XOush8U7wt6DsLI0231nrsRJVJiKsn
 jXsRqT29+hZS13UJGUPZ9cdy+jwHe5ns++qNWz+saW81HZtQ/iV5pX01HnMr9p/Im0l0w1xVH+i
 +ltZYlN57jZGQ7MunHpaxErObAMrPzWr6NhXJHhyM4lb2k09FzvxwAVetPlzrbyQwkMkEu+WBZy
 xs7QoDBi0p5WaFGA5Ldc1Y40z77DAVPDSAAX2qcOrEeE+lfYgmv4uuu0cR4Tv6qEP+8wntijr1k
 r02uUCMlAgCVNwVJY+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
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

