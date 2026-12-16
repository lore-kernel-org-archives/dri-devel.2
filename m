Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9E2606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4yJVkJq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03215112731;
	Wed, 16 Dec 2026 10:41:08 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 143B2112734
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:41:01 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so1359083f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797417659; x=1798022459; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=a+UcHU3DKYHLe0gmdSTkg3JeSjay/qdGPVSUGt4qiFE=;
 b=o4yJVkJqq3neQ6zrtu17J7Sc7zG/r62GtKQC7kaIJ5SZh4m3eG1bR6f1YVi0yu+kvI
 LKwajE4emPgIIbahBwB2LeiUrD5beCkc+pVZeBjvOS2c/YGv1A49S+zgCskrtS0FA8mO
 tKlqJOeBsIk+6nM9mdcDNXUstqE6VtDz5s/i+OA9WdJL4C3jmUWlxpj/YFFJoEaNQSjN
 oOZdIbWgHhMWt49PK87AchOdv8i/4N5zAEvt0poEtpFqnhQJ3Sblti9BA3muSJBU+sSr
 hV2WL93q9W8/QWgGKs2lDr35saCAOvfmnUZQfCsx43NomJTI314iAKCXM/f1d9YjM/Nh
 nZ2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797417659; x=1798022459;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a+UcHU3DKYHLe0gmdSTkg3JeSjay/qdGPVSUGt4qiFE=;
 b=Ja56Y3wsEA5MOQ+F6zAeo2T3wjaeEe+cq3K3m7fFTrf97wb/QJz+l+9CJp7roy4EDv
 0XJfYjy60fNaLi68HvDY/vvmR2GoXpO7VmACjOT2e4ssQGu3IkPl9qupQ2cGkjjwUX95
 AKDdBNh4b/3y6/oAreyJA5AyreBPNvpwby4VxX02hL0ex8kvlGN/avzljyg42gsM0wbM
 j5b8fN5XzAz9LOHMHmWwxjsX0G/HywmwrGSkh269/hLyfX7d7KaVASeKkaLDppzWIwfL
 vpawt/jMd0PQ83fqsjwYw0BAVeyq8/Pf3SR2L0qx0MMt1SAq134fbBzbSYk7h6bSAMB2
 l6BA==
X-Forwarded-Encrypted: i=1;
 AL+hErHrRT9L0ok7lqXoLKX+m7+4AO2fg3bXL8A5jl3WqR9QYDZPqIMEou34v/Bs4qunnub2/xSQhpIz0UQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGG3LyaP6OygSCIiP96pR6LL4as2VbO7X1E1OUmK2wxDKehNcoh
 9uCTwbWEkokVyIdbiJh6RrC1KT6p3TbqPkFRCWePTkQ6f7nLLJDO1IID
X-Gm-Gg: AZFdTZdT8G1yduQX8JOyaSLsny1qIT/ZKmept3r7gMzuzPCa+tnQsg+QhK5eduq54DG
 fi6uVjpkgcqyFt+gd+gakc8XFah3JRoVs4KQTsTd1xxsk1JnOMhYAXG4SRqXTrOKSCERYJ5Dto+
 3SJ9qlBQFFoTygFSJBDIQa4DEUzPU0Ug9i0illpqhUyU2YgWo3SCrzmCqenl1jxMSMm+BS1hzOe
 +p+hzQX7zuZY1tybwecrd5LGETP+fLQTEO/q4P2xxTwXEppzV/IyEfpZmvRJlIczm0WTlW+ZR9C
 nB2X2tSHYrGfMbXO0JHGzlOvvpKpHXXkOSOeM/NgTxPyeKQS2BbM42psP3KmM8x3NlSW6aeaR4+
 ZFGjPIp5U8IBWgTHADDsaNADKvitCNZibjA+SyzEkbVwQTzD58VLhl276l8r8lefHzIs8FifPHG
 upVynsdWXvlNZj5sd6A7yWB/pTJDNd//6SiMP4fBuNuCD58jeS+QA3fjdkk14ARIaFyaKCdHXp6
 Tf0/OgmMjMaSethgqsw+VSFTHC9VwrdHhXGMJi++Wovy2z/0JH4BsyoKznxARsSLHwrdTyyh6g3
 hbGJTBapyr9kAgUWyrtEQ7V2rfPkd1Gm+ZnkioDMsncjRoJ5ZW9holGznVg+D25n9hCKdz4NqAY
 PYY8=
X-Received: by 2002:a05:6000:1868:b0:4e9:542b:5f56 with SMTP id
 ffacd0b85a97d-4ea7eebc360mr3353113f8f.37.1797417659369; 
 Wed, 16 Dec 2026 02:40:59 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e640sm4784380f8f.16.2026.12.16.02.40.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:40:59 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Jyri Sarha <jyri.sarha@iki.fi>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 3/3] drm/panel: simple: Keep the enable GPIO as left by
 the bootloader
Date: Wed, 16 Dec 2026 11:40:53 +0100
Message-Id: <20261216104053.3457080-4-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216104053.3457080-1-maximpedraza@gmail.com>
References: <20261216104053.3457080-1-maximpedraza@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Reviewed-by: Maxime Ripard <mripard@kernel.org>
---
 drivers/gpu/drm/panel/panel-simple.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index 4455de340c34..65dc5add4b38 100644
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

