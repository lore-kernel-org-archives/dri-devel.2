Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9707E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 03:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iDS4x0Ap;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESQWqZfF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D76FF10E062;
	Fri, 25 Dec 2026 03:47:17 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A71910E062
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 03:47:06 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BP0Rm6U1928774
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 03:47:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=E8WVPGLdzOu/Uh8JT+IC18
 8jv0sze226soO5o2gQqm0=; b=iDS4x0ApYpYtMdEnHzb70eRPLJXSmllo4MYd29
 gbTQjf9D/vtb7RaQIrnBw5Gqw3DSWWHzvWTNnsvIVxtfRB4ZmbLzVq1ZtJwGpoHj
 sfj3WU717bcHwLyjU+e7AspfIjjqlsnYRUWTLK5ucsnJCZdAZPQlAZ9DW/fLfLK9
 iImjJkPwaIw71IHI9eEChk8jIpu1q0uA1ZkmAnwNsXUUr9MHFm8UTu0YIBqmohKf
 VbfXvaDdMaPE6q2jijG0f4aotfTVwU/ag+90lbf5M9o5VjdOuqY5SGXuj418Dv9/
 wV/HcTr4Uy7WxZ/r2WHrlfcsd9W44FRFlhO9YFO1KocB8NDA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1rnjaud-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 03:47:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-953314b4437so644478785a.3
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 19:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798170425; x=1798775225;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=E8WVPGLdzOu/Uh8JT+IC188jv0sze226soO5o2gQqm0=;
 b=ESQWqZfFIUnst69PIMngb3XIn9YRd4nj7xLFKJFHIEwmxTm33AuH6S7Hwuwf+Cdaay
 DH8GpRBabe/Dykx5xtgT5NCJUI7HnD+jJUrnzD844dSlEKLyhIZ82Xiygvg/McYl8xdi
 zHuBQnCAEcaP3IPlOWLDEc7+dKXi3kLyXeyowfinosaMLUKq0NXeqFfoUAbcsxMFJ+iZ
 iG4JQAYA4oQQxIXOBRw549/UMj2JZ14ImsKMp2Xlj10HXnu0is6wqBFfTKzXlZfLHSSg
 OFCtCayzL5N30V9IOU6xQ9e01DXTrF6bItJNUqP9fi6OPw9Kpi8Jwvp8tpYD53v5KbjU
 ca9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798170425; x=1798775225;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=E8WVPGLdzOu/Uh8JT+IC188jv0sze226soO5o2gQqm0=;
 b=RsHbGD4rePDQB142UTEhlBfgrCPPVx/H1P5SK5yxE01DdSCOmTeQQbpZSaS2mBM2mw
 lIO6P1BKoQaNV9O/4fbknWjV+I/xa8b57Pj8I8tiGjMCYjl4WktjxKypbws1/XMtOlH4
 qML1cOWRhByndHIweV+1dNXY4yozcbQc5r9RCkSzpO4oxQZk+LlHrtXp9Inhv3hF8zUD
 SntxU/5nsJWR9lVnD0i977/fGpJwDPuFAKVMIp72TRhHILRhn+XU3vzZo2LUHBwqK0TE
 e25Tlh3vjTgC9fC/oJri1PKtTlx8wNBGy14RhBQoyBUBmGaSjFl9EQwsSCqFi2OBcqn1
 KDwA==
X-Gm-Message-State: AB4q+uFRSKqxfe52eflTQWVQcMfg62bve5fWDcbFPfaOluf6e/L0enYO
 0QaZ02m4RyQy5e+FljjFmNUdgCYvsaqbrYSFdKJWP+DJE2CptDtQoSEi2ZjkXdBFUx44em3BOKO
 /CsEywWhWqJSlBSqDQk7CRyi2c0AdJtQ6Jn9DdX9Aed5IY7DqGdGyRokvXlx8nHpcK5bh82U=
X-Gm-Gg: AZFdTZdSOW5Wr5b3lLI2carCu6XBIV7UzP7fa4csImLRO63+WCDkwLJXfBd5wp0on5q
 g2tsgacHTXo82238wMAhlSpAWGGi2ljoiwm3vQITjsuAdUDveEehOD4CkR9xOzMu5chYXMZnT1d
 7vvB+Ni6q4xPGeulkbjHINqPsziJnyS6N6PPXbu9YTE6IrkDM/y9XV1MLlGxi8oJoPmDswXFZj1
 yUWeqeRArbrd5qPsS0EkJcf5l6Ut0e+T+kJHSQEeOESJg4lc4h0uYXrVYcoG4kDvhOyahKfNdTU
 ZYFqakaLt+EMtDK18rKhWL6UWaImN34qckvHugN3bqqYgEpzrwRcGQz/9NYDiLDyDr0K9bTlWSe
 M2UF1l6SkYKJ0WJGKZpnqq03NENl/cUOtr+V2lt6pV24Qm8RQ0imh+tVMvj9Qr2ErpBpALvQHiq
 +xlqms7xYKjc9LrRVuCD8zJFR70nNVxy9ZcNlxyqiz3J7iM4Y1lIy0pNse0vsySkKG65aGSMi3
X-Received: by 2002:a05:620a:17a4:b0:94c:98ae:141b with SMTP id
 af79cd13be357-9562b36677fmr1985926085a.16.1798170424744; 
 Thu, 24 Dec 2026 19:47:04 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:94c:98ae:141b with SMTP id
 af79cd13be357-9562b36677fmr1985923885a.16.1798170424288; 
 Thu, 24 Dec 2026 19:47:04 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5ccfde51csm849410e87.31.2026.12.24.19.47.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 19:47:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 05:46:50 +0200
Subject: [PATCH] drm/panel: drop the unused drm_of.h include from two MIPI
 DBI panels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-panel-drop-drm-of-v1-1-a1c78fb78c45@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACnnLWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNT3YLEvNQc3ZSi/AIgkaubn6ZrkmqZnGSYmGaYYpGsBNRXUJSallk
 BNjM6FsIvLk3KSk0uARmkVFsLAAqoud91AAAA
X-Change-ID: 20261225-panel-drop-drm-of-4e9cb1af1d8c
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1512;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AMa8yRv40ZyoZik2vXXk3mlFCwH7CMdKA1F1b/frY1o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLecr+ub/6yum/sOSeJWn7IewCzL7eWC9gxLZz
 jWGcRxmTXqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay3nKwAKCRCLPIo+Aiko
 1bTECACk37NZIJyIxpMUBuVGoieuWDHXKR7PpTCmevHNwOioeUImTHgFfciPrHra5LVQURsSTQM
 ozbzWbr+bzUkyU1JSv4KCR4wvAwrrx+mqUYjM/juJEUDVH5v12hB2tZYLUD/lSj1XkqQKpg5gVb
 7uR/7101rk9xGEb57PjTy1bOW4iw9K2lBWkebEkiNIA4+4dtqVIkUNpl0CS7XEV/Rkvc94MaE1x
 vwCWDOa5DpIG830dX26oX0hbpphrEeQZ/gxladl5bF7+AoC18zwQ3d1SsU3DKOAL8En/ui60k6b
 4LK9HiSP0nLwwUQXU6yrxyvlnhaC74RZuY1v20x/hgWuZ9zc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxNCBTYWx0ZWRfX2C+nnNRF7Xu/
 +dQoHflR1ZVP7tePunvlUnT7wOrUtzuAulwgmiwuMRLPB+bFbej43OCllaqGyB8Fy8tKQZ88IWv
 WMol8qTaesMG5XnCP/kNYvEwC3qq6BmmZar1JQpNkUIoA7TwItAgISC5pUGtFTBAO6GXxNf6Xxi
 9U6KbuCyOw/LZO12eL0rlQZAsMfXTHIybvOSuV2OgQ+NlfMTZeQkdhTgWGifHEeIohw5UBk6219
 FORQi30x6GvLS+aYAfjRRhZerLfWtsWbESK5iTPiy+VJyTli86jDZtFO9ASyIBHwRiSJkmsqImT
 j+7wre4wDPDpeE+aURZA9ubw9pqJrrSvHm7OgHStu4jECqGZN162zToNCjE40p4qY69kCntwQCT
 DBMW9Otp3/5jLJvx8AdIFkwZ7Qs4pzbIOBBDUzSWfLjVTy8VyCta9u/jbbec5Ieby8l9ST0P3lO
 Hb75be/35GR9E6JJePw==
X-Proofpoint-GUID: wRGdCk7GjlASOo_WuY2E3sJ--scOxO2s
X-Proofpoint-ORIG-GUID: wRGdCk7GjlASOo_WuY2E3sJ--scOxO2s
X-Authority-Analysis: v=2.4 cv=FPiOVOos c=1 sm=1 tr=0 ts=6b2de739 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=a8uN4Dpj4jvTqCAPMDYA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxNCBTYWx0ZWRfX0eR2ECjBHGo1
 sPwNfTW14SsJbTmChQxv62V9PtI6ypBvUSSSzybj0H1uMnAEv467fa6Z/P1HtjquusFMYzgvYKz
 WICXerGpveEojG5BxtE2BCsoEqx46oM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 impostorscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250014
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

The Hitachi TX10D07VM0BAA and LG LH400WV3-SD04 drivers include
drm/drm_of.h, but use none of its helpers: the only OF-related call they
make is drm_panel_of_backlight(), which comes from drm/drm_panel.h,
included directly. Drop the include.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c | 1 -
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c           | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
index 83c2af1be975..fc0dca105f58 100644
--- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
+++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
@@ -15,7 +15,6 @@
 
 #include <drm/drm_mipi_dbi.h>
 #include <drm/drm_modes.h>
-#include <drm/drm_of.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
 
diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 557bcb6f2ca7..19027aee3441 100644
--- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
+++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
@@ -15,7 +15,6 @@
 
 #include <drm/drm_mipi_dbi.h>
 #include <drm/drm_modes.h>
-#include <drm/drm_of.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
 

---
base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
change-id: 20261225-panel-drop-drm-of-4e9cb1af1d8c

Best regards,
--  
With best wishes
Dmitry

