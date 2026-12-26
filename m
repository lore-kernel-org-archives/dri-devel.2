Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984B8606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLw59jgQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C18EF10EA81;
	Sun, 27 Dec 2026 17:20:04 +0000 (UTC)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A51410E2D3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 17:22:22 +0000 (UTC)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f47a869962so17254615ad.3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 09:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798305742; x=1798910542; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=D15AxkG6MATd/36reO7vQz1atAiHpf3K6SdnXxbPdD0=;
 b=qLw59jgQqMj3BES3RxTsaTjk9yS6ff7LDZxZ51stnyv6rqDcGQUALQgUDsBchKuCby
 LsJ9OPu3fuRR+Vv9Otrzn1po4fIlIVq+A3+Bzy2YBkwMKAIZWtal/+4B8L5Z3s0egqtU
 ho0pV96POP5Rp4WvhQxGeXd85QI3qjkjl8m2mzjDKmsDhcADQlf5tYOl8QdaaXhmeFe1
 TCGUM4/y29XzEpdeP2SyKvtv72HSi3PwW1bOUueo8/8bYD2OjiWaN3v3n1kuaY5p9TnM
 V7+XRshNXt+CIKnIisfR8LQeErWr9EDpJ3OXL1+dJNSonGXfapoRXL+dAOjy0lehkiet
 SYnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798305742; x=1798910542;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D15AxkG6MATd/36reO7vQz1atAiHpf3K6SdnXxbPdD0=;
 b=0/9TXR0LCQhvxvWRoyA76VYklEs/Mbq3UntDUAbQJJVw/ov/2WSkEa8QcsPt0wN6cc
 Fxc/FqrXXqxwW4E4UnJwV3bJqe9Cp75xsROyxoePPhjryzaiKEzdJ+XCbr7Zmltb8qfJ
 GRWZKFS7ZKWd1PLHwGuQW7QYmIwZX6Kc7w+deiM24xMQSQK/dY3rruzkqlVF5OyTvZj8
 z28J6cTYkEMXtes0rRxDFskoEsdMMT31/sYs9pqizB0roHEIzAbcaH854rQNY2nDCvYy
 9vkei+8yodvyospYEYJ2o5xMVMqUW+dD6oAxVEwoos7ufc5EQpURCMVEpZQOxdle3pOA
 kF6g==
X-Gm-Message-State: AB4q+uGR/wH636Fpoo18w0xY4vwFWilOV/fXiFrfrEhPQPuEzDruG5qc
 a/9k603by8ctfbS0mZ8GcSOa6sR0lXEQCNrSQE4GKWX6+yHf99pjWPCp/3ZQ4uIA
X-Gm-Gg: AZFdTZde1bBb1T+YqIDcREX1q99P9EqW0RDMpGu/kGj3eLZqqdhsSNBqm4096IQ1Q6F
 ckgOxyF1JU08hvpZ9IRkuA1CJDJIq++WGTf6GO7Gkv9l2icDdZGydUThMZPmzJ3GaouYrnCAe9p
 FUhBYaoSgT9IhnpAgc+WdM/ZaWneiqb3yf7AS4SRIL/Rd6pu1CFTPI/45IfYAEKFcqfU6YaAlqr
 kHzQKx8LVeWWEoyiK5ilYvqZODHrhgVutW2kP9f/++rjNY9CcvwfZvHmCPcs08b6UF3tPlsAfQi
 AD/x+lX2jxfZDEifBbbYSN97WEfMameUQMjx5pptg6T3zJJU77SVP5nsatioL7acUtgrtV+ewb3
 C/yjR6t15tzlV1lSdW9A6v4v3U9lcE5hsOXat8ctPdj9BX9TppapJfbegHzNx9hVg/zm3EiKiB5
 OiRNtGgcoofYWSSJvvVlQ5ZaXDccOA0wv/sZWH+Npj97fBDm5H8XzWAsMumSECO24JvzlUH8jIV
 wGT4we3iUWNLUMR8oDKnwY3SlatInqjGP6kvWbnH3iMqqUOl0ksjweFdmYtkE7IFwMIQudhLWY4
 fiq9HmgdwySfYaAQ9ER4GRkDqk1JiGejwzjMkuLOfPcHMXF3dH/srwCEXoUFA4UKnPYmpro4iTO
 3Zdq1EKOBksKmY4ewCf+il8B1FVoGv6vq/LPTObdLZDLgGB1Y6g==
X-Received: by 2002:a17:902:e5cf:b0:2f7:5b57:b340 with SMTP id
 d9443c01a7336-2f77237252amr126327005ad.55.1798305741966; 
 Sat, 26 Dec 2026 09:22:21 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7610e4ff8sm106463845ad.31.2026.12.26.09.22.18
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 26 Dec 2026 09:22:21 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Aryan Sinha <sinha.aryan03@gmail.com>,
 Icenowy Zheng <zhengxingda@iscas.ac.cn>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Subject: [PATCH v2] drm/verisilicon: use ERR_CAST instead of ERR_PTR(PTR_ERR())
Date: Sat, 26 Dec 2026 22:52:07 +0530
Message-ID: <20261226172214.4629-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ERR_CAST says the same thing without the round trip through an error
code.

Reviewed-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---

Notes:
    v2:
      - v1 was not applying on latest tree, so rebased on next-20261221.
        There is no change in the code.
      - added Reviewed-by of Icenowy, thanks for that
    v1: https://lore.kernel.org/all/20261001163104.51165-1-sinha.aryan03@gmail.com/

 drivers/gpu/drm/verisilicon/vs_bridge.c | 2 +-
 drivers/gpu/drm/verisilicon/vs_crtc.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/verisilicon/vs_bridge.c b/drivers/gpu/drm/verisilicon/vs_bridge.c
index 503a4b3da..9a6df5ad6 100644
--- a/drivers/gpu/drm/verisilicon/vs_bridge.c
+++ b/drivers/gpu/drm/verisilicon/vs_bridge.c
@@ -327,7 +327,7 @@ struct vs_bridge *vs_bridge_init(struct drm_device *drm_dev,
 				       bridge_funcs);
 	if (IS_ERR(bridge)) {
 		drm_bridge_put(next);
-		return ERR_PTR(PTR_ERR(bridge));
+		return ERR_CAST(bridge);
 	}
 
 	bridge->crtc = crtc;
diff --git a/drivers/gpu/drm/verisilicon/vs_crtc.c b/drivers/gpu/drm/verisilicon/vs_crtc.c
index c24c1588c..3220fd774 100644
--- a/drivers/gpu/drm/verisilicon/vs_crtc.c
+++ b/drivers/gpu/drm/verisilicon/vs_crtc.c
@@ -172,7 +172,7 @@ struct vs_crtc *vs_crtc_init(struct drm_device *drm_dev, struct vs_dc *dc,
 	primary = vs_primary_plane_init(drm_dev, dc);
 	if (IS_ERR(primary)) {
 		drm_err(drm_dev, "Couldn't create the primary plane\n");
-		return ERR_PTR(PTR_ERR(primary));
+		return ERR_CAST(primary);
 	}
 
 	/* Create our cursor plane */
-- 
2.46.0

