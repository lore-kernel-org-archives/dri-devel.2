Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5965606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itcj4Az9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BqInmyVh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43C7710EC28;
	Thu, 31 Dec 2026 04:58:05 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C01710E877
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:45 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV27Ipk3856930
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nfnD4pU+/zwb+t7ZgXDdmy8vRHm8s9zn9Av9twK89RU=; b=itcj4Az96zZvf9A0
 3puch8+wqOJ9NinURuwbZJtp3xcYlu5yp0qoZOA0JtVwrKlAyFu3ttv0m1h5TpoW
 30O2lDix51c3vA3V/jJgtKOQereIUY8NW4Emsi/cjEZUeUYPjy2WWv0BFgQyrECZ
 Hw2ughdLVSGpH0rvTTgTJix1UINmY3YU535WmHjWxNe321wubsIrKa5vkYLixuPS
 W84q2S3G32JdcFHUFfk/jDitGhD9j6a2l3xjxbyNIw9JdXJ6mPFqFB88GQVrfMA+
 +nZZbp8BBZs0cQ+ujha8CIj1/eC3kTAamxvA2RcCapyWM28R0IIFilgFsDS/JjT1
 d5VKig==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bx8vea-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:44 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b9b995a7dbso6330927a91.0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798693064; x=1799297864;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nfnD4pU+/zwb+t7ZgXDdmy8vRHm8s9zn9Av9twK89RU=;
 b=BqInmyVhVfiSqyBuzbFOqu6sZJ/q2S3G8VxrAqvZ/iWjx0bWJ7B85kzuFoYHFJWq9Y
 +q1WeyoJ4FaXKVZENXzvEXZ+cx0cvBwsN38/Db4UnA84yEfte9Th9WYYqVqfudy4emMJ
 Si67EcwJC+pKuNM6TPxMwaqQOWvXhlMGfUYnFJGRVs3zjD2RCGXTTPRQvQy7kYg30rhH
 6yqK/a9eU/P0quShNROd8HStK70P2JGb5z76pm736NqK/T4QBAP/3yyFIQiO8NYlXxq5
 v9B8430r0TXuO8Sq3uSrUWts3+tho7u7w0iG3mY9CMx2i2HgwYkh1ffi0WCLrBJ8nC1r
 u1fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693064; x=1799297864;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nfnD4pU+/zwb+t7ZgXDdmy8vRHm8s9zn9Av9twK89RU=;
 b=JwBlc54VZVJOhboxM1QAVWxgj8vora5BvLZQN2gSOW6GL0QXXxtDcQgHzQp46qBkA6
 qWZznhVbd+t5p0s5jbgfCQKWkJTqOj5E3nGqBaroy8D1UhqpkW4yW6hqDM5h6tzwq88c
 bVGv96waRGbEkjUMJmr1BT3CUhquP+ilOmghEQ6loU68M1d4h05KZ37ba4af3XzvdDmL
 9fnyWEI18WX8/pYOvDcRZqCGXMUPkRKLim6KHTG/lIPoGXk+U/gkU87LeKZN89q1Bhgp
 CsUvMklMURlxgjZdjYA/EhVE50L1Jbz9tBgk015i4cO6rGABIjYyJvlO/vj29ca8z6Oj
 V7yQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE83O2ny8dII9foR5uHwW16v/ByQjmmJquZziPMIZ9gVQZkbp/yE/P5pYYd8VJBY7FwhFfppTaEtLY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHbTkVCsAlV3JYpV+mKyZn2jNnP0bVyXknglW8BwYZ6O0AbOSX+
 otaYvqpQCCq3wx0LWituSb064cbzqOhV5fIzfmMUNfqfw7xJRZ+h/uxfHbFsuLw0f3OQJXJpucO
 0M3IWKyCHEaCNYgWheL40rvJVd6b9QLCG095bE39RnOKxN7jEdZQoRpfoMKf5Ag8dvJTsnqY=
X-Gm-Gg: AZFdTZc58R8vk2ZmEeH/lefMqR8mT2pPxsHYVrr5LlRj40qJHGjmuahXgNRPolJW+2f
 hbbij3WdnAlDPsf5JXDlVArc+/nZ/vi7YALNub+d02mMLdWZcIwv3hFNJmGt0W777i0RfWUTMA+
 Ba1XvJBkui/T+SIliKen6fnOzc62O74uMrbAI+7Csl3Icayst+tbXOIF1LBzB9LZ9cTKgrHIbFf
 FUTNRMOwhY2ZN+N6YJ3p+ol8Z63F3R+WBtgrEcTBdH+4yzEcs9ZccwYYZ+7TJbXAsUPRu+FA+7+
 EwYD+BBcAK3MPebJggVC4GE8NSl6W/piSta99iBJ3LwUYmj6hDDcm7edaEfpWC5F7DrS/tEnALR
 cX7b181POanH8qCu1tytmPrTi9C091akVa50whiIj1/dCNrr9JcEGH5QMBr3MGP0DzVsK9+m1ca
 UGnILd1PB8
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id
 98e67ed59e1d1-3bbbaead447mr16114453a91.4.1798693063597; 
 Wed, 30 Dec 2026 20:57:43 -0800 (PST)
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id
 98e67ed59e1d1-3bbbaead447mr16114441a91.4.1798693063065; 
 Wed, 30 Dec 2026 20:57:43 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:57:42 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:31 +0530
Subject: [PATCH 09/10] arm64: dts: qcom: nord-rrd: Enable Adreno a735 GPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-nord-gpu-2-v1-9-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=954;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=tk3F6il6Fu/rhJQrylaYbliG/qRDuGaguIbLJWdh4x8=;
 b=fV6kCxMMnqxGKlEMG1o1g3TcSqOt33a8pM1RZu0Iwm8iXI8fR9awr9E1YTqi32g5lKYxHciE5
 4vhJwwLGyN2BujtK5aYrLbhh1OXciRige+o6IJOzq3TvwlhwvmKva7I
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: qww7z7IiQTruP5r_t_7rvADOGYFA7-Nq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXwLAdayEsIHU2
 RSNzT/DLy7lxKR2QubT3VbLm+wfS6U4Lb1Ds5F2m1He1kVaCYSrtgsUT6RsWTE1sQ5al8iYZDGe
 0S5iF5ykE72qSWy26z7LMNv9eVW/3p2DYX7j/9qmTvqYCFcoKSeoRVaTH3e7v2fWSWbs+OmXe30
 9iJAP1uki75nByDJi4CpUZ7WubAa9Roug6O87laG8ntl8VVkKuV88n9w3zq32zNGMK1xoHWaZbn
 o+1CUGWom5q8W5oERcaz+wJG4Y27j94LT7jPS7cSOTXyjGMhs5k3MDq1w8aeuRBZwObYgx4llDk
 Zy3lqYpA4Um6S2KWKOr8E47TJLWuYqeY1MsDBc6Akmgn4nrPTmiSjkSnzI0TPK5KkE2c9uN05UR
 5Y9FGy1rR6vBVGKcdvRtdbnV8Eu2L31nVYleESpHl3JU2FR0pJ7eqRvimQNGwqW+8aXyTNnMvqd
 FiQMmmmI4ij7+c3R1YA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX4kYPKaGcScCX
 tBowxbVT3PURfW/7inTJTgkWHlRSe2lS+clmXSSTzCrogEZ/m+CIB3vY9qsMGWYkbznzALw69FO
 pB7odmVbmNl9tDAnOphGEUQIhTMBDpk=
X-Proofpoint-ORIG-GUID: qww7z7IiQTruP5r_t_7rvADOGYFA7-Nq
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b35e0c8 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Xl3f10jGzgz6Ja07nhwA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Enable the Adreno 735 GPU and its GMU on the Nord RRD board and provide
the zap shader firmware path.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index b496fadee123..86b979248369 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -626,6 +626,10 @@ &gmu_0 {
 	status = "okay";
 };
 
+&gmu_1 {
+	status = "okay";
+};
+
 &gpu_0 {
 	status = "okay";
 };
@@ -634,6 +638,14 @@ &gpu_0_zap_shader {
 	firmware-name = "qcom/nord/gen71300_zap.mbn";
 };
 
+&gpu_1 {
+	status = "okay";
+};
+
+&gpu_1_zap_shader {
+	firmware-name = "qcom/nord/gen71600_zap.mbn";
+};
+
 &i2c7 {
 	clock-frequency = <400000>;
 

-- 
2.55.0

