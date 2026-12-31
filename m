Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6258606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 00:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RfJ96x/H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UaLLnaEs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57F0010E89B;
	Thu, 31 Dec 2026 00:17:53 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0776610E89B
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:17:38 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIuvTZ3688435
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:17:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=; b=RfJ96x/HfyTIJowu
 cZtNHUv4+jDZWrWkDeo5VF3QGysWw0LJmKuXIuAoT2i9TX8fK/pENVp0fXpIEgwX
 Tud5uYiLUn60ireQhyIEICvWWBP4w5qc6LcEi1H38VdpQqZYe2ZUb8wS5UC/gWG4
 +3dYrIxKICA75bNjGEYplYKRsOvMZzpK4k55RRsUfESoagoQCYcbpGQnk5M4BRVs
 63xtJQjhPrDlulBB8cfljs2Fn7UNsgU81H2IDbeC360egFylCHz5S7DS/koiV4tT
 p781sZi5oRwdHRsk1GScZsQGPRFJEgFB3jtMomJ1fYJ+GnY6RsBVhAfwuHHeJcXt
 e889ZQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5jdey-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:17:37 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-ce139d76d1eso4654311a12.0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798676257; x=1799281057;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=;
 b=UaLLnaEsVOYLttHGVTDulKXbHWxy8So9PqjrRty7hlmMU5io8MevWwoHVmFIDjFU2q
 f0rdVQRoU6o+D1Q2fmDCNsBTAeiPKtpTQIq8Ws6O+vZrSSYk36RaEjFrwWmgWyYDTy45
 2g/a8Vr8FFr0HuC5u8+sq2eXen16a0p3Bvp65PvtL4tAPllxu3c9RUSoMvYxnKLaZfVu
 0fIVVb+jr3smR8jYmLBPWVKAx4nCwMr8IViDU+rsv9nlO2regiYQ185kZVREy9viNQ0p
 xaSvmwucH0+j23n7zpIyHYs7j4KA4mAkal1g+LqPAQbeYFF6NkYVpSgroxjWhMENLr8+
 SXhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798676257; x=1799281057;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=;
 b=zym2ygtNO9zyuZ2B6k2FdbZt8PTfDKs+aCgaamlgJ8KqhMq6vyqr/3EUvgttpQrUzJ
 0WRP//wgnc4LPIzl6f431J1BTlFzsxeky5K+oqapkwX+Y6zB/Oi//dsQBWLS3YpAdrid
 CGeIPHqclOM4rYu8HT6SwUMJDifDe28UCjkaqaGbKiICfy5UDWZ2//F3vKLjHy1wOASP
 7G7xe+n5vfKeubefxsgqFli+o1ovkZrk6Hw6IYUlZuZTuKcG1clAroABar4+rWjMVFpW
 +TbpRPb5SZ3ETCfzF7McF736vFIXehI5Xos47dme06J4jm6U+PtbpRo3Z1/0SEiSM233
 LwEw==
X-Forwarded-Encrypted: i=1;
 AL+hErFdAYyLWd4awpdfS2xQQJwBPa2a6y66N3niBfUBQ399m/cMINsUA82TlROsLXULa3gFmviRT2fEMR0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHPfjNOFtVwM/tFGbRwKQLnlt67WSjqVBmCUPjT9j/cSG4hFoq+
 DVCxsKuf/3zz5DaK85WicBdFiOdURRpZOZDLapaGx2+jU/L92moP7G0s7ZqAY58XnjYCWDhNkY9
 ew2N5susgRomibdohlulbODOXD51hvqiYoL3+B6EZy9SPBoWNU2VMbW4VMv2q70op1CWwhSg=
X-Gm-Gg: AZFdTZcYjEGSC04Yywpq8n0ZuxT2zeQ6kzgNiGLfq37neF/J5YvxlpcvxKGj6gU1EjF
 6kgPniH+7cF6ATNA5x8+ZO2WtHghat9I+KTxAIjIrMeXasQ9CoLC8GU2Qu0CO3MZEM61UBtWnyo
 TMP9Mv2UzzPkSvztLhmjigTslsW+3Ft3GrH8F1965Lmos0xhxKmiPL7SzLNI/SCdzJS0CPqwq8/
 bwDGrxBfrPbAr6vG+K/u/Cv4LjXuwfYGwYzS0bsDc/UHX+URlMdqoDtPGK+zBA8MMt411YLDzu3
 m5uKczNqn1Jik8TLoW0dWc1H8bMVyZ5JXz7ujUm+kKxky94UMWkydyN6xT2FKSEgLp7mqTvKrs6
 TmXH1IIQc3CSC7MUBpgfE3+uOhPj7yxZP+IQ9WKefoYcUzkdr4jynVr/lRGuEpVFAgaQeVsfjQF
 zGU7X6U92w
X-Received: by 2002:a05:6a21:3b8d:b0:42b:77fc:b9d2 with SMTP id
 adf61e73a8af0-430dabf255bmr25135840637.6.1798676257044; 
 Wed, 30 Dec 2026 16:17:37 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8d:b0:42b:77fc:b9d2 with SMTP id
 adf61e73a8af0-430dabf255bmr25135818637.6.1798676256571; 
 Wed, 30 Dec 2026 16:17:36 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce4bff3d33esm975318a12.25.2026.12.30.16.17.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 16:17:36 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 05:47:01 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: nord-rrd: Enable Adreno 753 GPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-nord-gpu1-v3-3-85d21872d466@oss.qualcomm.com>
References: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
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
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798676227; l=813;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=6u4QBHd4sd+gdgvHorld+OP+VBa1pW1pUZApw5YILjg=;
 b=NxfG8b8s6rGptZplXI+e39VKu3NTtwpXRl2ao8GH0/AQdBcIgKC8cPNkDd4SQ/Uxv/Ai5if3O
 2oG0jISE+rxAq0kEtRTK2i55JQj4ZFgtb/rpA5RCx28YSWMuGJsRqck
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: 495Z1MvrE8v41keJqHBHSZUDbgxLLieM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX4pRFDA/jsdiN
 u8wQ0fq/uNaGCyj7sDts4pFWkEJOvbe7RSQW8q+9WCzMj6isxNBFbbqUxouG35OVwt2aFIo0cHD
 s0h33cTqJcDF+pdsCeyWsCGWafFOq2E=
X-Proofpoint-ORIG-GUID: 495Z1MvrE8v41keJqHBHSZUDbgxLLieM
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b359f22 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Xl3f10jGzgz6Ja07nhwA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX8e+NY7N4mW8r
 KNpiz+ArOtfQBFSdP/ys3PsWYTeMPxFfZDWBQyTH4/vszqqzbWKTVZOqitJFJKxIE84Hl4/HUsM
 cBwghdfjiLLNID9VO9+t0eAY0RZ8FdvMvhSatbYwnIxo4ZYYoomWwJRZjylC/9F5AKXdJXAoEbJ
 q/1mVCStb5WVuL2fzGzmqPLvzD6PolzVfN6ggIv5vFBJTzYmrBuJEaknsaPAjqOCj7fbXsW8wac
 9iMigRa/BJEivmjx1uYKkFsxG1Ol3OOHnOrAPF82kfqnOKtyZz6HV6LgcdvJcKz2sseDLyoF/3K
 SLv+SAP22tUGmILQxrUF3i/wua4luqSvXn44ny6DzdExVo+7SmJWplJA5vtVScda7TO8+Dn8ek9
 gc1IUcznXhW21hZLNS7lKj07jraZ/z7uhNumr1oO6kLUexyyydZHvsxna75S8BXkwnVTiU9TTPZ
 fCTi0f0CHgYjvXQQ/Aw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310000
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

Enable the Adreno 753 GPU on the Nord RRD board and provide the
firmware path for its zap shader.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..b496fadee123 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -622,6 +622,18 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&gmu_0 {
+	status = "okay";
+};
+
+&gpu_0 {
+	status = "okay";
+};
+
+&gpu_0_zap_shader {
+	firmware-name = "qcom/nord/gen71300_zap.mbn";
+};
+
 &i2c7 {
 	clock-frequency = <400000>;
 

-- 
2.55.0

