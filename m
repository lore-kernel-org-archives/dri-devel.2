Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92C0606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=e3TcUMxL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29849112DD3;
	Fri,  4 Dec 2026 10:11:55 +0000 (UTC)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 169CE10E68C
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 10:11:49 +0000 (UTC)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f02ee04378so7981595ad.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 02:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796379108; x=1796983908;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jh3kRrnmfha2dAQxpFZuSN4wV3I/a3bCoGk8CYhqh4U=;
 b=e3TcUMxLqH++5ejQSe4P9mhkbiNGXzjn4APqvln9owmozFykBMd7o9q/2TFtiwQyOC
 NU47VUnlv2VmcndiIqY7NHdDhFdzJZDIjwMeRHwymZQMioaLEzJP7h5GgbbGSB6R4Vaw
 fYNBapkWM9jeMcmW39TtDU6NOVUNWhLaFU1io=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796379108; x=1796983908;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jh3kRrnmfha2dAQxpFZuSN4wV3I/a3bCoGk8CYhqh4U=;
 b=Sh6M8Fjj/JULdG0BturR7U4dx7DwI7oZuo9qOA+SKAblnh14V/gpfBjkKWJvQBT5Md
 KuWPNb7gUs5E+j+oeYeEO447ZCmceHEkJQbiyJqQkYWT9I5bBjUIFXFaOtuadY1wAB1O
 s4YOzu0ht8gBplQoXho/Z7S6vcP9oB+JiguHz+x2yqZeFBTCYLuUh5yXAbK8ZQ0hcOut
 p53qaWzGqbOiI61g4fnsdFGGYvboyNX+X/lWICo+3WY2j3lVhLtkbTfU8rolez1Dfd8Q
 9uPu1DzcHDGJWmdll0OZif3b2dvGx0RoB+TQFhLmEzbURVT6FfBcJHSYRCXyBUSvA3EW
 1o2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEeoC9mSdV0JyqjT4oNy+aGL/q435x8ckU2XMaYx9RDLIHl/WfN/UeADq9A2OeTuuPrU5C+ZI/Rsxc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9EhPPuyFZn1sTXt+CNjv1+gbQPVe7v5ecWIjFFnPmrYG8BDFZx
 Zyap/lwydy7xTrCA3rEyag5M7JWdrUR04J6UWgUU6Zgovtqk4HYY4og5EWzVvHUtgA==
X-Gm-Gg: AZFdTZdId4SjOAxWHwmlMm7xIexaq61uj5TKPXmvAVt1sdAQAb+HhmMHsyV9BTmSIUr
 Q/H4Sb+AugJ4nZkixhhoEXcP17/KNdxkAt5ER85m3ZNbstWUAkmwiR0ksfg+foiB+iixuJZ1NuP
 +q2LHQ/NNxWQph2iHBkBrP6OvkqDViBpQPnmbqCkPXqa+lNqIoom6Ztz80KsWTv6/mrdqkl2FtM
 1N0VpNMWE856p9VBe8KrN8MuGslruXixrmakqnm6OHI9RVca7oANaqb04x96CGPIHS5SYsZfm0v
 ggeaeoB2ixP114qWVbrBrVU3v8SC2k3CITFJFBJ7Mh0qVwtKZXAQmJwB3KFP4Wa/dHdJGB3pS/L
 a0wzPvlmdGE0jpzuaYgLCfk2uyFxa79vR7BjTRPX18L8uyo8icBqIgt2p05A6L0a+o3h6otTeOa
 t5KJrhmVIT4pUrWPvh2Tj9gIMMoJCPuD1ZYNhgoBzunLKmxjlYgXYYy7GgcFwsW2p8lE+iSwQ+i
 W6TnmtkXrzB7I3WAyBkzRqyodE43LRe2KvtaTjIzaaOcYs2j4dxd7KNIpsnBucbb/iwHoM/86LK
 X0MIilEg6Y8C+d/71qzGl+S8QTvbK61uZGcC+gAm/Q6tzp3Zi9fMKr9FomvMjLfg4BiA1Dm+RUx
 kWMkEoiIjx7yEhQyfDYP5eF5LdrwLjHLJABw/sH14mYFh
X-Received: by 2002:a17:902:f54e:b0:2f1:7883:53fd with SMTP id
 d9443c01a7336-2f1ba198d8emr14212115ad.34.1796379108628; 
 Fri, 04 Dec 2026 02:11:48 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com
 (123.142.199.104.bc.googleusercontent.com. [104.199.142.123])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791c0e3sm8847665ad.33.2026.12.04.02.11.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 02:11:48 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Fri, 04 Dec 2026 18:11:19 +0800
Subject: [PATCH 1/2] drm/bridge: nxp-ptn3460: Validate EDID and free buffer
 in edid_read
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-drm-bridge-edid-valid-v1-1-dbce73cc6f00@chromium.org>
References: <20261204-drm-bridge-edid-valid-v1-0-dbce73cc6f00@chromium.org>
In-Reply-To: <20261204-drm-bridge-edid-valid-v1-0-dbce73cc6f00@chromium.org>
To: Jani Nikula <jani.nikula@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ptn3460_edid_read() reads raw EDID data from I2C into a temporary buffer
for drm_edid_alloc(), but it neither frees the buffer nor validates the
allocated struct drm_edid.

Free the buffer to prevent a memory leak, and validate the allocated
struct drm_edid with drm_edid_valid().

Fixes: d0f1fd3a2900 ("drm/bridge: nxp-ptn3460: switch to ->edid_read callback")
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/gpu/drm/bridge/nxp-ptn3460.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/bridge/nxp-ptn3460.c b/drivers/gpu/drm/bridge/nxp-ptn3460.c
index be6a06130ba9..3a8cc4f19ff2 100644
--- a/drivers/gpu/drm/bridge/nxp-ptn3460.c
+++ b/drivers/gpu/drm/bridge/nxp-ptn3460.c
@@ -181,6 +181,11 @@ static const struct drm_edid *ptn3460_edid_read(struct drm_bridge *bridge,
 	}
 
 	drm_edid = drm_edid_alloc(edid, EDID_LENGTH);
+	kfree(edid);
+	if (!drm_edid_valid(drm_edid)) {
+		drm_edid_free(drm_edid);
+		drm_edid = NULL;
+	}
 
 out:
 	if (power_off)

-- 
2.56.1.915.g69d5ec7298-goog

