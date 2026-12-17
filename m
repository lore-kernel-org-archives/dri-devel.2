Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F311606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dB1Y/bUS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ApyH6qJG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD6E4112EE6;
	Thu, 17 Dec 2026 10:09:30 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5524F112EDC
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:15 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7bvh02395333
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=; b=dB1Y/bUSHZExxYwy
 GSOp5G5f/aq2ceLPbVLnaPz1PSSNX+1xFWOKUWYp0373q8ZiQpQbpwDNd9484xG/
 mCZIs6BYC7xBXEEZl8/GiCxSwh0EDwyQxC2l2Un7cR6MFoUol/8erKCLg6+BJIkH
 GXdxBoi57U2seSL1db2xXfcUkfqNs+Q/RsZxyIGnKkValHJQPlFkJ6PA4uavpCXt
 RLzskFfCtbM4YZRjK359WveSbNxcgZnl9wxstzZ80LGZD4erLpgwovahdMXUCGHJ
 g3fSgj/kzr2H7gk1AUz6iX3BDRqT3cgoRoVd/cV1hxznOXVFmzEARm5M7XZqWwwL
 7uNYmg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkrau-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:14 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9210ad74fdeso9018586d6.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797502154; x=1798106954;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=;
 b=ApyH6qJG6j31kDl6o/3MKshr9PXCxVxrwqh5uP94iy61TZ+0ycYbGer0cr/1w9gidz
 rhCV7OLEP0IsSs+eMHxt0Xml3mzHpJgZzVYd01XmQIm3S/V0q7iGYzTnYW1PsIplysP0
 nHSGSd5w7A9WWX70Yf7Ye4ca22u1k1wZMNlGcBsj2MUYIDon7vbp2M467QoD32UF8+2h
 2SpSzLy/BzWJwzxitB+Gix9kXLagcuCWU6PBLeg1WdtvYHBDatri+x9ASDeVMbbFglDh
 gT5qWox49JnaT7+2IRgVelkFuHUbApU/zaMG48LetMLVmwDDvoZjIPa5fCyL/kRA4bnr
 QJeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502154; x=1798106954;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=F6XRJDhvrt8/oV28jblcZP0vmx46dB8mwfB/iOSrPNo=;
 b=KIdG5hf7zkkU00gjDYqKNDuDebYHJTRVj5imCnKJPht2hjeoWpEsGiORCriOK1wk/y
 yQYLT4WL7hGBNFNGBWCu/KeB8v8FcIyQT9Z72F7NH4Q7rcYL0ybOQdCHo6aZLmU9Vbvu
 H9+iUsMkbFwFoxgn5y/csZ+jnrHRH9rzHyw2SKUjoTU37HQW0xoxabPgYmplvQt0MVsI
 r+cmgcz+pQqGl51Yn4Ff3JcUQAUrznYAUcmfxunXGosSVaohFhWRmXzHQFLqcRs3ngPN
 NcK49LR67sxnfYAyjmtLJHWB1OAn6UdGluUIaw7K1L3cvpRrqHEH11/H01QQ+3QqSnl1
 xPXA==
X-Forwarded-Encrypted: i=1;
 AL+hErEGB9piT3+r8X5f7xM6D8m4sxqNyg3dNkGdhEVjSCbD/f44UxIyB9bYHEfKKRhhm3PYB7oZBZOwBh8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE7yRUoMS3wEY3Q9kDZdAzxFtXAm/ttBjJAQLDxGjUmmrdJD29+
 pTcMrFzTDfa1SOC9+i0XhfSvwVpfkSMsEbw80h14tELyzLLqHT9PcQ3jdr+/4dd0YcYHzH6mst7
 eJG3zGcg3JM2Aks4LdcTguehVtDmApGsDBxE+2rRrw8FTLnZC3uCVgF3elD9tIwAbu0By53k=
X-Gm-Gg: AZFdTZdNE6dSR6oKPgmdwwhY+6GZgawtLt56KCPYg98wlQ+22VJlwsf43qvFF2rCWD2
 0aqthTqENnGw2paPXcQpS69yFhjkrfTeOG3ZEfv0xyp0/WDxJsQBi+sI86bDdRgjYMii3L9IJdL
 XFCyY48VT/gZiZEs5Q4XIZGV34hZvDAIdF6jQHr21eD4zzg/jp7w9H0u2wDToSTZ4zPBDnSFErV
 Uw0PO+PkDcRa8hOWOdcHg8jczBCyxhZ/PjJfVMtws6d1xjUtp+ZxNnq2yTQ/ofw8Y4UHrCLu551
 RST6jTG19Roa08hmuchGvUskOyQbgbj5RDWieh/q/9MxelnoisZP/8y66gNa25qGTI/xBtXtII5
 bUXm3PZ/D9Vw3iQyZLiYo2rhyP7cJWm+eAktuNBI9g5xbql1G92ojDjQlHnHqLpLrCwzIPtfgTO
 wSyiQOu2AHc0TDRWKwGR3IAx7+ybqhzdMFNG3JumrZyjzEUqdVNXZ9MzClkgbocT8DNxbVun94
X-Received: by 2002:a05:620a:199b:b0:949:7fc8:c71a with SMTP id
 af79cd13be357-94f0e883ff5mr200332985a.3.1797502153756; 
 Thu, 17 Dec 2026 02:09:13 -0800 (PST)
X-Received: by 2002:a05:620a:199b:b0:949:7fc8:c71a with SMTP id
 af79cd13be357-94f0e883ff5mr200329185a.3.1797502153263; 
 Thu, 17 Dec 2026 02:09:13 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:09:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:57 +0200
Subject: [PATCH v3 1/7] backlight: qcom-wled: fix string detection
 brightness on WLED5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sm8150-display-card-v3-1-19c16f1f2afe@oss.qualcomm.com>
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
 devicetree@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4555;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=80a381R6+57qbn+NhL3zoQIJWdJcgYvFTBZoeej4jEA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TATt8WAtf7tr+MnVSVtFXTfaerXc3P1xoJL
 vk9wpnrbIiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wAAKCRCLPIo+Aiko
 1RGvCACgkld0/xEj0zLOv3UKuH80lHZxXB+vc6mXQoR2UDqT2XRF4Rjg+KaJAMlXH4X86eKAvL3
 BqIUePVFWvLLj/KFHKM3B8FqHS/vdiNErt+6/y4X6GZ0hFwR3GIW0sj1GYaK3V+Nu0fPfL82Zwc
 LKUDshV46AzVIYPRZOdhAYC5q6kdgf6FDGxvx7vHGv4dfnz6fGkzAa8viOUq+00pWPbfwib0juT
 4LU+WWipB5w3V7Zuj+LqB6nG2CWmZTRLL4ISuRLqb92vVisgmji+7vjz7KFL0r90/+jHl4pXKqx
 zbDsj86yRuIfMgogjkXOqi0uAapqzCwGdeCESfhIuiIeloTi
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 8tAJrweHwzhFiE6AAPTXVsdDAP5CMRsY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX3WuftP2aqXbH
 ok1je27Pp9yihNdAvaM1XSSbw52OskYpz0vvJs67QseJ0MOPNsSAhMp/X9C+SO/pxXSeG2+9pVZ
 ptKjxCq3z4HYd4dExM13ijzPmYIRFV4=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23b4ca cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=hFKwaYh5mWT670dYNJEA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXwAo/8L6elrgy
 i+7mU15G9Ntotg5oIpEBlybFpyUc1Ir6TyvsAcdWaEijxhCj36rKscO57H8yd/C3T5ntV/UJmJx
 clVhPN1O3nYYQnK9iLhatQALVUS2XvTK3pLZ2CG2xPIQ535QOGt82l602y2rDoL4dvQ6jJyPxCY
 GDXo/RBnp2nOPKoPY1SNfK+LHjHk4EZfFVqwkhns+EGHY6wvLSG0daDHzOI6dMudkxHf075QYx2
 aK0iEQpus5XX4No1KA6XXCYn6sHtnCWCjlWc+Akq27kj3T872MNzoZjtvUl8K/6YMVpKaP2me1k
 9kgc19+rq1hSvEZT+iNIcWXVHwKDtx9teOrwo/tYDnai7v0py9sD7rPGxDhIGPKFicpokQgzc8u
 f7lJP5xSkZG0AkKB2krHqmbDtAp09x6pjtaokyximKlSAjtqvkjE+rgYFHfNoK0tQ0eo1i2Uhv7
 PiFVGzXnxW4nQ3JN2yA==
X-Proofpoint-ORIG-GUID: 8tAJrweHwzhFiE6AAPTXVsdDAP5CMRsY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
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

The string detection sets the test brightness through
wled4_set_brightness(). On WLED5 that writes to unrelated registers and
the detection runs with whatever brightness has been programmed before.

Use the per-version callback. A WLED5 brightness write also only takes
effect once the module sync bit is toggled, which so far was done by
wled_update_status() alone. Toggle it in wled5_set_brightness() instead,
so that every caller of the callback gets the new value.

The detection runs at probe, before the brightness is read back, and
restores a brightness of 0. wled5_set_brightness() raised any value
below 0.1% to that limit, so the module would be left lit and the
backlight registered with that brightness instead of the default one.
Clamp only non-zero values, as wled4_set_brightness() does.

Fixes: 62a1d3f623ac ("backlight: qcom-wled: Add support for WLED5 peripheral that is present on PM8150L PMICs")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/video/backlight/qcom-wled.c | 58 ++++++++++++++++---------------------
 1 file changed, 25 insertions(+), 33 deletions(-)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index 6643ecc96576..27fe5203abcc 100644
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

-- 
2.47.3

