Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67313606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:28:38 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56AB710F8E4;
	Mon, 14 Dec 2026 17:28:34 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE17410E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:35 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc35989ec3so8354715e9.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156274; x=1797761074;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
 b=tfgTYeWFsP+pJbh1e6HCjm17nSKPyuzAMo3pdxD6GymDJzcg2czLlwH6KKzAlKhUe7
 pSQEVUO8knXzrZxDr1l5NPFejnMLF8glepE8iwVtHv7G1djMdOeDqId7jYTc66e0Coda
 SpxOhqbWTIxDvtEyTnbL3SqlGvcBIy5FvyWXC2l7eu/beUpClRVTqJVFuI86Uvkdqtrt
 x0oCMyQrFtxqQMMF2qdQCwwwq1vUr3uuq3KAgeJzGSB2Ix2COH82AB//EKXGyskvQBKh
 Exta48R+2I7iRP5VZ2RU5dTTD8rNiCwR+mkf6KpC+ew5b5JJwDw3mmJnSIiNnNHpOKz7
 UF9w==
X-Forwarded-Encrypted: i=1;
 AL+hErGkh5iaaohO4qjYy3V/LkYAcA4s0NK6J9o1pWOs7V2FDL3Gy1S3+hcq3KrvKlaD/eUg4URsutlehe4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+maqwdd7Vt8RR3npqJPaHM3/6C4jslF+12I4OaAtC9urqU4cLf
 A7+sLFtNLJhmf4BQawnuQ8SdV9HDdYq9tCogdoe0purl14/hnda7eHbzl/sw5bpv
X-Gm-Gg: AZFdTZeS3TY/hICqQx/24HvhzJ44Y1MY9HnPRAENIsAQ6uw2sI6EWNUHcIa2UQwTYIL
 sxnW5nNqId+b73pXU4PndK/hVkwXRaFDoztuEVDh9/9SHtglvh9YlhxmePu+8Zwjj0j0Nd300JN
 RV5WlOAabB3BWx8d++9YHEsd+fCHY5P3sSkEv6/rNgZf3idJsmtb4aTxnN+l+gIVvquG1OGzbjL
 TW0OYT4iPbKcxOVd2oVVIy36t+cUu0DkUMKwjy7jeaztUpb5ORmk+5IWlp0PIA2YQJ5oferlCeZ
 eOOI1KhczkT0R/mEsEiESVW7dOaexAtTapS1Q79ya7Qqk06qu0JjqVVjjA3pwSVYkO4mJbkU1Z+
 8Zovj9DvU7S46o3Mqj2Jf8eoH7sNikHBqfQsbDUm75LBC/YPlu1nmLDFnE5I+AiHVjcp109SO3b
 DQ28Lhkzq/ToDvM2qBesumrSqQnN9q3uZYiJjmBfMwD+jCmvAyum2N1GLNn98Jk7twA/2gxbNOM
 snCWhHnz4ONqzduUfJJMhrjk8jPqVHrOOMumZqDefcsUZ+ylFul5WL8/bbZScl2QK+ZoiLKmlpm
 kMmA+4xrnNBf8DUXtU40+XEsfozc+WMzN9NtLdEuU/mmseXKZDuSGYtiqo5l/pTcC/AoZWlmpud
 IQ0UzVp35rgw1Ltn6KaeFvtGV
X-Received: by 2002:a05:600c:4504:b0:4b7:6b96:e431 with SMTP id
 5b1f17b1804b1-4bc34d6d8famr66628665e9.28.1797156274110; 
 Sun, 13 Dec 2026 02:04:34 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:33 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, mfd@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [RFC PATCH 08/22] clk: meson: pll: allow a delay between enable and
 reset release
Date: Sun, 13 Dec 2026 10:04:07 +0000
Message-ID: <20261213100421.907799-9-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some PLLs only lock when their reset stays held for a short time after
the enable bit is set. The common PLL code sets the enable bit and
releases the reset at once, so such a PLL does not lock and enabling it
fails.

Let a PLL ask for a delay between the two steps. PLLs that do not ask
for one work as before.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 29b5222983df..05b056f27a8f 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -391,6 +391,9 @@ static int meson_clk_pll_enable(struct clk_hw *hw)
 	/* Enable the pll */
 	meson_parm_write(clk->map, &pll->en, 1);
 
+	if (pll->rst_delay_us)
+		udelay(pll->rst_delay_us);
+
 	/* Take the pll out reset */
 	meson_clk_pll_reset(clk, pll, false);
 
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 8384b75ae38d..1c2954345b0e 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -45,6 +45,7 @@ struct meson_clk_pll_data {
 	const struct pll_params_table *table;
 	const struct pll_mult_range *range;
 	unsigned int frac_max;
+	unsigned int rst_delay_us;
 	u8 flags;
 };
 
-- 
2.56.1

