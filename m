Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AAB606A332
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=a4v9gCfk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00C13112D23;
	Fri,  4 Dec 2026 07:59:54 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3592410E4D0
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:58:41 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso1145315e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796327920; x=1796932720;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
 b=a4v9gCfkEjEwQMj8lFpF9UKMW5Nas0ND5hgrYnaAn/7NAp1CFf/Z9mUHFzqt13wUQB
 ZofMxtgcQnosrQSBJqdC8ZadkzN/lnouqedrSNEnskaW78K0cC+hUhnFpclqtxcrcHtF
 R73A8kr++ntnu6v6MIEBjyM/HRTpl+NTGf2sJxnh9etOjzLAQhbf8XRAN1Zq5Gfj2/Xp
 hHr5guoRql5lMZdRNsr61IwZinInIcMJWu/irHk3FopgQG8nEovBEss5OyjiE/WwfUZV
 vNzbRafPYGczAqHrEQs60zxip2bU/eI0QSDNtp+UZ7IbeYBdN8JSJXOjmBgb2D6CBq9T
 u7gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796327920; x=1796932720;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
 b=iwtLkIAl0YJ2f5hFdVED7hx65PoIdgJVOJlvN0ANAgPABav6CjndpnwuOtutXN95c9
 XIs2RaBGH0CFR4bD7aIdBS8DvQ91IiRZFn2YCttt57nwhvbeoSQzoze0GqVhHQ967zKh
 f26ikha2zZDXCUMJbJNaCGhzsXgJ/nnnLbsouTWah4imYKovFgpcfzRWPCNWyTHEB2Xx
 E7BPjtek1CTBYA3QWGtNPpfw3zrr8mnydksICr5lfpMY8/5KG5d5tYo15OMKXrMqrWBz
 e20c+8ru6hk/N7jACgtbBJzGBi6ah7hlyh7H/k/QzaJISPKD/outhGu4RJeRLdZ5JWc6
 +idA==
X-Gm-Message-State: APuU4Z/Bdh3S+5l75VDfNin/hsFK2W6OKqjns1Pt+tkl1wiWG6l5wk3y
 3vvn4xTo/kRNZhqhYTRBXFw5pj4VJ2cUJ8htT+hRTJFWNMffx4/cvZpEqA46z2dS4+4=
X-Gm-Gg: AZFdTZegteOjD1aDakYw5zTMa+5JnVXotQG8vwE7SpUaMbogV/tEeEXMLBe4mcyt9Sr
 nvJAJF/WXZs59L3jzwATeKq1HEFKVJhQH/YGANsJpTG+ZPuSFX+6dDZtNSkCVfsVN/lWP0xxWIY
 7YwRoa75u34BZBEEM0HAMOYQeH9CKILx8ZuXZ+tkcHR4SpLAhU4N1DWUKZ90F2dqINBfuWv/Cp2
 CRbLS5DZ05YAkMQm1q5XyadcWLgwHXlqyR+T/e2ROd57QBG6AdAP+310xC/wGztPYD83H7eexX7
 HzfGRrZhViYyPrCSjxa4zp79asvWQ73kVNKz9mF0TTn2AQUfCjg9spNmV3E3wQUlEZw6hDurFVG
 OqoIHMoOfEieBEB4sL2JWSj9foTu8PwL3c2lNGKuT4+g1SU3yURVWu8yuCmYnl95ZpX4ctBXTDy
 xcY43RRTj6XnYMMKD8pXKO3iv4whQIYJKdRJMGo8U+i2lGce3GjaqsCNlzjAW9aeu3O8fMDxdx1
 YfXTnPBVa1QE1U5QxOTMkfUswgPvjgVfqJesLxg2Kcyemfj99nit4PNrsIt9LaWjnAhrQjFPKKD
 gMAmtrLwOrc8n1AmwOU1LGg7sGFu9eWy2i2+gydwSOt2wdzErJA=
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id
 5b1f17b1804b1-4bb888284d7mr908271025e9.31.1796327919640; 
 Thu, 03 Dec 2026 11:58:39 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:58:39 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:56 +0100
Subject: [PATCH v3 8/9] drm/meson: clear pending primary updates while disabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v3-8-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=1080;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=DkX+3wMHaN+dsicCYvWtRZVapel6tq9E31O19zpJzKM=;
 b=JIOURxTa4ebIYMByqnqUI8F7/p88WSlbXmLQeWrfrUX4wyMXvnxyulMwrDU5R8HX2aENNTslb
 JW/0kqV8KzTAM4LO4iCipaXvtw/Oq08FecPAiJeChbOsEKDBJ3cS8Gt
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A flush with the primary plane disabled leaves its commit flag set.
When the plane is enabled again, an IRQ can consume its new register
cache before atomic_flush publishes the update.

Clear the pending flag at each vsync after handling OSD1, including
when the plane is disabled.

Fixes: cc0c43a0450c ("drm/meson: Use crtc_state for hdisplay and fix atomic flush/enable sync for vsync commit")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..19412d0d7432 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -400,9 +400,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
-
-		priv->viu.osd[0].commit = false;
 	}
+	priv->viu.osd[0].commit = false;
 
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 

-- 
2.34.1

