Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711F1606A333
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IR60sV44
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4DAD10F6C7;
	Tue,  1 Dec 2026 09:27:05 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFF6510F6C7
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:26:57 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb55cda775so69766165e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 01:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796117216; x=1796722016; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3WSqUklcOamLXyNZBguFhOB7wzCWPxSbmEb7EC0egrE=;
 b=IR60sV44A2BCGfzQOTY+eu/A49FeVdxkcTHfKnCVlTOXAjMqT2BJo1RZLArVGYtcHK
 WgHjTwXXSMHSELUvhA4o4xb/m41G5k7YHYjPA8jKdKaJ2/D4Su8OQfWinflPC4nJXked
 NwhJwBqG+HM7sHgZYKT+Yn/a8j3aa1MkyFbi5ScJl6Dweg5IHyxpRn4kTgwJDIN1+1Ra
 Dypt6G/O6b4EGYH6Nav+YX25LaQg32kjbNNORfNwEvsH7/AoDoDxmSAZz1bBI3MnrfwA
 iQBlUGiueQFIl9NIBaB4RTVV7vS7PbomPV1R6jn9P6SLmWDoW2rneB8OcHQHSguyGBEI
 eqXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796117216; x=1796722016;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3WSqUklcOamLXyNZBguFhOB7wzCWPxSbmEb7EC0egrE=;
 b=iM1dR5ep5N8gpoiECDZ6D4Vo0mSzVxkFEBCDHUJNVdqV6TCErcc3uLfazTBB1N8/kw
 0PfTLgmAcOZvjQLPOm1KpilYav9wfTPVFdKjmniODY+Iw5HfxwByvwk/qrRjwFDeRWvZ
 HdRCCAyZqSIthaXTySAexDQLujMGyjoSMfCoMRxVoHT3G2eY7VlXXzP2jiY8YUK800FD
 cVtZ1zz88hawqSMhYL8SovNk+o4AH8H5BJkGOufXBZCMXtLtZmR1iJQnMwf+VQFFmbmt
 63OTQNx+kyV7dSWDb+MfQGI1qKAEe7G34NHCexRJW/IxDlK4ukzOp35/2kUs71pt16Vq
 9j6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEF8g5NvnjB6Ex87irPfXcsa3PxfLS0ef4Y2tAxZ3iHijY/RNfk3QppFOyA5vRnPPTWLDYD+L10ruY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/lkAGEASyXfPmHU1w+CSI5EvUPUqMDpUrOQgAED4oJp5nl+3xj
 NAVoF6wsRwGWK7vzCdTp37mhJATA9c4LpusmvW2XM1OHB532NX84W3Qc
X-Gm-Gg: AZFdTZf/YbfVt/XakK1vs88t2RILt+w/l30fPll2E6M/He33GHyn64y2tERJc4eB1m0
 F8NB2ttctYpPZLXOtpi3XzMObiVYB2MEGgir7+DekAlCu5uMwue+HUV3pnpX/r03fJGwOWu+joA
 KaBXtSivYJxs585aXL2oNDtSV9H1zUCfkM8lzz80eYBm8eq7tW6TXOglx83DG+CIlOUnJhCwvS+
 335+9+Nxsdxv/BXeEn9Scv+FHXmGXS+S3XpUR97A03EJ8iXUX9xnbXt1Dd84pBO+YFCIAmQHL7y
 o/NXDEC4YoeBAgOtyJZnm5ZlbZN7Bc8cDTVKyE6clF9NUI6RnXcknC5bCHEdEOJtOQNs6n9QHmh
 GxOqO2ogpeLrdtV1lzQzNHlIRM7v7z8KpY9BVwif7NJFFY8h+TmJ0ZpIrS66OztYqIzDQOazuvQ
 wC+knBA6E4YhXMebRC/EHx5DBf/hhoEZkQJymvqPi0wRP+EpYURCU8G28OKGnF0f7mJNjrrKB8N
 445SyTA78WB/3Pm24X+UWR6gkvrWO43o3Nb87KivbqqLDHBeUbSOFxFZ+HCalgTJuFku2KU1obK
 wUl4xASAzRD/0qpVfYrJrRVyfJKRDaPCBqo2z09elNQKPCMiK530xok=
X-Received: by 2002:a05:600c:c4a1:b0:4bb:cc50:1ff7 with SMTP id
 5b1f17b1804b1-4bbcc502006mr59955795e9.2.1796117215926; 
 Tue, 01 Dec 2026 01:26:55 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.116.4.158])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bc8ce06sm66497083f8f.47.2026.12.01.01.26.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 01:26:55 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, Jyri Sarha <jyri.sarha@iki.fi>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 2/2] drm/panel: simple: Keep the enable GPIO as left by
 the bootloader
Date: Tue,  1 Dec 2026 10:26:51 +0100
Message-Id: <20261201092651.240295-3-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201092651.240295-1-maximpedraza@gmail.com>
References: <20261201092651.240295-1-maximpedraza@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The enable GPIO is requested as output low at probe, which turns the
panel off and blanks a splash screen the bootloader left on it, even
when the display state is read out and kept.

Request it with GPIOD_ASIS instead, and set it as output when the panel
is powered up, since it may still be an input if the bootloader didn't
touch it.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index fe93f59c1d8e..01db22159149 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -336,7 +336,7 @@ static int panel_simple_resume(struct device *dev)
 		return err;
 	}
 
-	gpiod_set_value_cansleep(p->enable_gpio, 1);
+	gpiod_direction_output(p->enable_gpio, 1);
 
 	if (p->desc->delay.prepare)
 		msleep(p->desc->delay.prepare);
@@ -664,7 +664,7 @@ static struct panel_simple *panel_simple_probe(struct device *dev)
 		return ERR_CAST(panel->supply);
 
 	panel->enable_gpio = devm_gpiod_get_optional(dev, "enable",
-						     GPIOD_OUT_LOW);
+						     GPIOD_ASIS);
 	if (IS_ERR(panel->enable_gpio))
 		return dev_err_cast_probe(dev, panel->enable_gpio,
 					  "failed to request GPIO\n");
-- 
2.39.5

