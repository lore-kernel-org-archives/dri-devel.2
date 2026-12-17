Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9DB606A326
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 01:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRM6R160
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDE1310E055;
	Thu, 17 Dec 2026 01:18:50 +0000 (UTC)
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com
 [74.125.231.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A19A210E4FE
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:18:44 +0000 (UTC)
Received: by mail-oo2-f10.google.com with SMTP id
 46e09a7af769-86628f432easo61633a34.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797470323; x=1798075123; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PDJ1TjTQOTHBEmY+LI0Ip1znFrTPHu8HxfK20zdCjGM=;
 b=xRM6R160ldz2iSrb1G9XTLOOjpxiu5i4QSX/gS2DMLW4G8z6Mwz6IEWmIAskqE3Kpr
 srJwMoHD7zFl4IjlggrCMflqxNkx2SFSgcS/17Y2iOibCZLLz5Aq07gZmST8xmr9YUSq
 OiQQAnHUP++MXYWeqy3QaGfJ+gQYrvVi8VBIXboTulmhxehBzcOV9SxY/zFt21ri182E
 85zfmlmEg9+BpK/ozWXUf9Sss6xniwHDhoyhLuxunIJdL4SBrY4vURKQsnEqMWjKB4q0
 /BInB5WdoTRYHOkrQ1sHcHQJuNeyX5VTd/go4qDVQULylTIEwaiFwitw8zsJpgPpyn/S
 OQCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797470323; x=1798075123;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=PDJ1TjTQOTHBEmY+LI0Ip1znFrTPHu8HxfK20zdCjGM=;
 b=u3y7OiETeASu1TpyyR8DLTkqLVJzj+Xh8T9fvGZ+U17WdvBtADC0Fbvspt8YN6aRRa
 i7CNQGMVZ/ktxyHqzFQrokLEhrLlxwJK/CmPSOMfVfQMjRaB6WHj8HjZlrnWjAKu4k88
 eDQHrYtC16N0cF/GaztNIpTuINt9/4uyspcWUxvsDSZZFXQM38X+O16ejt4p3mYLmyAw
 SmaLIr0ZjwhMj6hIv+N2JtMvtpQsf0RemzbestPtk1P0eofojwmFR1nDDkzU13d8FrMz
 NBZCcuymGmu2ZRD786eoY/ioK8FaolDeGw1kwzN6q13iY6E0lMkCH5bFGC6lO7L3eLwh
 p91Q==
X-Gm-Message-State: AB4q+uF1fA36Bj47rrNkywkW5XJDvnF07804Nc2XKkzqWqjVMBAGOX8U
 0r/QmkSiVp1+BolKv2dnGX667evzAYma8MjbAbZn4vH63xcTDA+MYjmg
X-Gm-Gg: AZFdTZexQwO1mOxP/ybvFH7KoJOjxqSVb+txvEJKgp3qwZqdIXJqNnqg0yw/C1R3H/n
 969ix//av3KmyAG2MSzXhRBHQGct6HDrmhpJdFpGr1tefFDulOhVr0o77xi0d8zcih8s9gRKLT5
 8Lo39gzMlWa0LDdOAdAHRstqxGMSOcJQDEeJRyjXcV2+RjjdvlRiyESeO14jbLBdS9DJOiWpqBs
 R1L1vAGnqTmJ0eeJfiCr/oClRx6tEA20SzLpjc8s3Z5WbHNNOjeRWFBDDey57tRZpzanGv/513c
 cX+L9m7CZQXUDEoR+ijeGCyLPbJa20l/s/o/hubtrvzYlMt+fIw9KSDfEBs1ZdUEZqY1xgaVnDz
 r4pjCdgOVc4SIzca+XC6IqkN+cMq3tEV/LNCxEYtBI1dMK2xyKvjVsGxjhUosYzDpzokLDqOjlz
 3Y+Hm6tGU2iQUHX0h8XgZQuFmE3D9TBCVh3uzwMnrmdaQyvBTGBEbXTUm/Dxhe2HeKwTXw0VoIi
 oWDrsTaH+avJ9Zb/sF9K5QPa3WlUdQEVeq26vKgKG41/VVl6yXurHv5vLWbOMjnFtMXwOAmmOK0
 nD6tJbIAy+I7i5HMgX6V5kTB04kEIZ0jWE0BMntuW8SeOg==
X-Received: by 2002:a05:6830:b12:b0:863:43a6:244c with SMTP id
 46e09a7af769-866304bb5e2mr330335a34.6.1797470323620; 
 Wed, 16 Dec 2026 17:18:43 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::d500])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961e02a5sm7388015a34.23.2026.12.16.17.18.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 17:18:43 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Wed, 16 Dec 2026 19:18:33 -0600
Subject: [PATCH] drm/mediatek: mtk_hdmi_v2: Mark the bridge enabled before
 signalling plug-in
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-rbrue-sheldon-upstreaming-mtk-hdmi-v2-eld-v1-1-d42e1a982933@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBuoGRTXq4x9qI02zFZJVAbi3
 Qd7F3gXGKuwQXQXKJ9islaIrm0cjLmvM6MkiA7IU2g9BdRBD0bLvKS14rHZrtwXqTOW/YM5FcG
 TkJeElKgb2YfH0wdoHGzKk3z/1+t93z/ihOyvewAAAA==
X-Change-ID: 20261026-rbrue-sheldon-upstreaming-mtk-hdmi-v2-eld-2d28ce063906
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>, 
 CK Hu <ck.hu@mediatek.com>
Cc: dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797470322; l=1576;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=4ZYvZTnnEZdHwVVHIvQL3SYEtlN3t3rUac7koVtmjus=;
 b=265e5DQaQC32CspZLpuWVDjmZQYM59SXzTb/bQ6wHm8JAeTXJerXa7+Lib3g9hxTiOiUcZdie
 rTt7cxycOuYBgsw1PFa/EL0jbkhwV6oOQS0YQeUaVnxMuZ2LwYx6f1L
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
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

hdmi-codec reads the ELD in its plugged callback, but
mtk_hdmi_audio_get_eld() returns zeros until hdmi->enabled is set, and
atomic_enable() sets it only after signalling the plug-in. The ELD
control then stays empty until a stream is opened. Set hdmi->enabled
first.

Fixes: 8d0f79886273 ("drm/mediatek: Introduce HDMI/DDC v2 for MT8195/MT8188")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Tested on the MT8695 (Fire TV Stick 3rd gen, not upstream yet), whose
HDMI block is a variant of MT8195's: after a replug the ELD names the TV
with no stream open. Not tested on MT8195 or MT8188.

This patch was developed with the help of an LLM coding assistant.
---
 drivers/gpu/drm/mediatek/mtk_hdmi_v2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi_v2.c b/drivers/gpu/drm/mediatek/mtk_hdmi_v2.c
index f0277fcf3345..ad027f593157 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi_v2.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi_v2.c
@@ -1062,10 +1062,10 @@ static void mtk_hdmi_v2_bridge_enable(struct drm_bridge *bridge,
 
 	mtk_hdmi_v2_hw_vid_mute(hdmi, false);
 
+	hdmi->enabled = true;
+
 	/* signal the connect event to audio codec */
 	mtk_hdmi_v2_handle_plugged_change(hdmi, true);
-
-	hdmi->enabled = true;
 }
 
 static void mtk_hdmi_v2_bridge_disable(struct drm_bridge *bridge,

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261026-rbrue-sheldon-upstreaming-mtk-hdmi-v2-eld-2d28ce063906

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

