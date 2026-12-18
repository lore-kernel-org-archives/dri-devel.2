Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493B460A3827
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQJi6DwE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GO2xgWkn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C71410F2A6;
	Fri, 18 Dec 2026 23:07:30 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3C7710F28F
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:08 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJR85l106700
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=; b=QQJi6DwEQkAvOJmm
 +fzHVNBgxhCRVn/jkV3Lv2I+YzQTTeeHWEQkGCbLaj63C1xwBMLnVIaLSLzVIj0c
 Cbo+pI1bSHTXxUtdLUsuazoS/xjaIIGiT5kP90nB9GQariLTU8nZNvYxjnDKd8pi
 xYUzpWPtinURmr3AAihPc3SwbyQ7TqAVONz06/VE8RTufVRvKjfmPEQ6UIhshzBd
 AcCTdgAx/sqLB8hvCozbJAaKbCfrVaSGD15bYSXbgjVuw17kJWSoWhvs5TJMZDUj
 HwfZ7e0DcR1wsutuVr9MLtUO55XPFB/c2uYDvYWW8Js66HQIu4mD5Y7HUOfymOPS
 ngqtyg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjuv3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:07:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f5844cb60so213250385a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635227; x=1798240027;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=;
 b=GO2xgWkny702CohjY+Xh0BQwbhOHA2Lmenk17s3nJvGC+PQ8kxs3RhMn/09YcHKpEM
 Sgodxc5WDVRHnz0kHTp8iJAhve6Ldcai/1dxqQHvXIZHBuhrWpcPPU88+A6fWd4zeGnd
 i3gleTjE6AzVhpRHw8JigX49b7ehu/amDK6tkgymK4qjctvtFqW72FP54XeQsxJfNnwv
 fnU6KBvBwDsRVZbRD+TAs4jX7BgGzlh8vpWXek1IPRaF8K8JJnB0LeEZvlwDx7jtXuGL
 PG3WspXySSbB0jawU7OgFzVh2/rQnBllWBnp6LXUcwgY5wmEaiEK4vkAioU8cVBauGdF
 jGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635227; x=1798240027;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=;
 b=MP7i28GzlnnVXz0JYFdv4Gu16y+LJoB4oumb58JbjdKdQt0n2zJBpvfKoRortURITQ
 TF7AYRzLMFfQrIC4RIzc+QRowmSO/N3WVPsPgcXKF/tKD4NMOzt61upPwfClyrilkwQ9
 VOetosiEHon5A0pz+ai6OO0e6SrfkbUjVokV5BVHjis3+X2AjwIytk5JE/5Zfy2MVG93
 /UQ8nxYrSaLLAF37ibQY0g3T7hVGK3iFa/WfxCuHsVL4gg9zmL6c2RSeNSc8OWAi0TW7
 uLtKhmWOR6cu5FDjW6LhPJvu3WTzgwDbBSawELf8LyhemaXyjn9tyjTCIUG2iI9l+QAK
 bT5w==
X-Forwarded-Encrypted: i=1;
 AL+hErGy01LMLGZqMH15Jz5iWZ7SMxBAzzA8PQA/hxOW1X7zIR4+6FJZgohYv4R6otaqGsCve9A+qix1AAQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHFraFRwLYxJPpkPY28dTWly1xGnhwG8CC1sNlbsvR9IFT36wj7
 lCFs5qhN6g1jV0mWoirIUpGE0tlVFeueXIDRA2IWQQU0AaMJCBbgq8YvPHATVtffs4nKRWfnKtN
 o//Wy0lpbEAnAGxwwfX8t90vRDQRRVSXCINminiENnyALFiKVXB7Cl6iq8dQuNUzfVwcoRtw=
X-Gm-Gg: AZFdTZcZjpdvcZawmSABSIw/x/tRRhvc9/CA/GO4dgXjQlJbnNoND+x2UAKQKr11ody
 ILRfduQNOroDZ6ta4k4oibQQCF7IM8D2HYC/npynwzaqRbgYoDnqfYfUohY9boxxY6P43LGnlON
 MEV30EXgIx9SyBuu3aP/hYHBSJt70C7rYd8sDUTWVZt6urGHVW+T54K52RNpMED9W0bx5lD8g5Y
 3OhhFBgsZM7BlcwHK40eqWm98SZLjkRZo9RxRvQN55P7CVaS4Y+BHD62taNgm1SMe5iWTOLAAot
 BRI67sPwf8UWD/ZVZauwatyWW72Sx6jo6AUISRjFa0tSxjC7zEcX0HAMZvJaVcrfxlwg0izQee/
 jf7XghCnDni6HM0gTlYdtILfcPjjM4Ttn8sHlGPXVhNFTTu2ALkowJpRL10fVuPXPRb9I5CujFZ
 SkJMr8BZ9RgQDII2KhnWgLS24Asd+lWhersz1gBJxr6k7xbHcdn+3lsOv1H4+w0FTwRmo7MDvi
X-Received: by 2002:a05:620a:d85:b0:93f:4a02:ed99 with SMTP id
 af79cd13be357-9515c3458c4mr293892485a.20.1797635226886; 
 Fri, 18 Dec 2026 15:07:06 -0800 (PST)
X-Received: by 2002:a05:620a:d85:b0:93f:4a02:ed99 with SMTP id
 af79cd13be357-9515c3458c4mr293884585a.20.1797635226329; 
 Fri, 18 Dec 2026 15:07:06 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:08 +0200
Subject: [PATCH v16 24/70] pmdomain: qcom: cpr-common: look the frequency
 up in the consumer's speed bin
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-24-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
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
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8vd9lwMdtsHcTPHaayDFX+UxBcde7y9vsUETTSbh7W0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwqKVi6iYO7aUSCW1EpBa2C7uf6xnCNBoIs/
 LGvChsGABCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KgAKCRCLPIo+Aiko
 1ekWB/4i+szwstk+WvV7DDh+d+etWRfz8Dw73FCXBmKFqSsTsvBFn+A9/Fl+TVX+7rEPieZw61X
 uV8SRDBI3LNslG35dIZSZb/kN11i4iNWNfg2MeQh0W0tHBoNP22vCu7lu7nfqRJ6Fayr64KBvGP
 N9kkRt6GZ59Z3D/7tTe3iOa0QdyH6kOfnBMMu0QDPPSKDS9DBU8tRL9enS+d4czAeBYwdSvKDYv
 9kqrw+y/XkjDBGSMRqI3Ys5YkBRNmEw+lVPkiUIIzTUd+vjEDAMDiIo/cKpW0yzSXnWVGRFI60J
 TVrkOgELWv0mIxGb5sTAdCEncR1NqvDIqS2lVVqn9/py18yf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: EctidAvGOSdHYhZIjf5-OQcTiaNx9UWz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX50pF/orwohFB
 WuftT2IW7kQC9yBAgx0Ak3K50BifObzkpEUBAdqVSq8KPfBfBVVAyPjeOjb96bdYhQ7MxWfdqq5
 VNNPwieDzVCunthSh7rlbG50plmj4yJteTQsab9lK9xzt+hQR4ZpUj3rHdR+BRG/qRlhmrNh9Og
 QuYuu0zQZGvZaybjZWr7aNGvR25OPTYO8zUoFTgJz5ujEEtSNsZF9BDvJ3685ZyCNwI5OqYPv9x
 9lELbdKCD7QGF4AQP47ckmI6oOW7XVqTgDJ/tnHa6rgPJWICdGYUvOtywLhZKu25YH1ygLGCHAL
 P9oiINUvzbh9zx1rNjouhFXuXPAvdpb8AxW4DwBXjAskLtVIvN/7FLqR6KPqBxPoLQLlotn2Tvl
 +rOXIi3gH5/L4+vB0B3fw6tvKNqPVAzS9BBMYBfTGfwOJrHBunJ1ZtlfPiagAqinjkyVCiRpW7r
 hJFgnlrQcEoQRDbTR8A==
X-Proofpoint-ORIG-GUID: EctidAvGOSdHYhZIjf5-OQcTiaNx9UWz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyZzF/tvn75a4
 bLB5kUeEj7iQfuxP6CxWAhI6Xc+pU2xw9Dlj+4Bd4ChcF6xjUdm1AeOwUL12unvLdayQ4h35L+r
 8PwbMsEgDY7EcSWLQh/7vtgkmZh6EMk=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bc9b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=hroLj8mE8pEiJD6meUoA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092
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

cpr_get_opp_hz_for_req() returns the rate of the first consumer OPP node
requiring a given CPR level. With per-speed-bin CPU OPP tables, the same
level can be required by OPPs of several bins at different rates, and
the first node found may belong to a bin this part doesn't have. The
corner then gets the wrong frequency and its interpolated voltage is
wrong.

Only accept the node the consumer actually kept for this part, when the
consumer's OPP table has been populated.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 35724815147f..af8d15355ece 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -234,6 +234,7 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 	struct device_node *ref_np __free(device_node) = NULL;
 	struct device_node *desc_np __free(device_node) =
 		dev_pm_opp_of_get_opp_desc_node(cpu_dev);
+	bool filter;
 
 	if (!desc_np)
 		return 0;
@@ -242,16 +243,36 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 	if (!ref_np)
 		return 0;
 
+	filter = dev_pm_opp_get_opp_count(cpu_dev) > 0;
+
 	for_each_available_child_of_node_scoped(desc_np, child_np) {
 		struct device_node *child_req_np __free(device_node) =
 			of_parse_phandle(child_np, "required-opps", 0);
+		struct device_node *opp_np;
+		struct dev_pm_opp *opp;
+		u64 rate = 0;
 
-		if (child_req_np == ref_np) {
-			u64 rate = 0;
+		if (child_req_np != ref_np)
+			continue;
 
-			of_property_read_u64(child_np, "opp-hz", &rate);
+		of_property_read_u64(child_np, "opp-hz", &rate);
+		if (!filter)
+			return rate;
+
+		/*
+		 * Speed bins may map different frequencies to the same level,
+		 * or the same frequency to different levels: only the OPP the
+		 * consumer kept for this part counts.
+		 */
+		opp = dev_pm_opp_find_freq_exact(cpu_dev, rate, true);
+		if (IS_ERR(opp))
+			continue;
+
+		opp_np = dev_pm_opp_get_of_node(opp);
+		dev_pm_opp_put(opp);
+		of_node_put(opp_np);
+		if (opp_np == child_np)
 			return rate;
-		}
 	}
 
 	return 0;

-- 
2.47.3

