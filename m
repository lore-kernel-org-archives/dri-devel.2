Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC26606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sf/0llGV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 461BF10EC22;
	Sat,  2 Jan 2027 10:51:32 +0000 (UTC)
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com
 [209.85.222.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8BAB10E598
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 17:13:43 +0000 (UTC)
Received: by mail-qk1-f174.google.com with SMTP id
 af79cd13be357-9528b562a48so1052137385a.1
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 09:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798823623; x=1799428423; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:subject:date:cc
 :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
 b=sf/0llGV+gVxgCB+Vrl0QC3HZj1mH3p7GiFlidJmeyI57bko27MQQZpsFQo3D7J70i
 f8zFXTmNv4qhucdNE2F9ctgux5ftALYBbsub9VnaTqFxdD/2Ugmr6rZhc0KDi+K/FBmr
 9NLlUZx1H2Jfsxl+5jn8rPZ179Vs6LDJBvrPHf3XwwyTKv+d7v0QECYEaHS6i12kFkyd
 1S77n+M4j9n3ZFU94RW4rr7VCZ2H/tURuLfwCBO3mHzuYx7eNr/X1GlNu+Wkp096O6mR
 OsLGZv/vBN1wJacstBdjMqIcjaKpgGo8NMn12yeM/1NQRUHN1L9SXX9jdnEN0eSV9S/0
 0RXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798823623; x=1799428423;
 h=content-transfer-encoding:content-type:mime-version:subject:date:cc
 :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
 b=1HdFG1xHVF1nsBQORQn7ctmDO9z8T7XOWYbim2DPeMBy0n+RnTbU4k3qFuS29as0Gm
 oFIaniqTLdTTFfkpnGIWA5e+Zj7cxJmRB1HdZ22+9rzLlVC1kbaWDulvZ9ZK9xAzFCbs
 argiyqwLsYuobnqlYcgIvDGiIdJXDuUQYXwyq4mHP6HJrDi5emRnCo4eOzCs1Qwi3mFp
 M+98tUIFP+smoyfMrjXIADQVZB396MDER1iYhtQlIg2jkDJPEaK0tFWdQH9tuwW8aAc6
 uwQmrXLPyt/JyNJt4IAIRoU3nFuznMzwW0jn8T+Abr9o78XygsuJKNUlzbNFvbEtCxOs
 KpPQ==
X-Gm-Message-State: AB4q+uE987aloRX5aE3rohpBKsG6Z02tJo2KWvyBSmb60eajKrGarb3t
 f0lWMGN0YNB5wZXP1UATwZlwZQKNlZbhfn5gBFwJuTx4tlJgXDU1/zLm
X-Gm-Gg: AZFdTZdknyKUWS5a3+CiR4IGRdrs/mWCOdxHLuzK4+8M3Gdbl+X9I4tjLddSkMgAT3A
 /rDLtfL+PmtyW+8VPrY0kn3rKyjzoXbshtHf6FbyGpP8rDnhft8K7O13Uq5cq7gJS6IFEjJD1NY
 lBCrPgKGa6dL4Lk3V6yH1GGNOmIdIKaZQnqnyJNnUcFJLrfKbC/yQRwYDKOeA19S3BBZyzfWlHw
 YweNbNN+C9lwTSeh021Hru665/FNJeAVDjILySTZAzSxD/DXdEku+RjJjEom6FVpbkQTEu4ZWQl
 yt/jJu5URz7SlpmoFMcYXIEUZvgH+2kfKLzGt4UzbllYO9tY5FWGV+bEKQee6rEJgo/jii9luV/
 ItwrHZqDdwedtG6mKp4RWtddOY60Saw08uTu3GveU8OUc5lgLPNLOypr+AM2jQhGl5dZHwtcpS6
 qEYacplfb9NJFE5O+GPz+fjY0lseYmP71qXplNMXlP1q48B3Ibu2K+qrwfPhyh9D8++Fx50ssW0
 MNsXePPNcHYDhNYs1qqLXcDkeoSEysO0KCqbQ+tAKWBzQy6PA3XmM6H5d6/i4T4hQXSBxK5hrAA
 FySMhgL00Fdjf8zxh2E/LB0xjNImLlzk8GuFIO/QXhoPupkeh98kF9U=
X-Received: by 2002:a05:620a:a7dc:10b0:95b:d226:2acc with SMTP id
 af79cd13be357-95bd2262b99mr2899110585a.13.1798823622622; 
 Fri, 01 Jan 2027 09:13:42 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc350376sm3015286385a.3.2027.01.01.09.13.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 09:13:42 -0800 (PST)
Message-ID: <78e28421f5739e623438884bf1df8311.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 16:58:22 +0000
Subject: [PATCH v2 1/2] dt-bindings: backlight: qcom-wled: add PM7325B
 compatible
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PM7325B/PM8350B PMIC integrates a WLED backlight controller that
shares the WLED5 programming interface of the PM8150L (same register
layout, 15-bit brightness). Document the new qcom,pm7325b-wled
compatible and group it with qcom,pm8150l-wled in the WLED5 brightness
constraint block so dtbs_check applies the 0..32767 limits.

The compatible is intentionally not made a fallback of qcom,pm8150l-wled
even though the programming interface is shared: the WLED block sits at
a different offset within the PMIC peripheral space (control/sink bases
0xfb00/0xfc00 versus 0xd800/0xd900 for PM8150L) and uses a different
interrupt, so a device node describing the PM7325B block cannot be
correctly matched and operated by the qcom,pm8150l-wled compatible
alone. Per Documentation/devicetree/bindings/writing-bindings.rst, a
fallback compatible should not be added when software cannot use it to
match and bind to a device and still operate correctly.

Used by the Motorola Edge 2021 (berlna) panel backlight.

Signed-off-by: Leonardo Brstilo <leonardobrs285@gmail.com>
---
 Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
index bca00b774bb0..18110766e292 100644
--- a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
+++ b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
@@ -25,6 +25,7 @@ properties:
       - qcom,pm660l-wled
       - qcom,pm6150l-wled
       - qcom,pm8150l-wled
+      - qcom,pm7325b-wled
 
   reg:
     minItems: 1
@@ -217,6 +218,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,pm7325b-wled
               - qcom,pm8150l-wled
 
     then:
--
v2: split the DT binding change into a separate patch ahead of the driver
change, per Documentation/devicetree/bindings/submitting-patches.rst.
Commit message now explains why qcom,pm7325b-wled is not a fallback of
qcom,pm8150l-wled (different peripheral offsets and interrupt).
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/

base-commit: 4282ca8931bba4e3ad7c7ff52be8daca1482aa15
-- 
2.47.3

