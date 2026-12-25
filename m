Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E36606A321
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GG9NXd0+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3676D89DFC;
	Sun, 27 Dec 2026 17:52:28 +0000 (UTC)
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD2FB10E138
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 17:30:44 +0000 (UTC)
Received: by mail-dy2-f5.google.com with SMTP id
 5a478bee46e88-38ac8664ea6so164895eec.1
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 09:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798219844; x=1798824644; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XDmBJiuQ7dzoPFr8dFjgSaJvi9BKU6+HpUmdguGQk3g=;
 b=GG9NXd0+bjJnnaEoAmhWFeTXAkf97ZpbmBPoTNUR2VlcCoEyX2fwh18VIxautBXy1g
 B8x83a6v7ptdDK79BDDR2lcCHu6ALy7HxnV+boH6/ynLKIgBKMATHl56Yace3XGrOzi/
 GVZsAeGZo95gHl81562G03b8EXQ1ti5OUYGc/EbA9EA/xAcdHjTDr4gUqd9OQlMcnWoo
 trbHB+3lfUCTHLt0wH59OAuuswLsafASNnyzTEnAv48Z7oY6hkkN+70Wy+xsO7MR+dMK
 +XnnM9wMEbGUazjhnSeeDfWylFkWEEYL+d9oVcf3YEUkEikBhO7l0B45N4tCzODzdCeZ
 gsnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798219844; x=1798824644;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XDmBJiuQ7dzoPFr8dFjgSaJvi9BKU6+HpUmdguGQk3g=;
 b=Z7fSqLJv9tYp1JLIUYXyeeBUBDZ7ovcyqxXYrZ3KMkqM1dzmLN/X8EZbH46Z38H8ff
 0qoOJB/yLDi3om+BZL2o1Hsf8a62kO4NyPtDxFWQl0+pwiNTENeDIzQxYXd76OPSuwKx
 BKoyB+vC29bRQPEgwhtVwmBZ4ec32upgonnbODWuncZrInRJj1rNJ5MDy9b+C+Y2h+vo
 FNDVfLejp0eD1Ai/9qlIRjCgjOlQ/KdCtAJeqP2Q4MqHjRnllBdOM44exyXRq/2tY+7S
 87sYh9fvgzIAFWlhBTUPGxIKJOVUibBWvr6gNXQypkZB3PouVpqER40Npg1UsvK/lPJy
 gRNA==
X-Forwarded-Encrypted: i=1;
 AL+hErEbOEvDxexgMRAnuivlbe5iukeCasOWg8bBeGxjFaBXT/R4pS0P7A/K+RiRZB8Zl1PpzdQVzSPMyDQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEBhA3D5xSeCslAS05yrZ4n1k4z/usv1+DXLD4Djbk8KWH1CfMw
 +kTCzdBaI14VOUknRwOnDvKBMWeiArPfShOf3N58BwgvtMmXPTVIZJtK
X-Gm-Gg: AZFdTZfprYWiutVYuzsfHhYq2f40PxFsVxe5z2L93C+PqYBe1Y9W9c63zbluPjgk3RU
 9LpLpgMig6v89DfpBj9RVoqP2fnDrAjdYiUXYbCHiLM2QXvfJRp6wSpB5Srtv2DxawPpNgbJHxu
 fXhmd8tzZp8XYgpdC7qlC0aRsH9jLsFGIuiDAtjY1Njhyo16jwKaOVK0IoeVMLhbUW5CCAFEGU5
 xVdc1dg2+c16gq83YCAepdzA2VYMVQABweU5ZHvvaUNrlG+tYl0G1FdfRckjj9NCL6z2x1DEofU
 57+Qh6LuC9hHaJXSd989K55z4Ei7nvEfc2/23M3k6i03WiSSfqO5KXaS+WjLa0tN0ea9A5qVIgC
 GZ9G5GaAzIcv3wrftDzaKZjT+cOB0rEbBQ4iIQcNHOlbWrFBDBhcy2N8Erbn2HE+Fqp/eO93du5
 gT+oxSJ+3NKugHq8kTQszUkdwdSLhGjCP3kiki2f6DEb3WPSHBD80stVngU3vISq4R4Ne8w5Kfe
 LZaCS3qCEfVolgCrHXD98lM0yfDAdhyf+76C2BK3Rhin45UzLjy+RPJIGmguImwFPot+CXVFO1s
 K0mhEYIHGghgZxokpvZgfNZelUGIsxKw5utOkRxASTcAuNyGx32PWJSKFtJMc/RSAnb7U9sY2g=
 =
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id
 5a478bee46e88-38b278dc188mr18953999eec.6.1798219843833; 
 Fri, 25 Dec 2026 09:30:43 -0800 (PST)
Received: from linux-x0rzavi ([2407:cb00:200:a800:ccd5:d0d1:aa32:5b35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm16692345eec.27.2026.12.25.09.30.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:30:43 -0800 (PST)
From: Avishek Sen <x0rzavi@gmail.com>
To: amd-gfx@lists.freedesktop.org, harry.wentland@amd.com, sunpeng.li@amd.com
Cc: siqueira@igalia.com, alexander.deucher@amd.com, christian.koenig@amd.com,
 airlied@gmail.com, simona@ffwll.ch, mwen@igalia.com,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 2/4] drm/amd/display: Don't send plane color state for CRTC
 color changes
Date: Fri, 25 Dec 2026 23:00:11 +0530
Message-ID: <20261225173013.11377-3-x0rzavi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225173013.11377-1-x0rzavi@gmail.com>
References: <20261225173013.11377-1-x0rzavi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:52:27 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_dm_commit_planes() adds the gamma, transfer function and gamut
remap of every plane to the surface update when the color management of
the CRTC changes. DC treats these as a medium update without comparing
the values, so a CTM or regamma change can never be a fast update.

CRTC color changes that affect the DC plane reset the plane, which
programs its complete state anyway. Otherwise the color state of the
plane can only differ if its own color management changed, so only send
it then.

Tested with the whole series on an HP 15s-gr0009au (Raven, DCN 1.0) with
one eDP display, both with and without pipe splitting.

Assisted-by: Claude Code
Signed-off-by: Avishek Sen <x0rzavi@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index e5dafc543..b19d9f930 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -4140,7 +4140,11 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 					   new_plane_state);
 
 		bundle->surface_updates[planes_count].surface = dc_plane;
-		if (new_pcrtc_state->color_mgmt_changed || new_plane_state->color_mgmt_changed) {
+		/*
+		 * CRTC color changes that affect the plane reset it, so its
+		 * color state can only differ here if the plane's own changed.
+		 */
+		if (new_plane_state->color_mgmt_changed) {
 			bundle->surface_updates[planes_count].gamma = &dc_plane->gamma_correction;
 			bundle->surface_updates[planes_count].in_transfer_func = &dc_plane->in_transfer_func;
 			bundle->surface_updates[planes_count].gamut_remap_matrix = &dc_plane->gamut_remap_matrix;
-- 
2.98.0

