Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B1C606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 05:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJv+m+xP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9575810E039;
	Thu, 31 Dec 2026 05:33:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E5C210E229
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 05:33:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 02238443C0;
 Thu, 31 Dec 2026 05:33:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798695184;
 b=gb3m79hQUoljRlKMlfxILziCLuli+OmuoDZMIWEamw6UhTgbogKXEWn8uAK0PwNF/F1z
 EyGGw+eiPym0N52uga6H8jFY5hVfMDYTvTLG0MUD+nrqOkvme9JosU16d1aN9Y5TBVZ5X
 G2UNtu+L7ALeZskkQSajblXKQrQig5EYuwaCsuv/Xr+UCMDZ4HVPyz0y1Da4oXbFyy8rn
 wyjeo8kyel20cgJ7ghbC5LMelDuDqsix6EzpW1JGsrSuqlJPpzD8RpPCVaQnlaapcv/Ji
 LwIs4z0tYrk4NICNsKm+Aa98y/S6Og2ZXsT+Ix7LIYFoZ/EtatApaMbu3gkRaEzoajA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798695184;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=zSyD8uYv92U1wmn6CBFrEipyWNPKHEouOsW352MoWpQ=;
 b=AcGGcBA4F4l5ax/X2Awui+D7E97AikIcYUP0jcohzTzBo6yRnSPXOerZqpwnhoP6uW98
 GhUtzQjGk5qBOV4chenUmh4aANniSLNB9xl1QU3nXVYBMICaWrRsFAwkgkDForlyxOGJ0
 1a2QulQtRxkaroxtHMFKVd82WBaY6GIlpOlgyx2bRahOMUoXXMhDUHzTlKFQF+nwklOeT
 6iNO8LhYnChqElR7KvwHiWYJrf8vq0v/wvRWwqCTfWE6crjoQkXPpbnFjEmHnqWP75fCs
 1VnXaNvjsfrpl3obUM3PlE6m3cQ168IQfJm820rtja0lNojECpmFEO13NPEIbcUVzVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3D4791F000DA;
 Thu, 31 Dec 2026 05:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798695184;
 bh=zSyD8uYv92U1wmn6CBFrEipyWNPKHEouOsW352MoWpQ=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=XJv+m+xPo3pCPY1sfvwUuRMbeVOTAoa35XSMOgTkr5MTFWCvkILJ71k3biRi5ss7G
 Qo7BRtZg0zbCuoCttkHnBTs/NtEoOkkgInkIhniAJA86UY+/is1W0Q831By33iaYlE
 y84YMPzDy7dJlvK6OdEcMSAjLvT+/r8wcjjoDXCRlY7g5xRlvm+gnyVHcnHDRUF7uS
 J4K7kqhD/fYXqFik61g1jQDhLD8DNGZ+K+Gn8rGQAbOhlaMOoJpQREy9y8BeDBDtig
 QACf7nULq9wnT8/LfVEx9zM1gm2qfFNXm6ZfZJluWj3cb55NAdBJFBDTmEHu8NIwb+
 +RGaIYnxmgdNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9159758D7C;
 Thu, 31 Dec 2026 05:33:03 +0000 (UTC)
From: Sidharth Saha via B4 Relay <devnull+ssaha2000.gmail.com@kernel.org>
Subject: [PATCH v4 0/3] drm/vkms: Add KUnit tests for packed RGB format
 conversions
Date: Wed, 30 Dec 2026 22:32:58 -0700
Message-Id: <20261230-rgb565-test-v4-0-df36eee3529b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NQQ6CMBCF4auQrq1hprRQV97DuMAyhSYC2iLRE
 O5u1YVgXL5Jvn8mFsg7CmyXTMzT6ILruziyTcJMU3Y1cVfFzTBFBQCK+/okleQDhYGLqrDaCKN
 PglgUF0/W3d+1w/GzPV1vMTp8j40LQ+8f748jvK7/4yPwlGNuM22gLJXO9nVbuvPW9C17dUb8W
 kRYW4zWqgIVSTTKFr9WLK1cWxGtzkBWCoyAXCztPM9PTnRZgzMBAAA=
X-Change-ID: 20261116-rgb565-test-3d8f9c3c9b3e
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Sidharth Saha <ssaha2000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798695183; l=3185;
 i=ssaha2000@gmail.com; s=20261116; h=from:subject:message-id;
 bh=Su12QKP84ImENCe4YAMmP0754TvbZYSZuiLAf192ZpM=;
 b=/AzvKiFZrDNU8kpTM8HQbnx3JzkMUNSliqT5SOrlyOzx1Cktz4MNBK5amdp9LxO472R/TAVqf
 SPlVc+GOlo0D2Ae41xM+29R/FO65KHTCGYNh4dPcYR/1WCqCI4Bac8r
X-Developer-Key: i=ssaha2000@gmail.com; a=ed25519;
 pk=wMWW9xOklVZkO7Yh4yIXvhVVRs/3ROsqgjTt8XBGybI=
X-Endpoint-Received: by B4 Relay for ssaha2000@gmail.com/20261116 with
 auth_id=1541
X-Original-From: Sidharth Saha <ssaha2000@gmail.com>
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
Reply-To: ssaha2000@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds KUnit tests for the packed RGB pixel format conversions
touched by Matheus's series "drm/vkms: support more formats and fix
RGB565 regression", now in drm-misc-next as 13d8b253a899..9d3951739d71.

The RGB565 writeback rounding restored by 13d8b253a899 ("drm/vkms: make
argb_u16_to_RGB565 round resulting values") was lost once before in a
refactor. These tests are meant to keep it, and the new RGB332, BGR233
and BGR565 conversions, from regressing.

There is one table-driven test per converter signature: packed write,
u8 read and __le16 read. Each row names its converter, so a new format
only needs new rows. Expected values are computed by hand. All cases
pass on drm-misc-next, and the suite builds and passes after each patch.

An AI assistant (Claude Code) helped prepare v3: converting the v2 test
values into the new tables, splitting and rebasing the series, fixing
whitespace, and drafting the commit messages and this cover letter. I
wrote the test structures and functions. For v4 it ran the tests and
checks, added the review tags and drafted the changelog; I made the
code changes.

Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
---
Changes in v4:
- Patch 1: use the pixel_write_t typedef for the converter (Louis).
- Patch 1: make the output buffer u16 so the RGB565/BGR565 writers
  store to an aligned address (Sashiko, Louis).
- Add Reviewed-by and Acked-by tags.
- Link to v3: https://patch.msgid.link/20261225-rgb565-test-v3-0-9415d61c3173@gmail.com

Changes in v3:
- Restructure the tests as suggested by Oarora: one table-driven test
  per converter signature, with the converter in each row and the
  format in the case name (e.g. "RGB565/red-only").
- Use KUNIT_ARRAY_PARAM_DESC() instead of per-table description
  functions.
- Fold the five patches into three, one per signature.
- Rebase onto current drm-misc-next.
- Link to v2: https://patch.msgid.link/20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com

Changes in v2:
- Rebase onto drm-misc-next now that Matheus's series is merged, and
  drop the dependency on it.
- Fix the Signed-off-by address, which was a GitHub noreply address.
- Patch 1: keep the {} terminator in vkms_format_test_cases[], so
  patches 1-4 no longer read past the end of the array (Sashiko).
- Patch 3: drop the duplicate argb_u16_to_RGB565() and
  argb_u16_to_BGR565() prototypes in vkms_formats.h (Sashiko).
- Link to v1: https://patch.msgid.link/20261116-rgb565-test-v1-0-27f49c1aa694@gmail.com

---
Sidharth Saha (3):
      drm/vkms: Add KUnit tests for packed RGB writeback conversions
      drm/vkms: Add KUnit tests for RGB332 and BGR233 read conversions
      drm/vkms: Add KUnit tests for RGB565 and BGR565 read conversions

 drivers/gpu/drm/vkms/tests/vkms_format_test.c | 170 ++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_formats.c           |  24 ++--
 drivers/gpu/drm/vkms/vkms_formats.h           |   8 ++
 3 files changed, 194 insertions(+), 8 deletions(-)
---
base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
change-id: 20261116-rgb565-test-3d8f9c3c9b3e

Best regards,
--  
Sidharth Saha <ssaha2000@gmail.com>


