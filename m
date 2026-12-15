Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02E5606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x0354DZz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 087A9112368;
	Tue, 15 Dec 2026 22:02:39 +0000 (UTC)
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com
 [209.85.128.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A92E10EE03
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:02:32 +0000 (UTC)
Received: by mail-yw1-f177.google.com with SMTP id
 00721157ae682-8b4f4095a7aso15745847b3.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797372151; x=1797976951; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eZKoQYJCAvg7IdFpiNqn1E2rUthia+D1F2SLitDllH0=;
 b=x0354DZz29AdlsvdAs1qFRH4ypqklfHWATY7pAcAlt709eRWQuwc09BSSvw1b515ak
 eTvJDhnfzW16g6xCcT0romLKlUNg33GQ0XK2+46y/NcDd6ZaxKEIAHizLv1dUQQPxe00
 X/T6G1nADD+ENjauZ02dycqtocXeq9oV+St4fZFs8p0Ixulex0aFpn2pEet3rDwJ4pTv
 INYNwwtqZm3mOvghwI6XIffD4v1RDckJL0uUib7aL0UXhOOb4KP5MSyD9eEPT2D9euuE
 e07ecDgYrf6vv46F1mTo5WnTIL8cHkgGCH2XE53eV5srtAEGj6QI1OidfIYGisshep9i
 ixEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797372151; x=1797976951;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=eZKoQYJCAvg7IdFpiNqn1E2rUthia+D1F2SLitDllH0=;
 b=AoLM2XuKOp54Y/wRHw7qC0e2dyWe85QUy+8NtPdH/CjfLydUQ3ySxoDhgWohC1w0QB
 Zp9EBnV8jrdt0UDR7jCWPxjlAZZTwUf+Gml2odPA54giYZBgP88p2p6CbCkZhhhtm67M
 Y89GJXWY0HJjGKQWvbtnjNrmY6rvcc9tJGhIRLRPfdIS+0ukkR/NKSJ+t6pJwpgHFcRV
 00hd1V8aszqN5Ex6/9tiVhSTfjKjSkaIUtR+duGxSOb/VFgKbQe8m1NXPzWIUX6iFpm6
 AnTQkVYi2c4qiHDhQ7cRUk9r3VTHpIr55wlHHqvKSDgxKuDo+ch5YC29CP4+RQ9ureEK
 kNMw==
X-Gm-Message-State: AB4q+uGlHbwEhyGY6+MzqBoX0VuaE4uV+al2T7sCFQZlkGf60CkvQVA2
 QzJPa/H4+i09gcBeGlTG9xCyJkDYn7sjR+10pjCkSLK2dusQXthY6UMd
X-Gm-Gg: AZFdTZey2If24tZ2jRW6VoR7Ii+9ZhwAjiMxVAgy15AZVgiFbzzzoTLtg4pNEe43Eoe
 f4tw0SUrAxy7IGTQ3EodEg/vMc1PnBFzsQnGJDniP0cEow3jcflW42pcJYOWMs4tqr/0i3/SN4m
 kv0uAAie5W8G6UrKuJoZeERdcxDNATl6Q8Gad8XlAMPhlh/kdR7KBHtX1iVT/wHTw6y0kWTm7zL
 DrvdKzbRko37HX5mg0SfekLKy8GhccIpMYOd/SqlBxCl2YDi6SUthhQyopm1Uy42Wc1F3vyNKYk
 yQkOY+cLtnaGCYD7DiaGeXCeyPuWXDC5qVgLEtYTz18W3ZoIcyU5zw+xI7pDa9cY8mGG/sqYmJi
 6AlPb5Xrlcz3Cuyb6g5wW4cMToVtp1ZP1hRAS+BC//hX/pJkEIMGa+uQwUr6KSCPIqMEDbQlFb5
 UypkcZp0FMC6CiGzVzOwomBVgqsFcqs9/nk56YTSf3PGfzqd7UL7WXjI/WguLz90PWzbsdXiJcF
 AavvdGZMoSPDdaiU6lL7gs+r/3VQQt0Xc3ykTCho/FoOBQinklIHhWAhrHUH8wR8MKBINY58r8J
 E8ccH4IWmDVvLRMKhmeDMQ/8ELWt7z0yEewJLdWGK3CoOrzgVDX1LIRjeVJZfJpzu1KD6Ml5g5b
 jigamR5FxYIq3jwuMvpum6MGCjmL+H8WnUxNSUg00a1Uy5Xt9gxvHJkZpj13JWRI=
X-Received: by 2002:a05:690c:a206:20b0:8b5:341:a107 with SMTP id
 00721157ae682-8b7bb060931mr1868187b3.13.1797372150741; 
 Tue, 15 Dec 2026 14:02:30 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a846332fsm14998527b3.29.2026.12.15.14.02.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:02:29 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 17:02:29 -0500
Subject: [PATCH] drm/nouveau: return the bo's offset from GEM_INFO again on
 pre-NV50
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-nouveau-pre-nv50-gem-info-v1-1-39850d21d55f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auUWTuQDKatXkVc1HTajuBEkiYIp
 Xdv1OUH7/0bJI7CCa7NBpGLJAlaYU8N+GXQmVHGaiBDrSXrUEMuPGR8R0YtzuDMLxSdAjrX0Zk
 uZL3pof7rYpLPr327/53y48l+/QZh3w8TSwdOfQAAAA==
X-Change-ID: 20261215-nouveau-pre-nv50-gem-info-557242921c08
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2653; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=mXU/onf4OC/PZOcrhgpYJ/ek/GfeCb+5Dk4MBHd/0p4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVd3wVTG3cE7pppunR/6KRG3dq1vB0xAh7TWPyW5wu3
 zFvkoNqx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFwzMZThv5+0qPPuA0
 8kr+3Yn+QWuJ25YUr2mn27Fhyonbftk5xWqSUjw2yFcs1md40FeZwbxeYflk0RqPk/c8JWA8OM3
 Z9071w8wwoA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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

Before NV50 there is no GPU virtual memory. Methods address a bo by
its offset into the VRAM or GART DMA object, nvbo->offset. GEM_NEW
and GEM_INFO return that offset, and libdrm and Mesa pass it back as
the bo's presumed offset in GEM_PUSHBUF, so the kernel can skip
relocations that are already correct.

Commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI") added
an else branch to nouveau_gem_info() that returns 0 to VM_BIND
clients, but it also catches every client on a pre-NV50 GPU. Since
then, every new bo on these GPUs has a presumed offset of 0: its first
GEM_PUSHBUF always has to apply relocations, and any address userspace
writes without a relocation is 0.

Check for VM_BIND first, so that pre-NV50 clients get nvbo->offset
again.

Tested on NV34 (GeForce FX Go5200, ppc32): GEM_NEW returns the bo's
placement again instead of 0, and piglit's quick_gl and quick_shader
profiles show no regressions.

Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
I found this while debugging stale buffer addresses in Mesa's nv30
driver. The Mesa side of that work is in this merge request:

https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/46883
---
 drivers/gpu/drm/nouveau/nouveau_gem.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_gem.c b/drivers/gpu/drm/nouveau/nouveau_gem.c
index 51188be57221..2142f0d0767e 100644
--- a/drivers/gpu/drm/nouveau/nouveau_gem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_gem.c
@@ -310,9 +310,9 @@ nouveau_gem_info(struct drm_file *file_priv, struct drm_gem_object *gem,
 		rep->domain = NOUVEAU_GEM_DOMAIN_GART;
 	else
 		rep->domain = NOUVEAU_GEM_DOMAIN_VRAM;
-	rep->offset = nvbo->offset;
-	if (vmm->vmm.object.oclass >= NVIF_CLASS_VMM_NV50 &&
-	    !nouveau_cli_uvmm(cli)) {
+	if (nouveau_cli_uvmm(cli)) {
+		rep->offset = 0;
+	} else if (vmm->vmm.object.oclass >= NVIF_CLASS_VMM_NV50) {
 		int ret;
 
 		ret = ttm_bo_reserve(&nvbo->bo, false, false, NULL);
@@ -327,8 +327,9 @@ nouveau_gem_info(struct drm_file *file_priv, struct drm_gem_object *gem,
 
 		rep->offset = vma->addr;
 		ttm_bo_unreserve(&nvbo->bo);
-	} else
-		rep->offset = 0;
+	} else {
+		rep->offset = nvbo->offset;
+	}
 
 	rep->size = nvbo->bo.base.size;
 	rep->map_handle = drm_vma_node_offset_addr(&nvbo->bo.base.vma_node);

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261215-nouveau-pre-nv50-gem-info-557242921c08

Best regards,
--  
Matt Turner <mattst88@gmail.com>

