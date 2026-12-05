Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90310606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 05:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAXZKsm7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D33FA10E0A2;
	Sun,  6 Dec 2026 05:10:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FD2E10E0A2;
 Sun,  6 Dec 2026 05:10:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BA9784480C;
 Sun,  6 Dec 2026 05:10:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796533828;
 b=KZW0tHEpJDHZ2pCEXPzZLCN1a2ItuPQhbnWVpVivdYPzUaEdBaTz5wFfTmpZ4HfKfF8y
 caOL8HE/cVEvIcDB7Yi9ptPV4XeE+BqsYzUXwhBXoygSS1AVnwqqsf1R8ihl+D6fDqC3q
 umcnEZylRX8CI7a9QgP9aJrscZ8vCRHZeczUFBzzhMrhIcEiR8DHqzfZaibwO1Vepbwst
 1K/w8o4fD/Bg5ePDzAVqfDI/9cx0GRhfUAS81QHQyFU18puoEHZTCW9GEcY12dMKCJ5jg
 Jx7XO0JFKPKvtObfOF9ZQakdZA5MdjnykV62Pn62fa+VTU6wBroIuX0A3soQKfhUz+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796533828;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=EyNwRBrQvphFw7jEC3Lgip1XIf3oDcDUx/WU51zbBXg=;
 b=xHoMUfPBiLLyO/zRRHCpV7rdxxBJDwtU4onVobm1ui1qQlA+2dQ0uuhWI9b8xl2gQOeN
 yCZWh8Gzmexhoieff4NG3fdI08MZrpnSDgkrfFT+bobf25a6Ohp2/q4UXFclwoVD3/dw7
 5NQ39ScChFqCsonK3aHZf4HZlL4ArCOX+R/c6Sj+SazoR7qvLUW+fHl/uMWm0CUSD8KHC
 Ga3wrgfGNICGYSL5rra2F4/E0yHf+99ew5FpNCFZQgWEy/jwhd5BptDXG/y4P9DwdMXyv
 8DPNqfig/Azl3ep9IvK0gmGTndd8P7fmSeOoHUud9ffI+AAPAqpDBslNI9/bBDEUfMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 20D181F0092B;
 Sun,  6 Dec 2026 05:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796533828;
 bh=EyNwRBrQvphFw7jEC3Lgip1XIf3oDcDUx/WU51zbBXg=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=lAXZKsm7y8q5TR9OQqCwsBcu1Wf/SlOl9ZgPZ2EdMCHbJ92SdfMR303+st305tMlb
 ZDfXSbjmVvsjhHCAxRY8KVKTLBg4WHU4XEMJJlhfHCUzv2HU4qtJB0pjEN6ViPkulc
 SdhXAvv3/qj/0xVf5FpMO32DDrP1fJqYD3WDDljgbKW3wJV1bLxSaGjoV6AeOGKoFe
 E6GJKmyIuJlG/wqfl0iiJkYEDUw0L9ft+GdOA6hwfbdt9btSpyfrgAXDVDbV4DQ/3t
 1aR8c78dmyOSb+NhkfJ+RoVa6H1X1G7xXcbqFrKPbfqAOLpM6A2qOJhrXf54f3FWUa
 1+LFiGUniZLcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7448D505F7;
 Sun,  6 Dec 2026 05:10:27 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Date: Sat, 05 Dec 2026 19:02:05 +0100
Subject: [PATCH] drm/nouveau: fix NULL pointer dereference in
 nouveau_abi16_ioctl_get_zcull_info
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-drm-misc-next-v1-1-c650fab79cf9@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrE1SjVq4ilhoOxiJkg4iEXdXL
 N/i/wuEIpNAnV0Q6WDhJSQUeQZu7MJAyD4ZtNJVoZVBH2ecWRwGOjc01tveqtKUvoPUrJF6Pr9
 f0/6W3U7ktncC9/0AniX2RXEAAAA=
X-Change-ID: 20261205-drm-misc-next-5bdbfb0454da
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Mel Henning <mhenning@darkrefraction.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Jakub Ludera <jakub_ludera@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796493743; l=1409;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=oEyV1chq+Lvx4mCrPalE+GjP4u/bq0bP27nUiJjFlfA=;
 b=LJuamRgbxlyK/UwnqNYWrJ24pjC9jw4Dk9kunkldaQ8fvqWab3NRjZX1d/1OYNw8STzRsdiK7
 0DwBArx7SXgBr/FieLRVkJVYjnKTTiIGWy9e/B6PWAdJAecjE1+5HM3
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
Content-Transfer-Encoding: 7bit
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
Reply-To: jakub_ludera@tuta.io
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jakub Ludera <jakub_ludera@tuta.io>

When the Graphics (GR) engine fails to initialize (for example, when
the required signed firmware blobs are unavailable), nvxx_gr(drm)
returns NULL. Calling DRM_IOCTL_NOUVEAU_GET_ZCULL_INFO from userspace
then dereferences a NULL pointer when checking gr->has_zcull_info.

Check that gr is non-NULL before dereferencing it so the ioctl cleanly
returns -ENOTTY instead of triggering a kernel Oops.

Fixes: 196b2b95fec4 ("drm/nouveau: Add DRM_IOCTL_NOUVEAU_GET_ZCULL_INFO")
Cc: stable@vger.kernel.org
Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
 drivers/gpu/drm/nouveau/nouveau_abi16.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/nouveau/nouveau_abi16.c
index edf867c1fdcb..2bd5fe874e3b 100644
--- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
+++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
@@ -340,7 +340,7 @@ nouveau_abi16_ioctl_get_zcull_info(ABI16_IOCTL_ARGS)
 	struct nvkm_gr *gr = nvxx_gr(drm);
 	struct drm_nouveau_get_zcull_info *out = data;
 
-	if (gr->has_zcull_info) {
+	if (gr && gr->has_zcull_info) {
 		const struct nvkm_gr_zcull_info *i = &gr->zcull_info;
 
 		out->width_align_pixels = i->width_align_pixels;

---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261205-drm-misc-next-5bdbfb0454da

Best regards,
--  
Jakub Ludera <jakub_ludera@tuta.io>


