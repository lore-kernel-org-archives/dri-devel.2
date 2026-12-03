Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD80606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdxrF85s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g37uW7l7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF36C10E545;
	Thu,  3 Dec 2026 10:37:08 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8652B10E55B
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:36:57 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AGeZt2692464
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 10:36:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=; b=QdxrF85sXxP/ANeE
 rKMCx+62k3+O+jwhrv3wD3YmGIwm229FctXwykqqvHYY2sx6oYQzW+v2tmMf+zAM
 UkwHo5GOsX0wPrx2+gDa6w6J6flVx4GdYe8xLa8mTV32Fp3x5gPBtLfpGlNN6Jlu
 2qzYOTpdJsSkSZDEzd81Vy4P2pszRQtxtDqK03DLJNygWVqII7/h/FAArC0SGDD+
 jzHM4TQBph6HZsMaFeHJL8pzlmeQQBAfHafYP9pKaRZMP7fX26QAxgudGWoVNb7C
 HdmZbJTX47jjYZcGafvp+WegUR1Ss+wFXNAbvXBYUXMXVs/ewKLef9pvs+IfyIWM
 S+ONrA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9arm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 10:36:56 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-89e05d31e54so10311920b3a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796294216; x=1796899016;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
 b=g37uW7l74a7wn2slH2D7D66qbHI9CXgrNlkMxvDTbDWgwOl+0Vd1VJc9yJ4bk4/A0X
 dKELaPfyb5ikssLQjHGak3sp1FgcnvN5VLU/bNOdeHSWSZKQ07P6iU0StO5zG5PEmU58
 fvbQHu4WUiyIW+kE7hi5XMOgu2K52gJBp2TV+GcsJ4qKJqJnQbMBV0ALD3NIpd5gnfZx
 JatyIr1NMXnM31RuaGWlClMZzo2rTdbjsQVcKPEEp3Kww4v5vRj8KSgz/0Xfb/b03k8A
 NkA/08Iiy5F1ezLAp9th3Y/JWZpBdGhfJmFjeyTr8tVx/G/eXRUCCrIToF+wgvHbdU0w
 gCJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294216; x=1796899016;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
 b=u0UauwsM61/JZFaDfqre6X9JpRr3AMkYDRBSFCAFRcnNWQyIEdSoRkQyXgyjmw7SKE
 ctyRo3+evOPcK0dXJ1gVLPeNIcCkkrbbWAVGWZrghexGHH/DLHEolT6lxW8OiF5t0BWK
 oCAVUZkyFR7zUuhL7lJ0oIAFOYR8Dj4cJjwzzsiO/Pw0gk40e/sMViUXsL7qGlxjQ6Uw
 3/27n0d2stDhgqr17aHRPwmFFeS9N6FqHTkTQuTvJ89epkVXHT70Hb/C/eDfPyPBiQg5
 r6oWsjXP8NR5bdTqUm+C8NfoSnWiaBBC3O0yf4/9KcIE0RXRWhU8IGoVvFJflAaNkodK
 TweQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF9c6b3GQEz4B5IzAZUNtg7J30Ff3vSFRKgSAI8H61vBbyoheHBhi9fYKj42X+g6ikNgjQ+UwmA9GU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Z+M9Za4Hcb/m2eoxEQMLm2Fqqp02LWUG3HZQV/oCLulPgYV8g
 9efy/e0GmMxg2UkX4Lx9DbqPpm4TAyX0Nw1ZTn5ToOcZ4lX4qpa0grHR0o2gLy6C0Clze88vCUH
 qXPq1h1uNblp1MkP2+ALCGfugGr9QT0JaVHFcPMMIRHpRt17agvfE5NioRCOFVFoLfPR0uBg=
X-Gm-Gg: AZFdTZdzVQFCUHKi/f6wyvchiaFjJ1F1r1KHbMD/XhvdscOpSfd8N2CTpJImN+CsO/u
 jctsOyDcN5E+BuMQwwRMScqmKpM3xq88e5t0eUqXPj0YdeSfmShKjXG9egofS5ET/JWPh9VDZx7
 p7jCQZsUmNFibkoS9Q1JMwz7gSHgiKv1UkJm9jVo5tpumokbNl/dcr+hAartJVcWqmRZIcMU8ld
 UgulZqD7B88Ht4o9zXdx38xaXuZWAsDgtP/dwtdXLtnIpx3FGKZ2VNnl7JbjEkJfDSA8n50SVHK
 bSfIbq/U/Fdoh19GkXQEAfFny0l6XlLlZXwxoABtpmERafGxpL0ndC7ZmmpVGJBP2zVYpWr9vJI
 j9PjQI2thB5Q0QGSHwsHQHUp9Zn4ufEPrKol/2fPvSfkZGZMVPV4kyjQIcmc8mktKZ5h6Ex8Rk5
 nn
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id
 adf61e73a8af0-4014d1593c7mr44458332637.35.1796294216120; 
 Thu, 03 Dec 2026 02:36:56 -0800 (PST)
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id
 adf61e73a8af0-4014d1593c7mr44458300637.35.1796294215619; 
 Thu, 03 Dec 2026 02:36:55 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:36:55 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:12 +0530
Subject: [PATCH v4 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-nord-drv-dt-v4-2-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=896;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=qoLsula9OU7Li8/jIy5V+B+v5ScALXuGDHJ4z/HtcXc=;
 b=pM53Sl4/EnUPqHG5GnurTqah0qz1RJPhPAvoYQqdZhBWhwyacNbSa2Zf12wpWMbeXIN9qQAWk
 hl8Ju9z4j/YAPnSlBDqcx3uEUc85cdiWWeeorfj1BaxTff8jsYCnIPl
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: B7qLT_UdapsJuKF6ViXAK1UXT3vKAOLw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX5ep/h0iLLpmH
 3Xx4kpadyqpaAeAVCQlWwsHQTcxlgBqmJP+iXKQb+Xf2CfQ2H4yWyDUAjH+PYSDqkSKjJTDeQbI
 uWtLKttbNWT11sF0YCjIUl5z0EqoBaQDaalEUCWqeV2fdcNEeo/q34J/572TPnpa2v9STtPaHEX
 PCL3kl5atgLmwjevx32g4ap0sLUSPB7pcdmLDp99dMRXPEMOzRKVVykDxlTJEEvXqQdS1eiBNRY
 FjUFR09qprgkKhYngxI6o8BC9foxG0xKOlgRsUwMW2Bg7zwztdoHzGoXLIyd3vY0PCjhAG25sCF
 MbR5WgnclEcyWZFGzeuVhTpivVTw6f7lfSPiCZXRDaXnjwCYDSr0cjG52JlLKWcAKT6WWv06bVM
 VJxDL4U4gCw5BQUSkAiTVt0SKAzvNup3CpausS948WhmxOMblqKFHwaKELBPM6gAohqujCE1NRY
 R3Vlrb/z4Og43LCaQTA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX/+A/m3E1uGEU
 WEw7zSlfJCezk/QLc8Y7+TC/wmOgKrAs5A8tg0u1hhQL3m0lWhXVfDZYMfV1SJVD9OELDufsQtb
 n6uetvp82YH9LRBXSj+HU6fI9JcJ7sY=
X-Proofpoint-GUID: B7qLT_UdapsJuKF6ViXAK1UXT3vKAOLw
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b114648 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 094a6383bb77..703971a506be 100644
--- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
@@ -34,6 +34,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,nord-dp
               - qcom,qcs8300-dp
           - const: qcom,sa8775p-dp
 

-- 
2.34.1

