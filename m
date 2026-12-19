Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A642060A3822
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 22:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UhTlw8TE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D21410E5CC;
	Sat, 19 Dec 2026 22:42:13 +0000 (UTC)
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com
 [209.85.160.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DA8C10E5CC
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 22:42:07 +0000 (UTC)
Received: by mail-oa1-f49.google.com with SMTP id
 586e51a60fabf-4932b13c4ccso2049303fac.3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 14:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797720126; x=1798324926; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
 b=UhTlw8TErq26IaEXnioA3NlVbpylub3LEfKCXUEC7v1oXddQaYxYF2wM/A0ZLEzUnG
 bo1GAnHq64KCcLvXP4QSPfQ+7H2I5qFGi/X3kW91XmikYACzZx9YdoK2ovZYba6awIdD
 pVRAAhF+TrEwIFtfLPVKAZ6O/z34lk4SAnOoGlvZxWVqeT3gkeIbNYajcD8U7KwL4iWq
 ol5BSTy2/vwxqevUcPHhM8HRqY3ZSsifi6cbUyoQE/NDhRQtTlbC38covm7ymoJj/9lw
 aBKmdEOKU8iqBGVO1BGw9VT+F/b+T6bHgoKSaS9hEcWwWOGo9MDrhYIwsIs5FdKrcUfG
 PIMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797720126; x=1798324926;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
 b=IKmmRuOJ7Uo5BopmG5hfqbBT9wN/6f8NuenVZCKloo5ub8E1ct+8MCA3WNpU+JXsv6
 Disfc/x2HVrVmTJ7FmsiyqpnrbhFAJVx+aKYTzd0N3HBCgdD8EFxV5jGtkMR9GFOlfye
 lmskmk6m2KD7NxkIS/clcsS24NRCYoF+PaWcyJuSaOdG7jVADuR8C1lj8T+QMFJFJXcu
 hJXz9Tjaqfoyyfqnen4tr97qSZjGgtEVMyOw10p937tRuIkZgrujL4mud94rGz1n9teP
 OPPO4beWw7vHIj6sRjghSUpVB2d3VjyP1+dM/O8Re4RgD0nYBmXFPOIsOqR23/JAkbvH
 /4MQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFRRH1wfqAVMNN6ke8rEcB2ZX82sDsjPC6Ebadj1jGWI/iMooacyaog9gECC8Lmrl1OtwBcwydIuNU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHnp6alHUHip2ZbO2d0XEte6yc7PCTLy+9o8kKQ6Eq0DKQFxyFH
 Oh6TLPEqra/EhJjkUyNRyGylBhcBG1w0U58cTQHbhcYguOgQfxOo8jXU
X-Gm-Gg: AZFdTZdrbV3w6Hrad2p1nzfno1/dntjf5UOmDdRx5IIPqfsNQfvvvw8uTPTaUnSgZ1u
 orThNnTUEqSZUXrbMILc+4rhmo1JuOPlFxPr/kSM13ws6u0G2kH4myjmZI9Vrd8qQ01JZW+0LwJ
 BzQFUQpeZmct/Dqtua1waA8aDIKTPgvLIZpE4wFGILZvFltxzuuhXus5NrWbkSKDJnPioqmycJl
 iOxkMUhSIKOKs9+cCQ+bwlcfbS1MWTujelrRl3KgBXA+cOwSGQwISzpapWZEcgszUU8H7QQZVBg
 MkoL9LbqmT9tHhvRVuoW8IR6MMcIrrnk7WdLr/6tEZq8eGf+52OO+1w0RKtflwskVF+dFtYAoEl
 C5tSMZYNYE3qO0IwXPfPoQHDiyX+wJQgXQtLPFbkhY0GI0ru0vtDt/hxrwkve+/8MJgWifIg+10
 kxOvTuaaI0GomfeLAHhED/HvpytM2pjCTT0iMwuTZdxklqOpgey1mxPrXlNk8z+ZlqR283dhRUu
 pPO/VklKvX6HiDG/QJZ14YfCgahl30mvquWBVXpE2TvV7HihCWYx+pkgudGKj6LEThq5AhNTipY
 WBwI9o/VH0Kvq4vufhBVJuV14nnmQ0onTj3fo6sikHEmrsPgEa29cSrnVUsTvtcMoxP6WLkrgpn
 17i0p6Ea5ADCdPgWzc0Jlek66ZN4kJybv6E46R9Y+EX8bpTnwdWA9aVc55bzleeQSed7BPZiXDZ
 cYHNFFX54kp4ferzXq7lYqnHJVgeAjcAA8qm/00mmh5kGckGWJ86mg09bzq656346om4NGgZ+V+
 aBI
X-Received: by 2002:a05:6871:c8cd:b0:475:e235:8fc with SMTP id
 586e51a60fabf-5121b877bc6mr2074794fac.26.1797720125997; 
 Sat, 19 Dec 2026 14:42:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 14:42:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:47 -0700
Subject: [PATCH v5 16/25] drm/ingenic: Unlock the pixel clock mutex only
 after preparation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-16-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.17-dev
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

If an earlier notifier vetoes a change to the pixel clock's parent,
the Ingenic notifier can receive ABORT without receiving PRE. It then
unlocks clk_mutex even though it never acquired it, possibly while
an atomic commit holds it.

Reserve the change before locking the mutex and waiting for vblank.
Reject nested preparations and unlock only on a matching POST or
ABORT.

Fixes: 33700f6f7d9f ("drm/ingenic: Reset pixclock rate when parent clock rate changes")
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d..9eec6ad61d4c 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -116,6 +116,7 @@ struct ingenic_drm {
 	struct mutex clk_mutex;
 	bool update_clk_rate;
 	struct notifier_block clock_nb;
+	struct clk_notifier_guard clk_guard;
 
 	struct drm_private_obj private_obj;
 };
@@ -218,13 +219,20 @@ static int ingenic_drm_update_pixclk(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&priv->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&priv->clk_mutex);
 		priv->update_clk_rate = true;
 		drm_crtc_wait_one_vblank(&priv->crtc);
 		return NOTIFY_OK;
-	default:
-		mutex_unlock(&priv->clk_mutex);
+	case POST_RATE_CHANGE:
+	case ABORT_RATE_CHANGE:
+		if (clk_notifier_complete(&priv->clk_guard, data))
+			mutex_unlock(&priv->clk_mutex);
 		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
 }
 

-- 
2.53.0

