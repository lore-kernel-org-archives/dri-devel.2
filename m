Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C184606A339
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 12:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1uwhcHJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7106010E045;
	Sat, 12 Dec 2026 12:33:39 +0000 (UTC)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E140110E045
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 12:33:32 +0000 (UTC)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b58cdb9088so801474a91.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 04:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797078812; x=1797683612; darn=lists.freedesktop.org;
 h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nDYk2g7oWzgyw9fp1vlA4w59WZ0PHj7jXNSgVikRbx0=;
 b=K1uwhcHJHW3zxEXN7G1keZNtgOf+ALm6ddLyjo3Vy8VuBMmeE5FWFejaCAO9/FY0db
 YOGZyCH891wY6Tm+ggKOaeXYPOr21f21g0PBiZWVZAB5TTV8P43JGGF5b2mEJM4Mpmg3
 eBpqvgC+r69TFu9hHB1qpSXi98pCFh3KTDnhv1/5q48X818sbmaHS+t3fM427XMM1Ca/
 c5kEa/qZWf8dscxFD/pL3UUm1QplWzYotUCA9ciyu4yfGtBMuSfI27eogluss/4jklxv
 FvFFUwWxo+rDPE9kD91Es8EDF+Ql2z/Za36UE7HHD5zMxa1jSXDPYVGd0OvfJyQa29Ie
 LBXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797078812; x=1797683612;
 h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nDYk2g7oWzgyw9fp1vlA4w59WZ0PHj7jXNSgVikRbx0=;
 b=OWDSJMOU7eKUrmjx3bF4ELATFPIQUgQ8csDs/dHZr/7pJte/eB2WCU+8Uk48PWtzRu
 9fBnETyoWUFo2NIRcSwhzsdvQT8ECzp27zIwOjP67dAzefEefGXTMcw3Ay4G0p/05Onz
 bdIzSBW2FEvmNWYikLevVEKxC1YA2x4k+NN/pCiw+311B6s54+fZrzLnwS7u3sHrHVlv
 k2YLsvaC2JepGZYPQZ7bF8kx1dep9/PbF6ClsibP2UOPz2whuiWV0HLsg1LUOrECe/JE
 8PV3HqOYKXv816NO3grp2sYR5llLLavzylFe8xxQzLDc+OmIs7F1PIO4QsNilmiYx2qc
 nzRg==
X-Gm-Message-State: AB4q+uHJWJ7a3K59sFnOA9vofrDi1EF6Cb5Bw054kNNe/HD4hzdNiGHx
 JP7L+y45467inE9kkbhoo/Y9312ivhLNNWJ80ZN2+nNiN5UjgLLB0GMa
X-Gm-Gg: AZFdTZeHuXPcOtcrkISXhwhzm+TQHPxcDL7UGiYQq5dW4VbTgPlRW7zAgyl2iFITV3E
 ETrAHI7m32V/tbVM4pWUn6wfq3aQBS+naPFgvtbEs6xCIeU733b+X0GUT9f6oY6srHq1Qll/3sn
 xS7ucAIVJcyrroB8TFWOXYwog3jtm1h2zN50kh+3qDPeztFaUrCKXF07kBvs1Y2q5zygsHoNfyQ
 V04pjXDyg7RDMkurdwTHXcUemuJypZlrzdggwoLUdMISwO8BvJtBnbb/nnG1YlUTg11tbLh9wyX
 EdDeIRG4ZFAxT73PD1YoavcnMtGWfZC8CpNh+UrYHPMZYw7EeSl5MZr+o71G98ywQHd6jpOOw+j
 GBJRB37m568DDBsVTFu7RKB6iH+g2T8fD/csl9NncAyoywRFgKqcRj5qIEKBYKZmFaTkT9sOMeM
 8ra9wuIFp7BRj/7ZCLi9RgdHqnmvF0IGMyA76ZZ8JLWYbq3mAdpHaF8qAEPla4F32+3OV4GuH58
 hKr6XfIGDUxFgebSu+C9/8ww3ER/xH3CR48cmuvI23CL426dncwOMitcBPCn1SfE8mfkNibocY6
 y+UVxIiXbllnQkU23h5xybbRea8nGJxs8ocXtOuCuQ==
X-Received: by 2002:a17:90b:3b85:b0:3b1:4018:bfdd with SMTP id
 98e67ed59e1d1-3b8e0402566mr1072096a91.7.1797078812303; 
 Sat, 12 Dec 2026 04:33:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bedf0949sm8309032a91.2.2026.12.12.04.33.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 04:33:31 -0800 (PST)
Subject: [PATCH] drm/tegra: Reject non-linear modifiers on the cursor plane
From: Alex Guo <alexguo1023@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:33:27 +0000
Message-ID: <179707880738.2590764.1361936389918171249@gmail.com>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tegra_plane_format_mod_supported() is shared by all Tegra planes. For a
single-plane format it returns true for any non-linear NVIDIA modifier
(subject to the sector layout check). The cursor plane, however, is
registered with only linear modifiers and has no code to handle tiling:
tegra_cursor_atomic_check() does not look at the layout and
__tegra_cursor_atomic_update() has no surface-kind programming.

drm_plane_has_format() uses only this callback, so a framebuffer with a
block-linear modifier can be attached to the cursor plane. The cursor
unit then fetches it as linear and the cursor image is garbled.

Return false for any non-linear modifier on a cursor plane.

Fixes: e90124cb46bd ("drm/tegra: plane: Support format modifiers")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
      DRM_IOCTL_MODE_ATOMIC / SETPLANE / cursor ioctl -> drm_atomic_plane_check() ->
      drm_plane_has_format() (drm_plane.c:926) -> tegra_plane_format_mod_supported()
      (drivers/gpu/drm/tegra/plane.c:103) returns true for tiled modifiers on the
      cursor plane (cursor advertises only linear_modifiers, dc.c:1205-1208/1250) ->
      __tegra_cursor_atomic_update() (dc.c:1005-1052) programs it without tiling.
    
    Similar fixes: window planes handle tiling via tegra_fb_get_tiling() in
    tegra_plane_atomic_check() (dc.c:759-767, hub.c:447-461); only the cursor path
    has no layout handling. Commit 28c2490458ca (rockchip vop2) shows the same
    pattern of enforcing per-plane limits in format_mod_supported.

 drivers/gpu/drm/tegra/plane.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/tegra/plane.c b/drivers/gpu/drm/tegra/plane.c
index 2148b0c59815..454d6a4d484b 100644
--- a/drivers/gpu/drm/tegra/plane.c
+++ b/drivers/gpu/drm/tegra/plane.c
@@ -109,6 +109,10 @@ static bool tegra_plane_format_mod_supported(struct drm_plane *plane,
 	if (modifier == DRM_FORMAT_MOD_LINEAR)
 		return true;
 
+	/* the cursor plane can only fetch linear buffers */
+	if (plane->type == DRM_PLANE_TYPE_CURSOR)
+		return false;
+
 	/* check for the sector layout bit */
 	if (fourcc_mod_is_vendor(modifier, NVIDIA)) {
 		if (modifier & DRM_FORMAT_MOD_NVIDIA_SECTOR_LAYOUT) {
-- 
2.43.0

