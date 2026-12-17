Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3087606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuxaqA1A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ER24IL4q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F2DF112EDE;
	Thu, 17 Dec 2026 10:09:35 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9748F112EDD
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:22 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH9AOkD1013572
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=; b=UuxaqA1AvvtNsJ/0
 93A0UTKAlvc2iimyY+iztnNzMqTIddVkzZcUhf9s7teOm1KD8HD/p+YQS7Q7Djqt
 8hgtxVNvNv6cp6zNTaFQssrhYAfFnYkIU71IArMW1VY3TNsK0NFrRYYiWa64PR9s
 Na/9lee1mwZqbXnKZEZ5MRpNraQSjjpuTWp7Zu0m7pA1whqDhHEYxtDI98kHSQ++
 3bYQUS4HYevya2AHrmA1ERGK3ENMIY0zYolOPUfIFWcu/pV30dOHQbz2MOoBul6y
 jFwXYw0NgOASvlmDgzW1eSfkTjkXGK95tfIf8C/bbV8N1kwBVRsO51nNHCJbhYP/
 X86+rw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveg7n2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:22 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94a7d3639f5so105916785a.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797502161; x=1798106961;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
 b=ER24IL4qDkTfZ5ondwSRvrZfB7JAB/ocsrHd18byGJD/wtSqalsvNOqxgrOQYfkMKX
 MKtQja79/zThbS4qOQNsTri4FZGSPPHYcVGNa7MXFI/Ai2MBzMeqUmbxprrqmzzKOTpw
 9oH9p8zBlteaVuwlaMVClONIpiw9eKDu0KDwhh+qUR2dvfOMVal357/hwTD4nW6wfNMX
 aVuAtgErYtstlxiH6cU6/94FWNiGTEPg0dEnzxH9hw4amCEd5pACFhV1bhjDvfVbHB37
 SfcAkHDXGJ+U4LNynM2QTGTuK8Q2ld5L73+DCrL2lWFVYPhOwYIA8GZavA4D43TDJ8PL
 7APw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502161; x=1798106961;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
 b=Tr+BfsG4vTkcYfQ6CZNmS9A373hOqbu+W8T+uyUVJm8F2GYonkRLlea+ZWWd/7JOyz
 bGHdmX31s88vI8aQd0z262zdbSVNJYORotm262/9izX1T/7/LSA2ZkhhUBcNnevGVkkG
 bo4u/maOdeMRidwaWscT8Ee4kvUrRLXKJMI74dbWOR8Kbe/xfemtRNNnLtK/ZcIHLILB
 a3Z9y8SaMIrwcm2wyO0y5LpcwEsaU34pRhKeQ2SUwjMkl0kl4uxC8tI3tLOASX7tzN8d
 1DoqSWAFmaD0cpg3+Q1TxZs/1VcBwk94lSpjANhuAwopUciuu1SiCGvoCaRaq+oBLEEB
 uWgw==
X-Forwarded-Encrypted: i=1;
 AL+hErFoTz6Tc9K1VTmMKI1VZhD8+cRRjVpmfwtnYRt78728536G5p9uFW/qd0Z8kdhPA8FFFRhSWL8zRSw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF72I+N9NIB7gvPQiJmrbNFdvCkXBcf5MjJQa0TWWrgWAN93d6G
 AQ+Ws4a67MMd56pr43VIT6vgaW2/HZpu0VbXmgqAw4xrXabR2uPIh8abtEfkufWGkx9925hfGrE
 +WsCBqUJAK/yhLXQdg6kElJTSWo2GW8b6+7KMsGGOF8IMJrtrUOt+NgZ8x3AtfajjsFxYExY=
X-Gm-Gg: AZFdTZeHyOQr8UXlC2ta+E+57OKOyfM6BmKhoFQBnz4ADlLBVHzAScm+iet08rKcT9R
 bt+W7zUl/3WhPf6iRCqAUGNMwqEtg5pUxuDd1PtpQRuVwFg6myU2/7ovMP5PvGP6i2Uk5a+nG5m
 LYq/jjRqg54FYkyy2GEug3zVauFhd8UDHQ46xybFhTmM1PJlRA7jpxArSMYhbrHVCqQh/oqQm4C
 Pxbs85l6vrwLgvLmbTDr/Ge5IuQsRJFsses4eJ/PWPS1E0Wd8ji17vCXjGV0xQkY0xUBYYOHaO1
 OeslZgMknimGXGCwuwgK4dz0NhMuIk1QHCPYkDuEAiSFRApEF7BPnEqp/N8A6A/qgOA9u8JoSg8
 J4e2nc3NoFZsxgfRjO/Dq2fO77TdiNuWkm4z3sOM7Auf2ieN/Pm45B6jqsrqFd7GczDMJSCJTKz
 A7L3ekhRktATpl5Iia4wHEZY8W96qlJbzyqIDF3qffPN57mo/OcM3k09wXAluWy/cmaTIBGISE
X-Received: by 2002:a05:620a:2616:b0:94c:8bb7:dfe2 with SMTP id
 af79cd13be357-94f11c0dda9mr198092285a.47.1797502161000; 
 Thu, 17 Dec 2026 02:09:21 -0800 (PST)
X-Received: by 2002:a05:620a:2616:b0:94c:8bb7:dfe2 with SMTP id
 af79cd13be357-94f11c0dda9mr198087285a.47.1797502160497; 
 Thu, 17 Dec 2026 02:09:20 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:09:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:01 +0200
Subject: [PATCH v3 5/7] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sm8150-display-card-v3-5-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Kiran Gunda <quic_kgunda@quicinc.com>,
 Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, mfd@lists.linux.dev,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1089;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ECTUFgtUqudJY5qusYbII7NG0G1SrokUzlAf+SstO7Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TCz/fth8FM8HpCnemzqgDDGw6QN5HX3t2u2
 9c4WXI0kr2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wgAKCRCLPIo+Aiko
 1anXCACDXiXdgjItiktOXGEppxAlnoVCgPxeMRs//mUttrF7b4UX1l9zuOXFbWnv/FKeDe/ZDf2
 2iQ/P0plu3V6jBDD4pCyLr071Hchf51vsJVW8QbvcHJCYjjuRfuX9AFkrCT5cwk32GUYXuYvKq9
 vbwqgE5zBES/PFL7IuMVV3v1nvhfSk2KX5AKQFZHCMfHVZr3V9bRbbjW6I3vEYiG5O4VzSZDrsL
 bZN55V8a2G8Pyiz9RYVriajcCqh1mzzoYd6+VdiK77vNvjOumXg2i3s+CerIbivzQqKGpKIbR4G
 5EAFSMDa0E33zy2gCmFDQc2BgEUVimTFwvZWKHovj+mlBTfK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX+xqzgVbG6XW/
 vkRibc0DUN91sBmoNstTW7EgFW2nPlENxLGppevaDvmiBK0Fe0KPLi6LfzRf5tDp7ndnO3xOYM1
 46H7/jlE5D+J15S0FZF2OcxktC+rjOY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX8iF/WuEjMIRX
 SMtHER79ex5IN9cAnlKbre2pjhC0K4gMEtev2P/eV0WoiQu39n9rUdQfMsuEUl94T0C7pbWpmx5
 DUpKY/mKAW9pB9TWZuuT70MVdrM8ebGWgFx0th2z5elqhLwoWvXdC6m/XbfkVFQGgN+5lAbQmzP
 3klmGxOnMcyeIk01kdswgrEyzkrjVzgLtYPndOQ8//keOYwNTuCmTW8FGOWZtHZ/FlPt2Uwc3KM
 teU8FeqN6gct2AjLRocZWFH2xL0Wg4UqK7bS4nVD/fkcHY9+Idl3m/Gkv6UrX7jQbjiy9rBY9pF
 eCT/hnyynY8+bxNbh4F/ejdQYOY2TalO943MbXaY9UrtQtxpDX3S3KXkh/NC5ESjCeCPuRNQlpq
 +X1uoLIc9t/1G6ctdpffxrjtZde4Q52xJPa3L9NqniG8Fs353OmEGLK5oCn1ZkSigpxZGH3cDdr
 cDvD5NHwsusQMERSN7A==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23b4d2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=a8YgrFIUZnlsYaPg6kkA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 98iKEEZ_YF5vsbDmqQbO5EYhm6bJEQnZ
X-Proofpoint-ORIG-GUID: 98iKEEZ_YF5vsbDmqQbO5EYhm6bJEQnZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040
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

The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
the wrong address the mux driver fails to probe, the Type-C controller
and the DisplayPort controller keep waiting for it and the display
subsystem never binds.

Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
index cdced5c848d3..8f4ea981bb89 100644
--- a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
@@ -434,9 +434,9 @@ &i2c4 {
 
 	status = "okay";
 
-	typec-mux@42 {
+	typec-mux@43 {
 		compatible = "fcs,fsa4480";
-		reg = <0x42>;
+		reg = <0x43>;
 
 		interrupts-extended = <&tlmm 152 IRQ_TYPE_LEVEL_LOW>;
 

-- 
2.47.3

