Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888F3606A332
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=DPik0iK8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CC9411207D;
	Wed,  2 Dec 2026 10:04:57 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9314310E8DD
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:04:50 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so115139685e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 02:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796205889; x=1796810689;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zE/i7h3sWSwZ/xQvKIfhwY/1XgG1n/DcUayBMXAm0CM=;
 b=DPik0iK89LdbwkxaEsvZ9maZpG6+v7UeBgSr5arIF7wNSjdgm4Pc/Qu+eMNYEHDaow
 QacY/+udCeaXBI7dKXPPTmC78y7EKMPMQOdgTuuG0AgHIKPu5xritWcsMMi/hiPMKRYs
 4jRvcsa4O0u33OP1bk/rBjfIZTxFWmNrja3+k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205889; x=1796810689;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zE/i7h3sWSwZ/xQvKIfhwY/1XgG1n/DcUayBMXAm0CM=;
 b=MQzoFwIs8ocawcDHp2vgdgk5rR5hd2wDbLjqZHHKUO8BKT7GQZo+IbGb8EYVG2TQOa
 yuhIT/1SHITr5tmKCa6ZVfGyKmihDgEn9VkddeIepswy/zZynfU3ZG24D2/bUQ6hMeyb
 yvEaNiQb9eGtsAW5c9V1on0WK70OUiN5j/lB44mcp0pYXKX7oJHpwl64wGJUNZNqGdAq
 thoLsp0wmqFbm3sS2F0amCJagdBgW967Kqt3X0ZfFHxXhC0KklaAHtXUgdCIw0IQ8Y6/
 4mp66WNtA/3OovHcTcHK4LscUwhVz0PFnjcM178mGMoQvxmPDJoDkQkptuxvn+pOgebS
 woQw==
X-Forwarded-Encrypted: i=1;
 AL+hErF5k89OKoh4rlo96jiD6T2WtXgX7donuZFzMpIdN6tU0fWG084V1RRLpNE9Sn/XWHuHRewvrE9OWnE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/lJKRgZILS4iwyZJaRw7PwHx0XLZCVTXTX108qNJf7KSui+Qbm
 FgbDRe6yao19wthM9Pry3Netf4dBDcvyuKlO5gI1hq0BpYdsSdDqTWJm+gc08RAjGE0=
X-Gm-Gg: AZFdTZeC19q7TtZBnaYwACkTYzkVUUiOoSBf6Q/bWjvIOnwk42BC+cmI8wBBfJw1a3V
 Yide5zls6OIDc0OdC/mt/JrF5W0gqw9KIAH2s5Z3aazTflWsB9vzxeVA5Rsjgeg0WIQPDqCC6pr
 xsA5LhbxbmKtTQrwiWEHSa/73pS8NeNk5wOUqnAh0hRneI6lvDh9o57BgPbUthLfvWw+Q3mFt1Z
 hjiICy4x/GmBaY4/ofs9m2JUioBXcqUFEPo41ohZz2lIXFlQxlhiehltReAtzRJj+K5bdgcCJ59
 rB+5snAXoJEcqX+QI22txGz0qE7gp33LJ0XC00AHozGls9Ot1DhUiCMeP4cja1HF9kNMnyarjAX
 jQltsL4qQmofYbxb8Jqh2FQW6+IknaYj5eAHJJBDN6G9qgPwRT93zWJFKtcRtx0dzczWPIUC+DZ
 nG6nudI30V+w5uWC+SdzGngySCQQsvzmrI/ybp8HLOmpfYtvz5dYqoAaqs0gW9RPeX3toqay9k+
 Z9iAGgqhlJq6wfWccEDq/TBzjQ72GceQ7G9kNw6SCsO3pmwAMY+6EE48LZZMmgcORDq2SWjrgxt
 TEBh6dvMCdxO45+J0WSDdwJFbMq6byUw2AjQ0tmJtNKmQnSiE79q4OFZEn7MM6QvqjJ3HYF6SD1
 +R+ZmlVr6wbcu3q5hxsOU
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id
 5b1f17b1804b1-4bb88817f77mr769540135e9.24.1796205888925; 
 Wed, 02 Dec 2026 02:04:48 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884911e3sm1337258585e9.6.2026.12.02.02.04.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:04:48 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
 Leonhard Hesse <leonhard.hesse@bshg.com>, simon.holesch@bshg.com,
 Valeriy.Yatsenko@bshg.com, linux-amarula@amarulasolutions.com,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] drm/panel: synaptics-r63353: Fix the last line of the
 display
Date: Wed,  2 Dec 2026 11:04:21 +0100
Message-ID: <20261202100443.565075-2-dario.binacchi@amarulasolutions.com>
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

The last line of the Sharp LS068B3SX02 is never shown with the right
color. Add a line of vertical back porch to fix it.

Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/panel/panel-synaptics-r63353.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
index 73447d7b15d3..685ffb2df37c 100644
--- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
+++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
@@ -190,7 +190,7 @@ static const struct drm_display_mode sharp_ls068b3sx02_timing = {
 	.vdisplay = 1280,
 	.vsync_start = 1280 + 2,
 	.vsync_end = 1280 + 2 + 4,
-	.vtotal = 1280 + 2 + 4 + 0,
+	.vtotal = 1280 + 2 + 4 + 1,
 };
 
 static int r63353_panel_get_modes(struct drm_panel *panel,
-- 
2.43.0

