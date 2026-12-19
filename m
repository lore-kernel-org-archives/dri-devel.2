Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB141606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jP+5XXS9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NoAmWQ6o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2363A10EF89;
	Sat, 19 Dec 2026 11:13:34 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1B5710E55A
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:19 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6u5Gm2132628
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=; b=jP+5XXS9ocE09oUR
 146tL0XLyanBHUs8O9dVFq6UqPFQjMdLHTYb+zbyKPzPKCBPcpZPvpcf9W93cQ7V
 1FagA5nPlbBxuwdGRXg+FGcZKimIn+f2KAKCnX7RaKuS3ZmaRcSJTfahJbBFzJRN
 hEs07BdzqbTXkHjrcOynecIQXEuhlCtPl5enG6ksJFzPLE8nq6CPTgcohY3Jox9G
 lFTbsFqGeHbSxO7GU/hTw83OLdLct3qfATjfkYLw+NVeBRDowqWBfpEOaK0aveJe
 ZGSIeld2pkUrtCtjYISzyInfUvjtTmLF4/cSW4ERxeuZv7YHSEQlWuVvLii0JfPO
 FyAOLw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9ns612-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:18 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94cf0da7f56so683975585a.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797678798; x=1798283598;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
 b=NoAmWQ6oJFfUWdBs5ukbkl0EQFDu1+LUxqLqS6enBk9EZtVE2lRpTyaLF++uxPRpvd
 M7tjkVu80e6SRgelxpD/FDMniNV+6dmc3I4Av1oRpAJ5KBY1VLqt8bqMGmrjkHrgi04w
 QDBF/VrPpIvw8hew60cYHVJ73JOiwnIdwNCrY0z445Yg1rLCfzunrowOxmn+7G0tcf68
 HKHRgN3IDxOB48AdVxK0El6Ce2tKlwQWq7pjRekYDvXiPL9M1wZ6L/9muYqJKswsy8IY
 ckzoOmVarLicUzBWk5kWaLy0OArhh0Aw0qcGow857iULlyH+clbRbOF1mPg2+bjEvP3T
 ECCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797678798; x=1798283598;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
 b=c9eMmSaHed6cGToTm82i5gFXmHCPf0LrsvTlguiN+qBFF8zgDtbvIWyCJnPU1+ZxEn
 4dRQjYjvZD49gHKljB2Y6BxFvaE2TuenS5WyFPuQlPS6xQzQ8SQEZjQnX++xhsuOk6ec
 qOP7OTVZxVihmnwlMlj73IA5+5u+W3SECb4DcHxhgDr63tpfVBVCrfd3+x6OB7Coysau
 8iW8YcaEaZMwJfruAtqX4IeNNqEPoSqJ9FJqccJOuyC8e7LFrVlNN7PRRlqXOYNptts4
 ivcPi0NZBrhFL0iiJ5Ie7Uv4TYgN95HOdZwZjJ4pJeCH8fwNL5Clxty8lpxUKuhPnb7Y
 9SAw==
X-Forwarded-Encrypted: i=1;
 AL+hErHGuLDbtz6lf0bnEGCVJVjmhO4DR5rabVWf+thfpGyKtZvbGFl/sMSxRgt+TpeZfSeosJUxVg39cho=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF4ZSWIb0d0vbWU/d/iZSeScQRF/nOvmV2pXWiXNArQAapS/RTR
 /FTMxhEEHlczBkf6NX1Mm4u5kMfLe/cGOzE0tO4ughqOWnzHgMatl6PUy6Dm2v5s4mVKpp/GAlk
 5Xdn7maxhBd4iOXgU1QZvhmuQSyeOhtQbZZKabMO6VWxNjVdpAnGITfFad6fwRcy6nhdlDpc=
X-Gm-Gg: AZFdTZd9vz9WdHNwh0wemrNIANPQd0oqJF89/K5YR780ai3t4E5NsSSNzZWaukgfbXa
 oVXXDie6gLtc/S8Klnw4ABFm4NgPHXiabDcIpPAFR2K61BZtOAenTBJKBmlUchnAHtR0IHpe7FJ
 +6OIVmvEVYcOTlGcWAoPEAwAoc0Rhuia/Xpk6+C+gTvwWGh+7cEL3AzcoQzXFrnwDt5pCCqEwrq
 K8o+uqMX5ruqu/NK0q/gJJfZL3kSq/wp+ldCh1TJQHrJcXm4vqrH3mLaYEag3sfyWQw8ZQ6YV/2
 Y+kciKmt5BBdGnfe1RCGZebciSLXDesFS7u2zlsY47sxE0v7VoxGN4M+KihF8nQ9t5GfsvY41lA
 hplogIW70xUFSzHEUxFAIyJFAHybPZAVmUw/p0uUqaozIXMA7UZpHcVGhz79bLRXIbawhmhdHJ+
 eXt0Ehb4vD5VTNwXqG7ENQxU7RV3Hb15ar3eE4P9FscT+HxFtBeiX5aoP2mQoGCDwUhLf9khOj
X-Received: by 2002:a05:620a:230a:20b0:94c:abda:7256 with SMTP id
 af79cd13be357-951de278c73mr159714685a.50.1797678795388; 
 Sat, 19 Dec 2026 03:13:15 -0800 (PST)
X-Received: by 2002:a05:620a:230a:20b0:94c:abda:7256 with SMTP id
 af79cd13be357-951de278c73mr159711885a.50.1797678794976; 
 Sat, 19 Dec 2026 03:13:14 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 03:13:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:00 +0200
Subject: [PATCH v4 4/6] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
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
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1089;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ECTUFgtUqudJY5qusYbII7NG0G1SrokUzlAf+SstO7Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma7/X94c9OUPZz3MQVLvZ+yNHECngcIKQXwl
 bizArU6tleJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuwAKCRCLPIo+Aiko
 1dc+CACmZ7nkOEFdo0/RLieGsb0l+vDTY2OabMcsQvWD2e6MyYkja/O+RRZQpZl/UptdFWZ7IxO
 ZWadK9mu9sKKutX+pnwtbO83Ug6nYGkDmyX1QXPrJaSSLREKnM1TGIeowMQWnUX8+cMZgu5jycl
 RCuiYWeE1/g1Gcv7anGh3t1hNKhKdLTJ9Qg5t3d1KmsQBa4TLtYvzWcCWFbqv9vYiiK0FFmEttZ
 8KPo48o/WbW9xPV39ptTUS8sYAkHy/4F6IUlMnCVG3EqZIEUozL0d7hyiYFH8DJdar6k00G7YLH
 mofTqsoVKMeGWJH1k6SxERGRCHTxHpkubPQpWvNIWi1w7gmH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b2666ce cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=a8YgrFIUZnlsYaPg6kkA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: PA_k4HZOs987uUONshPUdjom-DYu-Pro
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX7pgSpdRLPBwU
 lg/DHj+QlorGdVOhNRL16c5s/1jdv/qJXnpCdH84quFAvFTjslJq6grgoK0ZEglVK7O44g+N67K
 GW/mMagIi2gGUH9Kr4OqfWCA09PCNM29H1GfxQIfm5e7JesEHEt/Rgh7fMhcy/D+g4iFCHYwBR1
 s4ZH/THuDMrqlBJdzMLSKvOckLh5C8MQfYCFuLHFcX/7fiP1+apfDBDRXkKoVBOELnlefNfRT1U
 W63cT6ogcj2PCEDqy9SwwVenFiDGDeflR8jc53PBNUns8SvF+hZ/GDEG6QHYqlKuHlhdyXHso1d
 jWNiO2LtpTW5ozkMxO4bsoC04fB0+Cz7RIkurFsTlVSD1J9+2atkzrJJmVoXsvPJ4dZreM3wlir
 A5HKoJREN4wD2XUbk7mFZfgTqp7ZQYsG4j1oUCmk4ZdSZcjhN1ZVn00S7tgU92H2PZZfq+CQ7Jh
 nPiKq+uXcNDTrgwd1mQ==
X-Proofpoint-ORIG-GUID: PA_k4HZOs987uUONshPUdjom-DYu-Pro
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX5iEthOQVZ7YC
 eveXovUqSpHyoiDsEtCEcKb5A7dCc/DfRzSMaG/0gPQhkGKAS8ztcZzuuKdpMzfmMe5JbrJHB1e
 mYPjGkMTDU4Qma6pvXwW3o+f/OUqcS0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044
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

