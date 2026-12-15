Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67D1606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=Mxv05ttM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2472410E369;
	Tue, 15 Dec 2026 13:25:16 +0000 (UTC)
Received: from forward105e.mail.yandex.net (forward105e.mail.yandex.net
 [93.77.172.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CF6110E369;
 Tue, 15 Dec 2026 13:25:10 +0000 (UTC)
Received: from mail-nwsmtp-smtp-production-main-84
 (mail-nwsmtp-smtp-production-main-84.yp-c.yandex.net)
 by forward105e.mail.yandex.net (postfix) with ESMTPS id F2788C011B;
 Tue, 15 Dec 2026 16:25:07 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-84 with ESMTPSA id
 tOYI4BGXK4Y0-hgyYKtYa; Tue, 15 Dec 2026 16:25:07 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
 t=1797341107; bh=CEnXXQn2h1bS3JxOtgeJ5vx0OFjzNPXYtYYp3OqWfmo=;
 h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
 b=Mxv05ttMePE8h1cnikEq42N0pD91bGmUlMCcVnMYk1YzlCjaUcRCw7QO0iA5Lm2tu
 uK3Yw5MOjV5M8sOKJDcZYc02FhYIbk5UkUhOkVblBGLNBBeDLKRNWNQ+NUQJlBl3v7
 6rp9l/AZvaltwaihaF0Z4zrLbDOzOkq5zq/u+Zu4=
Authentication-Results: mail-nwsmtp-smtp-production-main-84;
 dkim=pass header.i=@yandex.com
From: Alex <xnderv@yandex.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Francesco Magazzu <postadelmaga@gmail.com>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, xnderv@yandex.com
Subject: [PATCH 2/2] drm/nouveau/fb: return ram_exec() errors from
 gf100_ram_prog()
Date: Tue, 15 Dec 2026 16:24:55 +0300
Message-ID: <20261215132447.5f503a90-2-xnderv@yandex.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215132447.5f503a90-1-xnderv@yandex.com>
References: <20261215132447.5f503a90-1-xnderv@yandex.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ramfuc_exec() already returns the status from nvkm_memx_fini(), but
gf100_ram_prog() discards it and always reports success. This hides
a failure to submit the memory script from the clock code.

Return the result of ram_exec() directly. Keep the existing NvMemExec
setting and the separate tidy callback.

Fixes: aae95ca70814 ("drm/nouveau/fb: implement various bits of work towards memory reclocking")
Signed-off-by: Alex <xnderv@yandex.com>
---
OpenAI Codex helped trace the error and prepare the change and a
standalone C test. The test injected -EBUSY at the PMU send call
with hardware access stubbed out. No GPU fault was induced.
The clock layer needs separate error handling, as proposed by
Francesco Magazzu in the following series.
https://lore.kernel.org/nouveau/20260727152821.128432-1-postadelmaga@gmail.com/

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramgf100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramgf100.c
index b6b8398eb254..8a4c504d7e96 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramgf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramgf100.c
@@ -408,8 +408,8 @@ gf100_ram_prog(struct nvkm_ram *base)
 {
 	struct gf100_ram *ram = gf100_ram(base);
 	struct nvkm_device *device = ram->base.fb->subdev.device;
-	ram_exec(&ram->fuc, nvkm_boolopt(device->cfgopt, "NvMemExec", true));
-	return 0;
+
+	return ram_exec(&ram->fuc, nvkm_boolopt(device->cfgopt, "NvMemExec", true));
 }
 
 void
