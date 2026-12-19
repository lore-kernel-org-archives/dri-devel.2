Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2530606A333
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BGoYqgec;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MFU//Nuy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F2DB10E6B5;
	Sat, 19 Dec 2026 11:13:21 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF9EE10E55A
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:08 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6uff1776262
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6wgyEWnDbAFcH/Ey7bngFvIJhutQa2h4kSLM5fW7yAs=; b=BGoYqgecBbD7wBQj
 uOIVUtifmEmNn261w05jgeROolqpdXH2tIthwBEBRpDOcxBbH50opT6BHYi+8uZ1
 0L0XjXMba8t8NLrwvbwbpAQ4WR19vxpr4RdFGWftWsVOiKoTbo6RK9VKyUmZ35Qc
 3n9XFDjkVk8al4UOYgCD+Wk2MTHvdybG48iLJDRu+O6zew38IXMx/bizwGARtuQl
 TkQKPi/jAXgepHzOuL+vrOsc+4r6uW9QtAj/RM0MApjTZk6UVL7X6ubeDmMQP2TP
 CBWLRj4Tt19DKaF3cpmD4IdKwWH5p5Eh/ctEiqYpoFoGzBelUZv5oj9b2CFWpZJ7
 GRzNJw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes4vj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f3969a2a7so511643285a.2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797678787; x=1798283587;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6wgyEWnDbAFcH/Ey7bngFvIJhutQa2h4kSLM5fW7yAs=;
 b=MFU//Nuymp477bQe/IV6XjrBHZQ/vPDCglx7rNxDYxwH86gGDCBo+36TJhntJB7QKF
 TJ5iPcxfk8EseFpl43/YT9a9cTAf9haKPmMVKIC+Tkg92p0YjfR5U9mBrX1VtL0ETUOG
 +iIKKexrAkFPVUR1sts4kwazu9NPW4CpIz3kImaT2RkxjdoYerUMuD9zhf81Z+N7t/KJ
 DeAp1nLQZv8/iO3feaintBVho3MaprFmXNqF4DzwEAhm8BaZ6amPwGJ9EkgKfQrehgF/
 8Ub9y3Tc1BTnHz0DCbwsOPoUgH9S0ttMTu3BRAk4xnL3kIArdANRFnvWUClTaNQDeL2O
 zi2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797678787; x=1798283587;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6wgyEWnDbAFcH/Ey7bngFvIJhutQa2h4kSLM5fW7yAs=;
 b=fxmdLu0SJHXASJfX626Zzkd82K7yVA/vQJ//gbOifIjy18IoqgeqpNUkig+qRzb96a
 8YN6UTFUw2HyKrb2TarwH7oEFTGC/YQM6GOpyx8g7e3JUZrOuJwf3kCfb0KYr0l6tcrc
 xH9uXwP8V6nF2xLufWXkV/XdXt5WVz++5LSMzAtYAKlRnT+lFNd8TN7/W+YwaZ2FE0kj
 wbDfiMBDEGwkamV/nL6SIUUEtMWxFxto8XEgML164OYruGf4XbcSuTQYw0trVlSMSs9S
 uRN8q48KXesY9O8Bgcjops6t0UOJMsJkxBv2zaETxNTtvd0oN/nkNI0ORVPTEBqFr62u
 E0jA==
X-Forwarded-Encrypted: i=1;
 AL+hErFJkcVbFbJeIWsAAIRJ5H5pHVJfwMo0Welw4IoC1j1W9NHgnelB/4yB0oQFlUB1hd+2nXhfvvkCi5I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHIG0vI5HLflSbnT2WeaQnNLOr/AD8F4m5rLCqf40w+1esSNSVg
 mkOWpg/whLDiiFWEZNFFulSu/x226TCsK0s/SCliO7ZPI8qZpT7FGVNyRlruhpwF9GPH8Nl6JwL
 rx9ybp5exTZFb0Pcs2dnLTANi0YHGIDHPKiKSbcKnEyzQnTVHnM6XmAF7Jj9UkSaCF0Yxnb8=
X-Gm-Gg: AZFdTZd7ymzGdo2kyHvWZ9GCA8YXg4H1vJVg9Msj11mqQn0dHrFHwNw4egLh5r8eTri
 GkwRHRLhhHlf+N199Xb4MO7lMVU6vm8cXmZgnM/LKhshYPSAnW5Cd9d7LmSKcG42t1YoKdBA5Z1
 retjBUBqVZ+7ql2UcV+uWS1icL2SOtPKjzzL4mVckZHrCZMwHf/K/W9xZb+5Rf7RFi+3xpj3UTX
 iFDc88qUqPIlG7QbuzdyhdwaoJhHwWwvt6ETRUtNiOc/bCTKaA77EBxBXRtBULPfZjor6wxNSR3
 /j6hFStdceBrvt9yR904mXmHmDgiGLVnF4n4qFO0s44FCPZCd5Ogr5v6WA8ccKISTI+hvY2cV6b
 qtIdsXPig2MnmS5FAvWTFFvQPNw1+vih7+wNjRun9KwdumFK9K3MBNhJrKMWGTj35iSIsdIlvdO
 CSVNwcpAuqU6INZR8IvrE43XNQPauBGDkdZrCB0BLli5sQNo+rYGjwWEut2ZnqWqIE6g0C7e28
X-Received: by 2002:a05:620a:2a0c:b0:949:5e61:97f with SMTP id
 af79cd13be357-951dea5f6e6mr250043685a.69.1797678786887; 
 Sat, 19 Dec 2026 03:13:06 -0800 (PST)
X-Received: by 2002:a05:620a:2a0c:b0:949:5e61:97f with SMTP id
 af79cd13be357-951dea5f6e6mr250041285a.69.1797678786395; 
 Sat, 19 Dec 2026 03:13:06 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 03:13:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:57 +0200
Subject: [PATCH v4 1/6] backlight: qcom-wled: fix string detection
 brightness on WLED5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-sm8150-display-card-v4-1-693ea967f968@oss.qualcomm.com>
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
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5210;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oj3Vfz/s0LUp4lv3/cV9ZvgTGuyfd2NsN6+qoQCz74Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma5iCItKqEgM4oPneovQY4t0Jv6QorBbgcqr
 95tlyBwtAmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuQAKCRCLPIo+Aiko
 1cK5CACneiUxJ0DcnKXV08eMrNKaGM1v9ryzWNRJmfh8gLCOX5nEMkNFHCL6/mQREwtkaXZxLw2
 EUqaODjYjwqn9xOnws40z7B/QtDDLeBR5m0Pr4DL+aMO8A9s3JyIfLRJai3DXvUm3u48uTRoal5
 p0uMAvpfpd7afIuWYSOftXMBbkkep3SWtm2aC2qFNGSv/Hqx0CPQ1Njk9ifgdbSeMtud/tqM0Ro
 +C+mEAR5aoZyFF8CeV9tz4bWwNWDDOxep0ek3c5PZsTNBMfFKYt5SoO+0CY/Sb5Ji3qlMr/edmI
 KAc0wPqrwfIOfoePUHwaLv63CDJpQvkk/SYSOv25tUUXVfNB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Bvt0hcaXwF_otlLmHWu-LkbYdoTCm20Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX2dv8ZHY03lE7
 tvyp1hwvkSUChib5PiG+M6RntTTnCeEf1rnO9yukLZio+yMe+Qo4bENNaJX9cuFNRRblSJFJdBA
 VW6f9CiK9RnmG2SyHyo9x1X+3SmXk5Se9pO6pKrmkLQH2i4E6autfqJnrkpc0/BcbxCYIcJFLI1
 Sw0OB/4oViUxkx/3DZuIlme4vz/uOj4RwNyTGSRr6HRWnwTzwmBSqACEp9OUZ2PyXPFkydGWrGn
 jGm5kkSyzH1Ltz9/2AgHIigTJ6eRb4CXmjUzPuHsX1W+fLICt7o8Xc1P22diGtDSRdftmyEjxwH
 MLyyfkd4DjJvTMYFqS/Rb1MPJ+1sIF2aRmHH3eAknXGtxwNC7tS9NjrgIWbYu/gKLazqIE95hon
 KYSCYnocYHsT0YjTJH5JJYr4dvjxR2eDLXQTkehyfe+5ZZ7sOcN+30yf3tnI1paSXmUkKXFIcE9
 aRBQwPpxOuumXyvMmxA==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b2666c4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=MVWAueR38zFJoML1kM8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: Bvt0hcaXwF_otlLmHWu-LkbYdoTCm20Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX1u4AOCF6UTYh
 weFrSNjJUlR56ZwG5GkDLDyJXwF+2ComvalfZ1S6bxUL0N5oS1vMcvfNmE4Ee8WXXkZNBpdIGpm
 Sri22b12FblfXjR2/TNWkmr0AkTiIRw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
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

The string detection sets the test brightness through
wled4_set_brightness(). On WLED5 that writes to unrelated registers and
the detection runs with whatever brightness has been programmed before.

Use the per-version callback. A WLED5 brightness write also only takes
effect once the module sync bit is toggled, which so far was done by
wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
so that every caller of the callback gets the new value.

The detection can run at probe and restores the brightness the driver
keeps, which is only read from the hardware afterwards. With the sync
toggle that would latch 0 and turn off a backlight left on by the
bootloader. Read the brightness before the WLED5 setup.

That brightness is still 0 when the module is off, and
wled5_set_brightness() raised any value below 0.1% to that limit, so the
module would be left lit and the backlight registered with that
brightness instead of the default one. Clamp only non-zero values, as
wled4_set_brightness() does.

Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/video/backlight/qcom-wled.c | 65 ++++++++++++++++++-------------------
 1 file changed, 32 insertions(+), 33 deletions(-)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index 6643ecc96576..a012ac2534a7 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -270,6 +270,24 @@ static int wled4_set_brightness(struct wled *wled, u16 brightness)
 	return 0;
 }
 
+static int wled5_mod_sync_toggle(struct wled *wled)
+{
+	int rc;
+	u8 val;
+
+	rc = regmap_update_bits(wled->regmap,
+				wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
+				WLED5_SINK_REG_SYNC_MASK, 0);
+	if (rc < 0)
+		return rc;
+
+	val = (wled->cfg.mod_sel == MOD_A) ? WLED5_SINK_REG_SYNC_MOD_A_BIT :
+					     WLED5_SINK_REG_SYNC_MOD_B_BIT;
+	return regmap_update_bits(wled->regmap,
+				  wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
+				  WLED5_SINK_REG_SYNC_MASK, val);
+}
+
 static int wled5_set_brightness(struct wled *wled, u16 brightness)
 {
 	int rc, offset;
@@ -277,7 +295,7 @@ static int wled5_set_brightness(struct wled *wled, u16 brightness)
 	__le16 v;
 
 	/* WLED5's lower limit is 0.1% */
-	if (brightness < low_limit)
+	if (brightness > 0 && brightness < low_limit)
 		brightness = low_limit;
 
 	v = cpu_to_le16(brightness & WLED5_SINK_REG_BRIGHT_MAX_15B);
@@ -288,7 +306,10 @@ static int wled5_set_brightness(struct wled *wled, u16 brightness)
 
 	rc = regmap_bulk_write(wled->regmap, wled->sink_addr + offset,
 			       &v, sizeof(v));
-	return rc;
+	if (rc < 0)
+		return rc;
+
+	return wled5_mod_sync_toggle(wled);
 }
 
 static int wled_read_brightness(struct wled *wled)
@@ -392,24 +413,6 @@ static int wled3_sync_toggle(struct wled *wled)
 	return rc;
 }
 
-static int wled5_mod_sync_toggle(struct wled *wled)
-{
-	int rc;
-	u8 val;
-
-	rc = regmap_update_bits(wled->regmap,
-				wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
-				WLED5_SINK_REG_SYNC_MASK, 0);
-	if (rc < 0)
-		return rc;
-
-	val = (wled->cfg.mod_sel == MOD_A) ? WLED5_SINK_REG_SYNC_MOD_A_BIT :
-					     WLED5_SINK_REG_SYNC_MOD_B_BIT;
-	return regmap_update_bits(wled->regmap,
-				  wled->sink_addr + WLED5_SINK_REG_MOD_SYNC_BIT,
-				  WLED5_SINK_REG_SYNC_MASK, val);
-}
-
 static int wled_ovp_fault_status(struct wled *wled, bool *fault_set)
 {
 	int rc;
@@ -495,17 +498,6 @@ static int wled_update_status(struct backlight_device *bl)
 				dev_err(wled->dev, "wled sync failed rc:%d\n", rc);
 				goto unlock_mutex;
 			}
-		} else {
-			/*
-			 * For WLED5 toggling the MOD_SYNC_BIT updates the
-			 * brightness
-			 */
-			rc = wled5_mod_sync_toggle(wled);
-			if (rc < 0) {
-				dev_err(wled->dev, "wled mod sync failed rc:%d\n",
-					rc);
-				goto unlock_mutex;
-			}
 		}
 	}
 
@@ -652,7 +644,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	}
 
 	/* Set low brightness across all sinks */
-	rc = wled4_set_brightness(wled, AUTO_DETECT_BRIGHTNESS);
+	rc = wled->wled_set_brightness(wled, AUTO_DETECT_BRIGHTNESS);
 	if (rc < 0) {
 		dev_err(wled->dev, "Failed to set brightness for auto detection rc=%d\n",
 			rc);
@@ -792,7 +784,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	}
 
 	/* Restore brightness */
-	rc = wled4_set_brightness(wled, wled->brightness);
+	rc = wled->wled_set_brightness(wled, wled->brightness);
 	if (rc < 0) {
 		dev_err(wled->dev, "Failed to set brightness after auto detection rc=%d\n",
 			rc);
@@ -1783,6 +1775,13 @@ static int wled_probe(struct platform_device *pdev)
 		if (wled->cfg.cabc_sel)
 			wled->max_brightness = WLED5_SINK_REG_BRIGHT_MAX_12B;
 
+		/* The string detection in the setup restores this brightness */
+		rc = wled_read_brightness(wled);
+		if (rc < 0)
+			return rc;
+
+		wled->brightness = rc;
+
 		rc = wled5_setup(wled);
 		if (rc) {
 			dev_err(&pdev->dev, "wled5_setup failed\n");

-- 
2.47.3

