Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66285606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRy3b9Zp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A1F010EB37;
	Sat,  2 Jan 2027 10:50:56 +0000 (UTC)
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com
 [209.85.160.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B32F410E4FF
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 17:13:47 +0000 (UTC)
Received: by mail-qt1-f178.google.com with SMTP id
 d75a77b69052e-5607935b21cso122726081cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 09:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798823626; x=1799428426; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:subject:date:cc
 :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
 b=SRy3b9ZpiE1YvhGH3hgYN2d6rQJHvEdLVthOpTotQveB+8wNafPolOSTHiXnNMudPT
 cBf6+8tj8wDfqTzlLUtZX47IvIbzBbVAs218u/qBtdhyej11MtQkGpzETgWmrM2NIocJ
 UzDAkfnMvOVC4byHAi+Qxj7c0hMQDWfD2KHeTS9UgUX8HFh6ufuE769LktRowL47bqIz
 zo1THZwk0qOVE46aY6DlIVQ6FVOpdnnNTUxeIaR3x3dOWVYDk1ZRzd+H1yzp9nKD4LL+
 LMIVWHVSWMhdGZXxmcIutyF8onvxe8lYv6tPEBxi+sZBGvM5Q82wLLTPacxREPrGLVco
 BKPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798823626; x=1799428426;
 h=content-transfer-encoding:content-type:mime-version:subject:date:cc
 :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
 b=mUknF+7ca2EmjNV5v4j/imSuHg2bIeTfXIrLdKkPweCffJvbjqOv+eKnIarVT5AQ/H
 8VtzfTgHCGrVVUapNOAEXcBl+Or6w4LJ5rEEolNmNkL59q2D9p9l9NWl5NYvam1CcfhE
 MqzLPuUe33KYm+BrisIqtcbbA9cxo/uTjclUBN/lnIKp5ZBsq5SfhJHHGAb181/eq73T
 6mt1fw96NAluaHpepK0v1OKKNDAOBwBwDiWTkaEwHngWtKN+tAberRe1ROyonVGeI1lQ
 cNyUexJPSMU3Qz4FdtWCa0x4ODJMqgSt2LP4pc+di692H8hCQMpNH3cnI2IvnJvZFPqW
 R0FA==
X-Gm-Message-State: AB4q+uEBVp2VdtjOCpseF0wkxWxMPIwy5jfwTadonxDWHmEy3/m7qSmM
 UJVAYaeyIMnXVf/qzJToDA0ZgW77NBNT/rMVnuG9qbmY+l2XT0UgcdO+
X-Gm-Gg: AZFdTZfgZ4/a7O6gVWVMS1EVtFSZHlI60GzEyb3YSNtWUBZcRDTexqNTy0UQVnszRJ3
 c6MjxExyQ9duh9PSkcVb7gwpyjma6KAw52n5PKPjbcCDs19Gs1J6soTrJldqo6CEDqLHSQ6yTBa
 dGul29qV9996xF6i+XHFb0wINbJpEnWMrRCBoinIqXdDwQHeCIBw0OKubu7rLToxTZkl9vQajyJ
 spZt1KA2NC+ynJhod0zAnVxtKwjo2h0d/KCB4Pe9OU4QfHQmTbFM9qmvWQQH3TURzKUJf9NGh3X
 cYSkuWtZd/FEu3zmcz+cy28s8n8u0mT6pRjZP6/oWZRJa9v+JBm48AwfEODAWFYRtqSn4EkPbhS
 iXHhq2DBBgVyyY7ISHO/7gYYcn1JypbMQog8xJO3ovY4sjQ5xPm1bmG1S5mRcm5T1BoUpKowg7Z
 MlBSFhkKLzD1dueoF74p5+438A3hut75errJejMXt4qnfMkmzKnrKdiwK+pnaJomwFSNeF/gm2m
 VQuHsxBgd62VvxyqzlhN32CSd37of851O+B+uJl6JC1sXCUR/k7FFkstxpPX/1AeAYEftd7+hJY
 T2oDmX0uQHoajxMTH9HOLSEhx31BsJJKNqVj8peHub86DcLDWn5854k=
X-Received: by 2002:ac8:5706:0:b0:562:5994:5d41 with SMTP id
 d75a77b69052e-56259945dfemr109930081cf.58.1798823626694; 
 Fri, 01 Jan 2027 09:13:46 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9249faef6c8sm272083416d6.2.2027.01.01.09.13.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 09:13:46 -0800 (PST)
Message-ID: <97f401cd60883a7444a00778eaea1377.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 16:58:23 +0000
Subject: [PATCH v2 2/2] leds: qcom-wled: add support for PM7325B
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Motorola Edge 2021 (berlna) drives its display backlight with the
WLED controller integrated in the PM7325B/PM8350B PMIC. The controller
is the same WLED5-class block as in the PM8150L, so add the
qcom,pm7325b-wled compatible to the driver's of_device_id table with
the WLED5 handling, allowing the driver to bind and expose
/sys/class/backlight for the panel.

Signed-off-by: Leonardo Brstilo <leonardobrs285@gmail.com>
---
 drivers/video/backlight/qcom-wled.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index a95eb6736642..49c32b6b30eb 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -1836,6 +1836,7 @@ static const struct of_device_id wled_match_table[] = {
 	{ .compatible = "qcom,pm660l-wled", .data = (void *)4 },
 	{ .compatible = "qcom,pm6150l-wled", .data = (void *)5 },
 	{ .compatible = "qcom,pm8150l-wled", .data = (void *)5 },
+	{ .compatible = "qcom,pm7325b-wled", .data = (void *)5 },
 	{}
 };
 MODULE_DEVICE_TABLE(of, wled_match_table);
--
v2: split the DT binding change into a separate patch (1/2) ahead of this
driver change, per Documentation/devicetree/bindings/submitting-patches.rst.
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/

base-commit: 4282ca8931bba4e3ad7c7ff52be8daca1482aa15
-- 
2.47.3

