Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FAE606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLE0E8JA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WsTWD2nB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C590910F9E2;
	Tue, 15 Dec 2026 07:13:38 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C80010F8D4
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:28 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GQH21867529
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=; b=dLE0E8JAomKFSc6E
 mnIPCaoNWjZ6vKPyDSI10jl0bttxeDj/5xQTVskLnFnEMm1rvcUon4148c2Xek1y
 J2UM75yGl7wCPyTDdrfItetJ4Aevt2FJJg3LCj/l63YkbjkqxkrbF03PXLzYmT05
 wuqec4NPQ/wDJNEzfFKQ83JEK3CXknws/o3sfR5Jr2JjH5LSm/+l/f7U5viv9IIA
 y9zAXOJ2HVgheHPNXDzF48r7puhKRoJ0jA8bniwGND9NoIY9lSrJKJThQodWrWN7
 jnlP5rg8QygsMHVg4QX1wTb+yUtWB9e9JTA6inKzLSNk/ocf65Uy2guonyw5Rh9C
 21LJpQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcmdre-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:27 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f05b674e3eso6037685ad.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797318807; x=1797923607;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=;
 b=WsTWD2nBpgLzzZwcazW0czpbqe1Y6F0wKSN6zwM6d71chf5i/WxKh7KdwZLe9f9K/6
 uOfvBk5JSbifwvT2vfnNmAzzn7vUd8ObxQFBGeRQPo9FtWdvo3abe5gna8xzbZMdLQDJ
 l6HY89Vc4dxUG/lBicKHsfSr+8oQXak5bR78ges54hCrDqJDtMnBB3Co72uaJbSrg0Zl
 TIsXWC4+CuKXcN3p1SZav4GDmvJbDCD1kryeqAEwr/rTx0Gpwko0jN0c2BWkeqM4fEU+
 2p7D9Y/B8bOOQM0hKo2SKWAbY9BDnqzN38STB5EF4VgEJHLhRDHuqnC3Ae5/4QsQZmz3
 c3kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797318807; x=1797923607;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tZgNQrMrzCr0IqPxlfvOmWtDB2DDmjzbFtkr3CkmWDA=;
 b=bbjEPNr/Eh7uILbfq7/YBdP8rGJJus6m2fOBFc7Iz2t6rhICfO0uhQ5arN3wXkjdxz
 m3S0k34KAFuw6Yl+VK3eIjC118jUJQOTkUUcykJMjeAvjyShm2SOgQ6rPr8rsFulKsgK
 JivWsy/S/811PJPgecXVguWLGqvHDv7SsUP24DWSJXC6CXCE3AGQlsmnAF4xlEYUoBaG
 qfKpryGN7CsFTxqraSIDKNDCdGdE7kK1vZ2j7veXjHUMbXtBuQ/pUpkb/FDExoM5hFll
 lS9fH27EobYaoXamrCKgyW6QH5WgRMCCdvZrFbqz+5uSrW2717fWUAgPE3WC3qMWFsj0
 uZSQ==
X-Gm-Message-State: AB4q+uGrJaV9nwbCG0ogAiv2LjOdbku5jpMW8TJYDahkjXf1hpdRG1r4
 sMWeJzNKrCv2u7cT3zawBCU3+jlObwjq3aVhOrP9WhScyXVBgpH+6q0cEgPDSpiu+cl8cGC6klj
 qbq8xeeipMBHBAFPwin1d6g5SwtdHF8k2GDPxw9r7CddKDDjyalkMDeTce8GNEY6WZ1ZzzTE=
X-Gm-Gg: AZFdTZfXgyO1OpcrUvAWHi5j4guGvgDMfREwvz4XWWX9FZTuATxzrl/c58uvJJYwnki
 nhWXZiz19fLDNoOI5VlSXn1bUqvVEzq/Mm4kr4SYqCe+ia1TdTdrko7W/k4LAqkT7KVK5k11ouJ
 Xrkk4uYrcISptrTgOyNbTxjHmAEFnNT9ChAV5mDu3yNnsgIoOMFX1gbbeSBM7PWQmjKOVintCb9
 nkPsJJLR+50Wc/ppDnsT94DeaAl4VAYSounBqX5UUEJ1y7Q/cvttftpmBNOGW/cDefXLQNNMnG4
 D0IzXKfFGI4jz2nExWBeKQBgVX2vVE2WV+CV6hy5jsORbuLnDIaX/5EpYjhk/RtOaFET0ihNJeh
 rRyATJoTk2uO/PpgGx0Ziued2PvrIyzecFJd5zWlxk3b9V6K0Y2V+lhfvWGSpE0H6/yhxXyiF//
 Le
X-Received: by 2002:a17:90a:c093:b0:3b9:3abb:291e with SMTP id
 98e67ed59e1d1-3b93abb2a9bmr230185a91.53.1797318806822; 
 Mon, 14 Dec 2026 23:13:26 -0800 (PST)
X-Received: by 2002:a17:90a:c093:b0:3b9:3abb:291e with SMTP id
 98e67ed59e1d1-3b93abb2a9bmr230154a91.53.1797318806314; 
 Mon, 14 Dec 2026 23:13:26 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 23:13:25 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:45 +0530
Subject: [PATCH v3 3/4] arm64: defconfig: Enable the Parade PS195 bridge
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-mahua-hdmi-v3-3-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Nabige Aala <nabige.aala@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=836;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=FKxQX7UeDzLha6qL3jpfzYSb6NRxwfKHXYHCtkutfMY=;
 b=ZOmfNTUecfnbHHl0i4tpCFvGZ3FicM6Of+Q9yQ/jdFi7r19tiD1WUnkc3XsX/zFttJhQoGNBV
 pZJB1HeA9jeB9KNV7lacKU3x2xcTmj4DpDg2mVWnk74zpbeGTPd+kNf
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: yjCzwHfi48vxPqXX_Tx3uMKpjDWm-V1J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfXy1x7LbBgpEe+
 wUefiNXyTP/KjxsjPv9fIhMJNnMoDoa9WmTpq0iZd7YBV+yjTjYGK3EeyNLv5H8YFFt8LY0DXE/
 Nf+3fNLTmmBA6qD09dg3SbtLVEQh0VXlsB9hygmr4yl417GQpgSmf+8c4HlCyklCUMWJAFb+CbZ
 YSEXSfqGUifvwd8LUItCyuTvzWeTq63KbPFOHcdCn6jhl2WveCDIEoy+fssXu+koBsvc+x5hnth
 NZWIe74iuIIKZf2YANqSYPgu3gdgVy7YtOONdAvg49AiXD7jIIo50aY5doQ2L4bvgcLoQucakvw
 7C1n6JhigkUUxspezf72jMVA5VT/7WKGQa+qAsTnkLpZWpHmwYngKOGVHI6p14zrJ3fUpBh1buD
 p62lc+j1Am+5XMUCDyfBlvLkWPh4xLX9ythTx5s/pjolZpQZe7KEbhhrgpoG2hJ0GISHWdhla2U
 jeQZwBor73+XtUgZGoQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20e897 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=9THlnupo0N1hDek0eNUA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: yjCzwHfi48vxPqXX_Tx3uMKpjDWm-V1J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX9zfySYDkJx4A
 Q9AUgO4e49U0jk6XrvVLSDF+d3Ld+wgEcny7NxLUrw/a77cjMKpbn/zUExK661MkfJvqRdKTqP3
 mhFXYVwbmSN9wPpvT/irC3vQHwwp3y0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028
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

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Enable the PS195 bridge driver as a module for HDMI output on
Qualcomm Glymur CRDs family (Glymur/Mahua/Kalambo).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..45c82b7d59f2 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -994,6 +994,7 @@ CONFIG_DRM_LONTIUM_LT9611UXC=m
 CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
+CONFIG_DRM_PARADE_PS195=m
 CONFIG_DRM_PARADE_PS8640=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m

-- 
2.34.1

