Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AE4606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImyqCfkP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E80A10E760;
	Thu, 31 Dec 2026 20:30:47 +0000 (UTC)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com
 [209.85.215.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF2B110E760
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:30:40 +0000 (UTC)
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-ce1a6b24b52so4390774a12.3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 12:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798749040; x=1799353840; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HRy6iNuXz+Y/fx193LaFgQdFMJptpZLeXhhziJKvapE=;
 b=ImyqCfkP5NgKrsXdH6EBOPUCbipqvtw46n5dpE0ASfOWPpFJXUU0dT95pWkIbQ+Xpz
 qDklu/1re2b4jcgE+1YWNxZ21VYmbdaLqfRtlmiFTp03sRUr0maCrSk1oBDGUwEef431
 w3RZ5HY4qgagwMmAbsZOz0AqTZOe5ocL69MRrKO11jV+JY7zVMSh0OWQH8B3+LRAXjEx
 Cb6KnYbRG6hcXNPanG2O39ImbkvbgnjS9gdupb742Q9asw8JWv7/HOYSzyUWOKii/iNe
 dgsLfp/ejULAjreEtTFDpKne/y7W5rlnjuwT77wFXyhOOqqjdAgrE8cxjxSpUGt2B+Y1
 8Wvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798749040; x=1799353840;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HRy6iNuXz+Y/fx193LaFgQdFMJptpZLeXhhziJKvapE=;
 b=bUaUnFHqD/hhQqk5x7aRXSfpQM+YSwA7XctzrtvGttG0sxbr5hEJN6BXCvMBcYaXBQ
 WXpe1lBYbT+zLFSPe0I71UDsGx3t9lFH6B2G+7DyFwqU75oGQWU0L8QVONT6Voy5j/kC
 W+TnCmH//J1Gyk3LzEUl/LqYHubeoh8+wPbhLS8Qnl8ilkWcfb0TayNRlSKmzKvKzXgZ
 g8kYa4CWyDoUUCiFeF2cOSQS8cDJltFGf3ItAYGkJDNUXfC4Lhi1OZbaf1Jsqlzb8rXM
 OQBR/TfyNSvZtDNifXNIdEc0Nc6+WSlfh0ys0pdauSXcEnSYtdBYJ7/T45BNgl/I0geE
 2FTw==
X-Forwarded-Encrypted: i=1;
 AL+hErHFFWreBPwEBGinVnBapVm5fr76uH16FB0EQUCKiJC586agtjHiXcPTezIao0QvZb2Flj1mOsPbubg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF5x1sH8ZzNqWDuM7cmYf0B5/hOgw+gDTWS0yqpMsLAaXIeHTEr
 ECyfMzLJWSaPRfhS3STF8DSItdwCUKe1xhPB6agiKXCrHAt9VuL0Y+9X
X-Gm-Gg: AZFdTZf/2vgwuDo+qhkTll8CPd4XNeyNWy+Wy2xa7zNlULEmZsLbUJd+DMrscEBwmjQ
 due5tt3+edI5GsDG1V8dQumkqnVzvMw+V3zGiEnSzxxwttcNJf1gVhL/fvNuBLWqvv50flm8BoC
 vEkbZV/UeZ2Uf6ojxDgqSycJQ1+G7rAxmMTV3eEXdzXGN+zEjbHEeBebrSF+NQaDKG+lEPwB9cG
 QhvVMv9bYluUfuYFcN2DEFKpdV96mzuKpVMiicz2C3utSfKrKTdtCPr2oonzmF5uDU228r/yTLL
 hAOTZdCq5fBdL8uQvz/Wy3g9ZJFlZqh7BszIi6mTqW8LAfXJr5lnVUDL10B9ewxifiank0Uza4s
 3AYRXeLrdnsFMIIaR6zQKzG6K/g5SqpiOZhizHzbBCdlEKwzrjbyVLm1B3GBuDxAWYsOC1bPB1+
 MwzfoWpHuqZ24VwR2eVWUt4z/srZTav6I+UA64/0tIDM85ae2i+bAI+qY84wIbIalArS2SnwXXG
 Ezq9FXLOxBaFlOFZd38mpe38j0hLeHc6Kq6R5Xz86uZ/PTaoz8YCrx6ZeJpJfOoIEoyBqf8oenD
 hdsl4ngBgvZxJH/KUk/ZlNlYBqfouUVTl8DoYTxVxEbe5EH+Ie39fWZF
X-Received: by 2002:a17:90a:e50:b0:3bb:f56d:6d8d with SMTP id
 98e67ed59e1d1-3bbf56d749fmr15077787a91.56.1798749040317; 
 Thu, 31 Dec 2026 12:30:40 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6fb3441asm60745352a91.5.2026.12.31.12.30.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:30:39 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/bridge: ti-sn65dsi83: cancel reset_work on remove
Date: Fri,  1 Jan 2027 04:30:33 +0800
Message-ID: <20261231203033.3227529-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sn65dsi83_remove() unplugs the bridge but never cancels the queued or
running reset_work.  The bridge unplug synchronizes SRCU, which only
covers callbacks that have already entered the bridge critical section;
a pending reset_work can still run after the device is removed and the
containing struct sn65dsi83 is freed.

Cancel reset_work before unplugging the bridge.

Fixes: ad5c6ecef27e ("drm: bridge: ti-sn65dsi83: Add error recovery mechanism")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/bridge/ti-sn65dsi83.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi83.c b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
index 77ef161..4beeff2 100644
--- a/drivers/gpu/drm/bridge/ti-sn65dsi83.c
+++ b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
@@ -1064,6 +1064,7 @@ static void sn65dsi83_remove(struct i2c_client *client)
 {
 	struct sn65dsi83 *ctx = i2c_get_clientdata(client);
 
+	cancel_work_sync(&ctx->reset_work);
 	drm_bridge_unplug(&ctx->bridge);
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

