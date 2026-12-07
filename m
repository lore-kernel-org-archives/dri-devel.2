Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D526606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XH1ym6c0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pp0rZle6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A3C510E02B;
	Mon,  7 Dec 2026 05:01:02 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B261610E02B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 05:00:48 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B746I5I2916531
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 05:00:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=; b=XH1ym6c0e+CMgZLN
 6LyHxtARFBZit2my2uSpKlhKCTMf9ZiDin/MGfjC4bq5Kpf7DUn91Auktz8gU5us
 25Pb2otxHn3suY5fFOqZn4rKmTovHPJnw+2xa6I1DN8H4lI8lSyti5G7pjYj0f4h
 IoNhJmySN5zQ/XeRNrUFCmW9zOfIXKW6EmBO1qVUwBOrX8xCpFoaRk/BmeJ4xGye
 ZbKSKeVxg+guj0SZb9YYH+4igk2/O0Fzr1uNzk1w5c/Cw8YTlpmzpc0irccjGK78
 75mrtJ+MaIcHd0yRJ4tL/p35C2N5l9IkSeyqb641+Wp5bTZ5fimlKnlYDQAlfIhp
 4f1tKA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4wskb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:00:48 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-ce14a12973bso523846a12.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 21:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796619647; x=1797224447;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=;
 b=Pp0rZle6k67Wx11fHxSLj8LFbJn0dgFyPkIoB2YPAKrVIwgU3G9XU1PsEbJdJG72TZ
 6EIK8s8RJNOruN7SlfIiULMpbZF3r9TAgkoR+Fy3Z6f9onI6fiN39roPSz7O2c0EzYqd
 ijYCEIZ7QzH3sp7Y2daVpRQHVKSjgip6UU9xT3EW6bo5U+cu7wsMDcPpkoEeLJlHm/9P
 KlSbPN9rj/mRJ9mHwKpaSefiPuG2GEERa23OFSfTKH7qlt/9glL58QrFmM3MRfBcPtZK
 3BmiXkkSiB1XPnwje62Ygo/QaiI/jUcsRM8hmtGhXJX0ow3c8AeCqTvNXGuM5wocAfzj
 LPSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796619647; x=1797224447;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=;
 b=1AdCDGlwPayFIvB4pJNT1Zua+IGnZdZr4tgEY0rwvWO5nPN5mDNX6sUX/vtndHzx3M
 TDYkQmMgJbSX3iNtTFl1zztEDA0Np3XWpDLY3afsxJG1o5LdH1GDg7n3y7SxJ8vHUbaU
 b5rUnbKa/IyMCRcw1tdOU38mSfClRptI3Z8xYq2/Z4UKKRFoTGb9JtzdUUouB34rX2ax
 89hNMIqtYwCKfHJSfXJ4SsZClID80M68WoGNhMzv5HFaVP5x/tGfOz4Fx09RRuc0feWi
 coutOhGgGQ9avGYdGS9gETNl4dPCwY8TbP/b/NqUBqr/Fdpugi8pmirT47CVw5Tfjk7D
 Su8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFKmT8duxZvZwjyfxhKTo8wxzwnpURz94f5gunnL/ycPueNOYxNXJqp9n5LaI+7/hA+zxv2eONzByU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+yk6K6LsHDsGhF8ZoOg34axo4PEvmfGYmcOxCfufJpM9YhPVCg
 /h+r0FfJ7d/BFsxjmiuUax36XNPagkcKXvK1GNRn7b1Za9UXa/6TCj1fFZq0D4akgHCegYLafvt
 rZJEvk9VhyPV3O6AsMfEK4eGepq81QnOJh+nU58c35yMszyaaKinOv2p/4GD53PfWFmKg130=
X-Gm-Gg: AZFdTZffY/iajVh83th+6SD8+R7/hl4e4HYVAb4Nf1klKWCdp4hgwu6xI/++56DcckX
 +bYPSHqcIq99hXWYp2rbONEUn0nDzew4Yv5hvI9BJi80JQRfzWMPs5DLFqdudmXO7HuzbjppxJV
 1CpolsFVIGxNrFJ6fm368b3Cyn9RHA5KqMrIJnl4M4J0quXJxaXJ2IjC6k46moChrzkbWUioBe5
 9guqVh5o9MlrXSRcORjjqV/GlyJGbUL3dgMVDIKYAZR5afOfKCTiuPxI7gFRgsyXdBsML1YXgIF
 uRbR8piRSBIarImMCeoLvMEuCEDf+1tVAPyVO5Y2RZTpN3L7NipHVmaZB6GDn77TP24mFNMB0DA
 UdGCdEB3ejuSmfQxu1p5eMIvn7eEaACB1iinbiosgMBH5MolK9fVRAy0jYXktaRzVySGrSgWiEo
 r4rcELXqD/BumHMCljY8ojEpHLbuwp
X-Received: by 2002:a05:6372:4584:b0:3e2:200b:dc24 with SMTP id
 adf61e73a8af0-41562f12b9bmr9074895637.90.1796619647542; 
 Sun, 06 Dec 2026 21:00:47 -0800 (PST)
X-Received: by 2002:a05:6372:4584:b0:3e2:200b:dc24 with SMTP id
 adf61e73a8af0-41562f12b9bmr9074862637.90.1796619647100; 
 Sun, 06 Dec 2026 21:00:47 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237e1730sm4472712a12.23.2026.12.06.21.00.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:24 +0100
Subject: [PATCH v2 7/8] arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-7-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3332;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=IFZtLQLs5IB7h1w+V1APHiwq7KmE/OB3bEl3yPHbyF8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1uTlcqdLfXeU4jTTbYWZRJvn3JQ5YWqevs8
 IHw08F15hWJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bgAKCRDBN2bmhouD
 1wtwD/9mI4adxHqPhwp2i1frRfekVGC7QJgcaLlMG2eJIaFovKjrTMU0x9FoAOiRTRQMPVFXDAH
 HoQT0wai/+AGRnfeVTmKsG8vPMJXqzOESBAhYTd7NF/xwwGxJpHc7CZnzGQRU+g9s4gxwPRf+Py
 bezNn1FJROmkljMGp1U7gIktQGLrrldLOkpkjEe7m/2f00JG3tSv1laZXQJhMKGoNZ8116dfl4L
 470nUSohXyJhKMUnmBzPjOWmSrxQ30f3AlnxV6fd94E+/B+PhYYO/wOn3XCzCBWMisvJgXtKciP
 Cr4ZFJJhS3HQwSbcvYQFmiJy6U6tm9LnNFB3qcXxRga9cN1FoLTUp1Ezvah3ANN7eM8K40RBeAP
 QCFbmvg4k7v/atTM11fFAdrDCh5LFMMcUuGN0BoUUz7RfHNYGJUFedSIJQeIHSVffLEdXpKpkE8
 p9zP0AQQ0dV0YGAMhZz3fxAWtHobOqDM/yy2xBA+ApmE5VEUy/ngsQOk1Qg4kSFOdxh+kZDQ4C5
 F+YQqydyN5syDbuE95xUxFvSUxonydokLfGlRyEz3WOGeQH/b6ARTd50A1dErSTb0wLNxCCJWac
 LP9vpQEAtlNrxJHHoR7w3WcZrL/3cHyNBpVZiWUgMi3vLXATV4c/jW0EPWpD9/9Xru6nhq5EYhc
 YOadqVYtZ+oU9rg==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-ORIG-GUID: 85o_WQ6a_vqcOCGOAnYP7OVqfPF9MKZz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX9SsM1SGHuV8o
 yVF/kK/fXPLr+88s74mckFcOPKSXu/1yY0bFPhX2y8AStUsNBm7JEhP1W8AKkyTc9H50Cu1yBbQ
 RBpweFZj1XgG8+QavyQeWSZCW65QjcY=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b163d80 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=BhlsTWrtbvULCAht3EwA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: 85o_WQ6a_vqcOCGOAnYP7OVqfPF9MKZz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX5y7qQuVaHIKj
 fPqr41ptbEvBDSZgKXxKXBMBIVC4KFGgS8Nhk3VS/dFIg/k2SfT8+xS10OeI+n6DVT1BQlVMq7I
 k8kNmNY1jCDj4JqAUvih45WOsQXQ5pE/RwE/gzwwBdQG7E+NKSDrmZclLIrzR6NxjTK0qgkkNOG
 BO7qLs/YlfWXnGu6i+QklgmYYpnCyEfucqHOdosh4skipXGwJ+AA9c3CdeBPb4wgRVWIBVA3kbS
 NmXi+xWum54eBkyPeCRLzeriqn8hsl7OftGI316J8eE4/azvQ+o9PtSjA+46AItHoGM+omnPKJH
 5uCUookFcTk+hoXpftd730Nr6im8d10pY1Iya6hKBO48JIK3bt8TZ+HMFtT1YlXAMFm59GhNeBr
 x0QhdShF5zI4mia3mhV7tBpmc7DQs6D4yDThgv/1VEoUaPcSjMjoGIcn6B+rFiAtOZ+Q5hHLHTb
 dD+3FlYnART09oaVfUg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011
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

Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
PHY (new Synopsys-based block).

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 94 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 92 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..289212c01c01 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3051,7 +3051,14 @@ dpu_intf0_out: endpoint {
 							remote-endpoint = <&mdss_dp0_in>;
 						};
 					};
-					/* TODO: HDMI */
+
+					port@3 {
+						reg = <3>;
+
+						dpu_intf4_out: endpoint {
+							remote-endpoint = <&mdss_hdmi_in>;
+						};
+					};
 				};
 
 				mdp_opp_table: opp-table {
@@ -3286,6 +3293,89 @@ mdss_dsi1_phy: phy@ae97000 {
 				status = "disabled";
 			};
 
+			mdss_hdmi: hdmi@aea0000 {
+				compatible = "qcom,eliza-hdmi-tx";
+				reg = <0x0 0x0aea0000 0x0 0x1000>,
+				      <0x0 0x0aee0000 0x0 0x1000>;
+				reg-names = "core_physical",
+					    "hdcp_physical";
+
+				interrupts-extended = <&mdss 8>;
+
+				clocks = <&dispcc DISP_CC_MDSS_HDMI_AHBM_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_APP_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_INTF_CLK>,
+					 <&mdss_hdmi_phy>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK_SRC>;
+				clock-names = "iface",
+					      "core",
+					      "extp",
+					      "phy_iface",
+					      "pll",
+					      "pixel_src";
+
+				operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+				phys = <&mdss_hdmi_phy>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+				#sound-dai-cells = <1>;
+
+				status = "disabled";
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+
+						mdss_hdmi_in: endpoint {
+							remote-endpoint = <&dpu_intf4_out>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+
+						mdss_hdmi_out: endpoint {
+						};
+					};
+				};
+
+				mdss_hdmi_opp_table: opp-table {
+					compatible = "operating-points-v2";
+
+					opp-150000000 {
+						opp-hz = /bits/ 64 <150000000>;
+						required-opps = <&rpmhpd_opp_low_svs_d1>;
+					};
+
+					opp-300000000 {
+						opp-hz = /bits/ 64 <300000000>;
+						required-opps = <&rpmhpd_opp_svs>;
+					};
+				};
+			};
+
+			mdss_hdmi_phy: phy@aea1000 {
+				compatible = "qcom,eliza-hdmi-phy";
+				reg = <0x0 0x0aea1000 0x0 0x1000>;
+
+				#clock-cells = <0>;
+				clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+					 <&tcsr TCSR_HDMI_CLKREF_EN>,
+					 <&bi_tcxo_div2>;
+				clock-names = "iface",
+					      "ref",
+					      "xo";
+
+				#phy-cells = <0>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+
+				status = "disabled";
+			};
+
 			mdss_dp0: displayport-controller@af54000 {
 				compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
 				reg = <0x0 0x0af54000 0x0 0x200>,
@@ -3486,7 +3576,7 @@ dispcc: clock-controller@af00000 {
 				 <0>,
 				 <0>, /* dp3 */
 				 <0>,
-				 <0>; /* HDMI phy */
+				 <&mdss_hdmi_phy>; /* HDMI phy */
 
 			power-domains = <&rpmhpd RPMHPD_MX>;
 			required-opps = <&rpmhpd_opp_low_svs>;

-- 
2.53.0

