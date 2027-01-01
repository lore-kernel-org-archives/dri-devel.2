Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA9E606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wf3vtWFb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77B4C10E50A;
	Sat,  2 Jan 2027 10:47:59 +0000 (UTC)
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com
 [209.85.208.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA6B410E1B4
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 07:57:09 +0000 (UTC)
Received: by mail-lj1-f170.google.com with SMTP id
 38308e7fff4ca-3c344338b16so80653611fa.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 23:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798790228; x=1799395028; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aa5yGH4Le0P4R+hUyL486gmqCONESZWo6TdUl2y+zWA=;
 b=wf3vtWFb/fA0iHyUD6PO06aDTIG9hWySrGrYQgUAZuRUSatLY9OJOAVGtKkouP679Z
 WMhMPXpyCZTvx1aOjs+C2g9RR99ynWTFHHf3haD2mGU7NABZRRoAxPEBm6p1u8AkXZGI
 yOoetWMLRS3U3VTFn7s7fod8Jbu9IjrEKaX7Qx/DHU/qQi8wgEiMDxwQA43rHMavuWLi
 yMyk7wKP5yciuf1cTBCqjF5/Sp8whA4UOezj0I76zuRS3fqe3rSRlu72kTK88Oc8ADKQ
 HW+sod/TIlPLZW7hcWND3Gb0l57Zzvs99ZxUQCT8CNxMgA6mR+EmwfusXTcXopSAcCpI
 S/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798790228; x=1799395028;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aa5yGH4Le0P4R+hUyL486gmqCONESZWo6TdUl2y+zWA=;
 b=JJaPdRVrYXOHp6BkRddq5gpwcmWRk1SSV78f5PP0y3T3w4yI6fbM6M8b9tmueuIXko
 pBNaxD+FYax9VAKFgTyhfR2H6qmRe+2UkyFZtM9YNoyz2IgHWVk9oaUjHfBYPVePzi/J
 Aj1CUWl4VyOAQAWwlUs9F9M9gcDkjXW51ZxqnXQA2eHD0yJqD7jZOvXXaTzNEnwIjT2W
 M7hUHfICJ6DCPNGBIXaaWVJq2oRL4PbtSl3qwNdl9I11p8ykekpt9OENmJgekhcz1iPC
 2+GChIM2QcJJYxcAc8FwRtJBzu7I0oyQ5LKekSy8JdN1Az3CHtBkbK0ZRZiT/vyPL0+L
 hBQA==
X-Forwarded-Encrypted: i=1;
 AL+hErGrd3/F/xsSXHvW9ZqRGno9gto0MloqLLmSSsmPaCYekOYQcvq6LpRpldkaPcDncgqPyufM+9hE9Ag=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGOdW6lzC3Ku6yqvkhQskukKOlhlRFtVqqXOCO04dGKbhnCNQaV
 itt+TyDM/iqmI/HCWZ+e0lNTmpqteCrDekqyGqvxSydOY1a3uaZuQtuH
X-Gm-Gg: AZFdTZenlS7ygcMaP6gcxLLe2BiKeEHuQLm7FNNJZNC5O9hkl8rov0ex8Q7x95E6EVt
 PnwmD2o7nxyecWpmzc/PEA2pLM+av78cUQS+lOHYTqEVxgJV+yFbu9ahFU5wTXfkN8Pqw9u4Kma
 7n7ps9QixKDzCRZtKDAFSZuhP/B6cemoKdPybYK7HtN9vcXC2BmGetWiK6m4/g7lXDc6h660bU7
 Rb1KmG0vGoDhqBom/8Xt0fjHXjhM/PqJr2yfFB+jsZo0cUoMPPjMxbuBdBOz91agYV20lK0ZUfe
 fD3Ztak3QHP7QvLXBk3VWS+g/iAVGLxFPnbr5zITUeXBMPJccHbmbYmT+LZRyAZEkyQP2vM/nPi
 EZxZPecF3//aJDeYtIRLAbVjkKRmOS+3VsTqyS4FyeLtzmJoWWUgdQrkgjBOaGK86AbaQGS0f1C
 5tZs/tbjnSDdk9+1Q5FUbtT0IUx2GxztWm/hAiGIYGxfSvp4PBnMOwWQmlvboLIXFSbED30qi5k
 nQVunbU6TXDLwtRaoCjTc+sCvxAUvxIyUpqEHpotpjuL86PwpQ5dSYkabmCFVoJtsscW0RXYpSd
 Sso8NqxlJUmqUxXkI6+50G/w3hFChaRKLjuXvk3/AvHaMIXqXzo=
X-Received: by 2002:a05:651c:211c:b0:3c3:a938:164d with SMTP id
 38308e7fff4ca-3c3a938172bmr56528101fa.1.1798790227967; 
 Thu, 31 Dec 2026 23:57:07 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.57.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 23:57:07 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Liu Ying <victor.liu@nxp.com>, Neil Armstrong <neil.armstrong@linaro.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 2/2] drm/bridge: ite-it6263: report unknown on HPD error
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.154-3-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074556.154-1-liu1298662399@gmail.com>
References: <20270101074556.154-1-liu1298662399@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

it6263_detect() uses val after regmap_read() fails. Since val was not
initialized, an I2C error can be reported as either a connected or a
disconnected HDMI sink.

Return connector_status_unknown if the HPD register cannot be read.
Keep the existing connected/disconnected decisions for successful
reads.

AI helped review and draft the changes. QEMU/KUnit injected a read
failure into detect; no sink was emulated.

Fixes: 049723628716 ("drm/bridge: Add ITE IT6263 LVDS to HDMI converter")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM64 object and i.MX93 FRDM DTB with M57 applied;
QEMU/KUnit synthetic HPD read failure. No IT6263 board test.

diff --git a/drivers/gpu/drm/bridge/ite-it6263.c b/drivers/gpu/drm/bridge/ite-it6263.c
index 7fbab47aa832..646b9133362e 100644
--- a/drivers/gpu/drm/bridge/ite-it6263.c
+++ b/drivers/gpu/drm/bridge/ite-it6263.c
@@ -512,8 +512,12 @@ static inline void it6263_hdmi_config(struct it6263 *it)
 static enum drm_connector_status it6263_detect(struct it6263 *it)
 {
 	unsigned int val;
+	int ret;
+
+	ret = regmap_read(it->hdmi_regmap, HDMI_REG_SYS_STATUS, &val);
+	if (ret)
+		return connector_status_unknown;
 
-	regmap_read(it->hdmi_regmap, HDMI_REG_SYS_STATUS, &val);
 	if (val & HPDETECT)
 		return connector_status_connected;
 	else

