Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A169C606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:00 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E859910F889;
	Mon, 14 Dec 2026 17:23:52 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FF3E10E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:34 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bc36c77c23so4488085e9.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156273; x=1797761073;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
 b=s3cKTE1QPFJThpLNxCE6HcwB/whtl3LZvZlxl/SY0lG4xpS4Mr1L/may+Rnr589uIz
 IgVoo+poisgK7DT/tvPaZOelBpyrB5mVrbmuiFljtz/c+wmj40FUZNEKbUV9NnBDAnE0
 Ozh3yE+1i4yPfmO+xu0A7MQFLpFhu40mq9komY7NIOyMHDEbJaelnAUhuVFQQ4yOUYC1
 DNb9zIQpvc5Z7+g2sQC7bo+/Nnq3KC4qJ6XY8TWFrYsAa9l79q2TFx7tT5Si+Cb1pqyC
 bYCgY6C9PQYy+H3ikKBCBxKojtphbyZDeyLcIGPKO+NpPeZkpH1R0VXTxN6V6qsTQ+dM
 2+Kg==
X-Forwarded-Encrypted: i=1;
 AL+hErE4qSnQi0U2kr3LzZAC0uV5BHBn4DLMuzoUUNykNU+TcnY5gkZrQ8HTwDJo65AypDBPQosMjSwYl8o=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/kxMOjs+iNSItKRrL4qcb43YCxCG77yHBFmhoNSLZYnXtv9FCO
 g0KIt5Z8WZdwy9/oM4kxwFKI5/72m5WX2Gdelcx6MkFJekMKML1S5ETz
X-Gm-Gg: AZFdTZcx3K4rRzjg6sINt+u0zquKprnnjY1KByJmK6IBWRYKmSS4zJ7ZOwwZ4uPj7uo
 lXxH1Qv8UNOKkcdX0tdYzB4KkeKxFRSgHNAZvhCpSlbx2RLN8p70IfIfqsmMKO7aeMlUXOJc7Dv
 rV1/QUU0JuhEj9WW3v+dqnphhwlWoABR3XOdnTmutOeeJDj/2UUJoq3erC9ZkYCP6X2FtbPi+RW
 kpCPvr5k9y8gD573J98Uk/2/83bO7zEOaYUJ6y1yDzZrPTY9LoJSnMA417YJsIh4fVCd/bQs2Xc
 fzqospzHBI0h4Pxcw8aAyN9/E/nUA3ltM324KvfStgimT4JCV9ghqg0pzWW0ZHBPYfRTIzXqgnN
 ypiBXty6oTtAobBh/Ly5ma+3NjOEpBNATiQ64Y+Xtf7cx7GKb5CpCNhdw/SXISA6YERwGLg0Eru
 mM/QlaWypqXip/Fz/ACqFq8TDnTyCRbeAhCAa1JdURYTzHgisCCTIUKwJQL7MMALBuNNYUS8IdN
 hBqXEdBKkBn0bkcDRZwDJFvwqujnbD0TGuURBtx6d70+lcF6gv0hNlo8L5KYPm5ZNiuHWjI8F2P
 JhpEg2Vj97RhvIYU1pYHXDmZcu4hEKl+I0tqbn5O4J7gu2Kv01eHl6J9sF+V+cVr/7o/rLfIfRA
 Xlv68+p0CFquiWszei78GQtK5u5ObzJoY57f8piPyPybNvA==
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id
 5b1f17b1804b1-4bc34d25218mr63311145e9.16.1797156272991; 
 Sun, 13 Dec 2026 02:04:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:32 -0800 (PST)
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
Subject: [RFC PATCH 07/22] dt-bindings: clock: amlogic,
 t7-pll-clkc: add the second HDMI PLL output divider
Date: Sun, 13 Dec 2026 10:04:06 +0000
Message-ID: <20261213100421.907799-8-tanure@linux.com>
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

The T7 HDMI PLL has three output dividers in series, but the clock IDs
only cover two of them. The clock driver needs an ID for each clock it
registers, so it cannot describe the second divider.

Add an ID for it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 include/dt-bindings/clock/amlogic,t7-pll-clkc.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
index e2481f2f1163..25107d720d6e 100644
--- a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
@@ -39,6 +39,7 @@
 #define CLKID_HDMI_PLL_DCO	0
 #define CLKID_HDMI_PLL_OD	1
 #define CLKID_HDMI_PLL		2
+#define CLKID_HDMI_PLL_OD2	3
 
 /* MCLK */
 #define CLKID_MCLK_PLL_DCO	0
-- 
2.56.1

