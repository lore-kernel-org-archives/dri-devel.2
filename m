Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E51B606A325
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KBNErYa9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6269112077;
	Wed,  2 Dec 2026 10:05:01 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6425A11207C
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:04:55 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso66669515e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 02:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796205894; x=1796810694;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S2oBWQY4YC0ZjmEWrtFcuQTkmGpbio/fVNTY2Z5vFzM=;
 b=KBNErYa9Yn9j/f9IUQXuzyJ4hZEwFXffCRhhxapgn3nmK7Gs9Q9DHPaoRyhyJDnS1J
 nv4F+DHyHJwbK1g+BJbC9YMFilb7Ep0b9WOls8Ktl5PAmx4AjB1TgRF1U50rBMj4nsS6
 G0blCFaJ0T1vEcjYiDO4yIwBL5ZjqBN124DYI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205894; x=1796810694;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=S2oBWQY4YC0ZjmEWrtFcuQTkmGpbio/fVNTY2Z5vFzM=;
 b=0c3jD2HvZFY2i1BoKEDo0ETun0tiDOluf//NbjU8XHjjNADA1gQRSRhQ/Xmp/aBP7j
 +NqjN23xy6NdZRiZmPnLO4MNEo4BPg/1zMk4COeJEWnMP72s4IRKaR9MVp4UBTPnYRNf
 bHPdCjjUxg59tcAlMq4Fi3oaudQCWSIG7p4PEDpg+FUT/3Ye8kcjrjkIP1DmFe7xbFXu
 zOn09ZEdEX2U9aN/MhPDPzs12IC2wy/TLo2VI59hPpzEp/zgeSJVmpvhSHaWhM6y8fLG
 VVxMUfjUVyhVLNtBacffTkgh0JFNU3M6Ox7mNXfgG7dUmjTkHavKaoLigjgtExaV8BZb
 7Kkw==
X-Forwarded-Encrypted: i=1;
 AL+hErFJ3YegK2ezB+wWo7sleiMkb8PvOdYtPtfNDCP7LwKmX91mlyTsSnpRllDivec0Ni4VXPfD/DeofBk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/eIH41IhV+c4EY9nzGxD/01u/e/Ywhsnb78yeO7KP8LqH10+q1
 tlOdQSYtlV/dJgpB0A5fnK7cABzDB1U4KZDiDpT4E305g1kADGFvILBlZeCNh6HTWTM=
X-Gm-Gg: AZFdTZdIIFGq1nzBNtRiYRUsoNkzCbHuyV0AWtPwTeZ8xDtkftq6c6YVh/kunre7Fcx
 tXpYJviH3EsCVSpe8aM/DfpMEI6CYsEi1NlJLlcn10+5wiu9yPBqRqSruL82cKNdu5a9sw++IJ/
 PKCwslvqWkYvOA8UqNDkq/2rga/aVnMugYxhNZz6JOe/13EN+GRpzTfcRsV+TwX/dkm6awVynDP
 f0zgV+mO/xN4qh9p8hfNmb2Cm+9akE6ecpfK2GICH3+SAn2Y0GNh832tHzMvw3vhDrVklpktz7h
 s5cx48XasTsRKRvO9NlE1v8cnLWl2PO7pTyjlPvZyFLcrjab8ylN2Is+JNne+DwDjU6irlb4vUR
 4MSfEaBznXjA8djcWD1yNe9vpxXRBGPVYUKVEjZ4A4JBQ+SH8DcN6C7eZA9QHlTvk9JnFR65J7a
 Kh94CCNUhCf8hsSTaMbRNwNloffggDpzm/JctR1qO4BA3D26J1s5gwIYjy9rbhxP8YKd9l95MrY
 TLte5HLIK8cR28BDL1EqBuCKJjVHuNxn3rVZTRtd1qbcymsjtiPVf+yuHwJwZv1vksvY70fxDeV
 7RV7sY9udPAnzrqCKhfcjXSnexvqIW2baR8Xe3XzFnr65Vyf+2tIgakPlXqCXzsjgzpdyEZ0mHt
 Grag0CQ5eubHgEVQkepCX
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bb887ffee2mr755343665e9.9.1796205892720; 
 Wed, 02 Dec 2026 02:04:52 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884911e3sm1337258585e9.6.2026.12.02.02.04.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:04:52 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
 Leonhard Hesse <leonhard.hesse@bshg.com>, simon.holesch@bshg.com,
 Valeriy.Yatsenko@bshg.com, linux-amarula@amarulasolutions.com,
 michael@amarulasolutions.com, Matthias Proske <matthias.proske@bshg.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] drm/panel: synaptics-r63353: Fix the power off sequence
Date: Wed,  2 Dec 2026 11:04:23 +0100
Message-ID: <20261202100443.565075-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
References: <20261202100443.565075-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

According to the manufacturer, the panel needs 300 ms between the
reset assertion and the removal of the first supply, and 300 ms more
before the removal of the second one.

Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
Suggested-by: Matthias Proske <matthias.proske@bshg.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index 8c545e822296..d7f2499c961e 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -97,7 +97,14 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
 static int r63353_panel_power_off(struct r63353_panel *rpanel)
 {
 	gpiod_set_value(rpanel->reset_gpio, 0);
+
+	/*
+	 * Sharp requires 300 ms after the reset and 300 ms more
+	 * between the two supplies.
+	 */
+	msleep(300);
 	regulator_disable(rpanel->dvdd);
+	msleep(300);
 	regulator_disable(rpanel->avdd);
 
 	return 0;
-- 
2.43.0

