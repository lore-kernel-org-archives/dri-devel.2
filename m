Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC7D606A32C
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VHuFH9Th;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LRDYzFhB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A302C10FEE5;
	Tue, 15 Dec 2026 13:34:24 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EAF210FEE5
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:34:13 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1R99351298
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:34:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=; b=VHuFH9Thh+4KVMf7
 rBzVCHzuzeZ6DZ2hBmY0FruSXnVF/VIrvajymV6iL3F9whMDK8su28OnVN1Ej6On
 ZFHOm4VhYzuEAacWyeBz6AimvpXtYC2KWxUIcog02mnr52THwWLEu95FnDFmIW48
 2/llqNG9SqNCvD6r6tzu3qNZ+VKGpAHe88JMc1J93ToAP+C9GcEWKWxSP2bOW6bW
 uCOSp1ghlFNoIEWea7N4vpj1m14g8haWoXMaQOGvl7D7i1SMuh8byO/Lt7iOG6xu
 1pk7HfNoeOZ/D06xws+K8KXISARa3LMM4h38T8jMU87bCnMNLud2MjCRjZD4eQse
 XEoF2g==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gukpu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:34:12 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8e3cce972adso1103651b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341652; x=1797946452;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=;
 b=LRDYzFhBTztHDq6Ifq1x9KfyM59/e9jpohJ62Ddk/Cn2Ydc7ZvbtQgWhQk1RWyBgxr
 JIH1n+Z39oNO9lI6wecsZZl4EjfV/YUFNe8ewJLM5dxhox3z2tCbtrocizVC+qQyUCu4
 YsG6oNFHdlympoD6HjZVFLJrlcq96WvQeOm1put4cS/PuMfij/FDU1/pP9SI2B9u/Mfn
 W0gUu5CKP23nZTs8qlw7TiUnqA2R0RaAAFEFsw+gNeEHwNEDcfwXdJTwQ/dj8gGKcfvL
 w5VEBnn1f176WXp3LluEWCm5yDThpjguFHYKc3K2umQ1JI6ECaPIKnltrtffi8px+DRS
 Wrdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341652; x=1797946452;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=;
 b=KIC/OJuNOiDvOeqaNfT5L3X+VqsqlcVQ3ooCowJf9N/xE9Zt6IdM0oT+rRAs5kbXBU
 /qISOdn6Clo+O9PKvGx0rNeDi4yeTmB3UPqI+IY9n3w6BqN6vHCVDgscXGXy7Q+WGeJx
 S3cHgdQ2eVpXfK2CzD4slo/Wwudc9MNoEbXkwC7jPeNqDo94l4VRu4E7UwyJk2zxzfaq
 SF2YjM5DQhmqfx+FkA7Xwjs335I+mCd/GfeNJzkVomXXUMN45nDbufWT9B4EbmOxcDzL
 LN5QhSCjFLfslmiPO8y1zpVN4skbe+Meldy4lc9Irvke8U3JisFjjKHBp1TZAXEPMHx1
 x+uA==
X-Forwarded-Encrypted: i=1;
 AL+hErHWD1jTLGxEp16jp/tYvhgcLSWRQE4HmN289MqKMCjKNDRihY9yMEl+1lb7NTcujDyXtK7mTItl+IQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uETdmHLJgq2/F8NdJlbNAk4Mf5+mVZJJdt3urVOL8qC/V/kUX4b
 6LNIFmeWIBdXpx6KAs5JgoOXzBDtJTKYdquXaFvkZ1X9E2clqmm59beqnfMZ05X1pu7hy/tEF5F
 hn/jQxN0HUTXA6EKv8Px/mGeTkafCfSFGOJMyor2l3eiqVvinT80EAkrK98S+E03cdyWssJXAC3
 IyEco=
X-Gm-Gg: AZFdTZeHtWu/vHP6uctsqC1sgVBMj0TOxX7cVCFvrZmoNQ+3FVlC0akY8sK7VEN6dsw
 fUpXPc3ZVD4rv5rQslKAV0K07b6FPNEtoyYGOXAavgX4E66hWPw2CFn1slltMouP9wxdhGr7FUm
 KbTAvXmT5dLyz5UcZgSRsfzeQKrKie3fZCln7cOPsGt83JgmF/jnSbPIJxZIW8N+PjJkSdqMcQh
 Qyxh6rPm38uha/h3qx965hMckU4FADdWXohc7MntERgmnJP1lPX0PGnsrn6m/FsJSySutD+4WZ8
 V4b0O9pfm15xEjoeeKKEZU7qxByA9qQ+AkE7uJkGoHXL7nCkEsLPE3QM6LUNsT0nr/vwt2Oqr1X
 SNOqYeNf7m125/GULqCvZwU01P6zwuKvfbn4FI1krB+9NDdkjKK7M4zdSFT+cBZseLoSAvHyHWg
 ==
X-Received: by 2002:a05:6a00:94f3:b0:8e4:6372:e239 with SMTP id
 d2e1a72fcca58-8e9e9fed0e8mr7971417b3a.9.1797341652132; 
 Tue, 15 Dec 2026 05:34:12 -0800 (PST)
X-Received: by 2002:a05:6a00:94f3:b0:8e4:6372:e239 with SMTP id
 d2e1a72fcca58-8e9e9fed0e8mr7971390b3a.9.1797341651623; 
 Tue, 15 Dec 2026 05:34:11 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:34:11 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:36 +0530
Subject: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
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
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=987;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=2FkErxXNvLYmbnmG1xzvOM24ZvVQ0EZang6LSoisC1Q=;
 b=tCzeCKAWO9yCG4zHhtjVkIzQFDldbZHdEoLkrAbYSDH+KZleHpejhM9TbpANBAVxditsmAvfj
 GTCptJAbP6ICE07RJ/NsF+ir1+GfiVh7bd+sivvITW2SmDI6/Qr3PBR
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX01Gw6/0koNHw
 x2ei0KhfPyi+t1IytILG3nZRYiHvYVzisM6Iz2XnSWmfqma8CYk9KupHPWZJpQAmbRGJsahoSa1
 +uQeexIVklDQaau2pngiv0YxkQGDNXg=
X-Proofpoint-ORIG-GUID: bgwZaaPN9pCCyt5tYC8WS6-87hn9l0fV
X-Proofpoint-GUID: bgwZaaPN9pCCyt5tYC8WS6-87hn9l0fV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4X5s2SU4URIM
 R3jupkrI6RMWpIZwACk54NI6ZED7IWjb7nnlECPltbxjBD534kDiXePr9p+TvhTpnYcwe696WgT
 ruGzpwaFJVmlapi0XE8esq+bEmS9KdOXb/1hGvhUt5+hZgQly7jv39xUKpXdDKw2NbS4KXRoPF9
 aOcybNunyZDs2nPYYSACbjUQsudMFCkyNXTccCF1HdAwbgy4CO6l9d/AoV7+mfBpNqQv866wWbs
 hoEKGj9PfAfKPynxgPv21EZFUD0epbPqXvc7z3voXrYRwJrRgKJkC45+AbaPKdVkFw1ep/l/gBv
 QJMupfANAjmp3xWNZY9JDgByninpKgZ1pMtF+pCMMMgkirDGgSyFGd4Ujwjsy64IqcBvnTDsmqB
 uQZ4Q9+HB3N0iqolDcuezZNRL5TDRdEA0NppW7EzqosDzxYVP0WNIG6aKW+dR6+S9rJRmZ2ibsn
 htT/vh1Jyp8ES5NQXnA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2141d4 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=yzhGY2rg-l12nYeGKzsA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053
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

From: Taniya Das <taniya.das@oss.qualcomm.com>

Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
Kaanapali fallback compatible so the node is bound only by the
Hawi-specific driver descriptor.

Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..8d594920c14b 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -3619,8 +3619,7 @@ tcsrcc: clock-controller@3b13040 {
 		};
 
 		gxclkctl: clock-controller@3d64000 {
-			compatible = "qcom,hawi-gxclkctl",
-				     "qcom,kaanapali-gxclkctl";
+			compatible = "qcom,hawi-gxclkctl";
 			reg = <0x0 0x03d64000 0x0 0x6000>;
 
 			power-domains = <&rpmhpd RPMHPD_GFX>,

-- 
2.55.0

