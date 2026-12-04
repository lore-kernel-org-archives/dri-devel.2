Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AEB606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcPapEwi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4DFC10FBA4;
	Tue,  8 Dec 2026 15:43:16 +0000 (UTC)
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com
 [74.125.224.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA6701130BE
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 16:05:08 +0000 (UTC)
Received: by mail-yx1-f43.google.com with SMTP id
 956f58d0204a3-67be9601f31so944251d50.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 08:05:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400308; cv=none;
 d=google.com; s=arc-20260327;
 b=gOTKDRbf8k6vdj4IGQORxZFeKh0GJw6sejGTu9gfLsq/m2NTrO14f+ktbgafgrXkw8
 wx4+ggNLWorf6fKNm457WX76kh2j5v6ownrmX5roPL9wrWZNpqwREWWAPzmTpO+FobDg
 8xkzCshms+s3sXK9Wkx0ZKTHwatAApQRuI3zZTvcXfL7MEQXBbLSGTOmOD31jTbzhAH/
 +TMRoXZoWlGtywNUSCpxieipxEo+hU9R7a7/g4Xwe6aePPH/xyLJqsVSsM43tV4nTKTB
 kIk9AdPwA2AeVcnpsAWl54cYT5Wl+upl40KXHg4qL0M73ecl2xrwys0QbR3cmOrLG+Y9
 dD8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=IdWVAuwQh5u1soP8/65bK9LuStZjdvzc+e1vSiUtY4M=;
 fh=d14UFc4RsqW1sF5LvKHJKthqFJFOhsXlr6RB8jGZmfE=;
 b=oBsmwgODqjh+nI9W984gcrLBUBeLIkl89XreCf8PB7XOcurqRhBfDCqDpx86G909ab
 Ez50Z5XxiXKzQWVMCQL8TOUEoq6z10sz9DNHUfUsDzRL4uJtKmL4lppwkAwbBeWdJBNk
 20m4Epsg2N6ox5FsFtGX2m7Sgd5FHRcDS+PgFG8vvn7hTxjcWMHqAwqbX1vC5vUgWJ64
 S5L07Xd/vz9FYec6q8jjXPqf8ID3tSQNVeyoFFJTILb3C7NAo9ySK1bhcnKfiVa8r5Xj
 c41UROxnv1lIgPr8Q2v4C/Ib2xE+yHdjppzWO42eVaxnx8WqMQQpEeVxci7TE4/gdz/2
 cDtA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796400308; x=1797005108; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IdWVAuwQh5u1soP8/65bK9LuStZjdvzc+e1vSiUtY4M=;
 b=PcPapEwipre5vy5tMhqqOhSj1lzf2izAE0ZQEtqcH2pj3PJbaFEJ4hc4go9A1jcooP
 zPJPC1CdA+xwObBBsLIjeHLL5T7+PXIT6SfOHQyKnbDMDdDVWwP7MkHCVCFUb1umCo6M
 QY3JGhMSbTCIT/y5u0yC/Yvb7H7iiMGqh3o/ChUlbVJqtln2SMcXJFWa/RqUagVSsWl5
 bURjDWKOldZHANC8aUcavZ4jNl9OL6AYQ3TsCjklT0E5j62sI3wJib+AeMXl8+HN0Wyt
 WncUZuct3srJDPg8czP65a/PSPEIlviRzwM1Nqy4n2Cb5eIUUkb3q48cHsV/CG3PzXfJ
 0VPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400308; x=1797005108;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=IdWVAuwQh5u1soP8/65bK9LuStZjdvzc+e1vSiUtY4M=;
 b=KsZ7ljef6PSVKePj9xDvVPO8dcdqT6pSFoPyKq0KpUjgA0icJtkMQl0TV0kUR8VpB5
 H3f24PRIuXguH4ZYcnLDiEjSlWVfaO05DRnCyrOVibw0iAZnns22A41DqdSyB98Ak7tl
 h034yy3SMQjVn80TRIj/owEisaguwE9ueNDdwG0V5guuHBFcfQi/Rvm2GSqPXTtMDoZ2
 Rp5Gl+gapd7tFPPBR02vew5viWJaDNCN+63uiOom5zt4WILsO4JhTvj2024tf4AMz3Gx
 zlPzWlNwVPSOkPD4zap/VZ9NVZaCcvOx0DYwAdGrv193LIILegOMBrJeBUScyxJblNxA
 zPaA==
X-Gm-Message-State: AB4q+uFHzPWyNZORP2biUrCAkE6gz8aqDr/A+d2M727UsXDb5qum97v4
 l6DiqzjmVgZLhV2O06Xt3mnDoKX4Mld0wOYx/ICjXxsR8hrSotsgXNMQcWbA2X7Bx/kn+iuNnSR
 5esbEri5eoDT3a7B6HadOhM4JbWpusPFrVbq1n0w=
X-Gm-Gg: AZFdTZf3jxxeXPgXPO+NUkZrno+pM91qrvraEcTTWzNEJjkhbcRXvFKj2qMf29fXjvU
 TbSUs3o0wilFxWZ5WamWb1Wdq22ecz4PWEvB7UDv/gWN05VuNnMIQ9EiqRnB9R+SD3d60n4k0wn
 Soqav5bT0oSqUZ6zbQedIibR8iYN7OJppu0gxf6HieghgcGlUnJfOM6GVOAPdyf75Dbf7QZnXEU
 cEaiHEJwNLgXdZlIcKbANCNQWAegeHiJTadsxueXZOsYLawOqclD/U+HvxpIO5/7lah/gRvmmpP
 8jc1YgRmueQSyvROkCpy7KKJdKbax62eMfsGUR2FjR9THsmd/5n4lrbPYuX7LIHrtJBVladX9Mr
 7FpkRk/AIljhZo/3+k/JTHZQHy7dG6OaU+Vax
X-Received: by 2002:a05:690e:bce:b0:67d:e7da:4ee with SMTP id
 956f58d0204a3-67f7242da1fmr924019d50.73.1796400307663; Fri, 04 Dec 2026
 08:05:07 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Fri, 4 Dec 2026 16:05:07 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Fri, 4 Dec 2026 17:04:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST; 
 Fri, 4 Dec 2026 16:04:47 +0000
From: bennettpayoyo3.14@gmail.com
Date: Fri, 4 Dec 2026 16:05:07 +0000
X-Gm-Features: Aa3M54qk-cdQFlNpogm9mrKeUSyYpBzDFbJf_oZ8G88ivyxGYTZ5rkpnyEIvzD4
Message-ID: <CAAX7S3LjywEqSUGJnfudtgsb3asxMRZS3E7ara1sjqsLwRB6SA@mail.gmail.com>
Subject: [PATCH] drm/tests: make reflect-x catch a skipped reflection
To: dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bennett P. Payoyo <bennettpayoyo3.14@gmail.com>

The reflect-x test uses a rectangle that takes up the whole width.
Flipping it left to right leaves it in the same place, so the test
passes even if the code skips the flip.

Use a narrower rectangle that starts on the left and should end up
on the right. With X reflection disabled, the old test still passed
and the new one failed in both directions.

All 43 drm_rect KUnit tests passed on x86_64 QEMU with the patch.

ChatGPT helped find the gap and draft the change and this message.
Codex reviewed the diff.

Signed-off-by: Bennett P. Payoyo <bennettpayoyo3.14@gmail.com>
---
diff --git a/drivers/gpu/drm/tests/drm_rect_test.c
b/drivers/gpu/drm/tests/drm_rect_test.c
index 3402f993d..13ca6cb9f 100644
--- a/drivers/gpu/drm/tests/drm_rect_test.c
+++ b/drivers/gpu/drm/tests/drm_rect_test.c
@@ -472,9 +472,9 @@ static const struct drm_rect_rotate_case
drm_rect_rotate_cases[] = {
 	{
 		.name = "reflect-x",
 		.rotation = DRM_MODE_REFLECT_X,
-		.rect = DRM_RECT_INIT(0, 0, 5, 5),
+		.rect = DRM_RECT_INIT(0, 0, 2, 5),
 		.width = 5, .height = 10,
-		.expected = DRM_RECT_INIT(0, 0, 5, 5),
+		.expected = DRM_RECT_INIT(3, 0, 2, 5),
 	},
 	{
 		.name = "reflect-y",
