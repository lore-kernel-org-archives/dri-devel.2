Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D006606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdypHIXC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CC6B10E21E;
	Fri, 25 Dec 2026 23:16:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27FB210E028
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:16:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D4F7E40252;
 Fri, 25 Dec 2026 23:16:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798240610;
 b=KXHmBSvn5bm9fXL/p/otpazFaBBSZ9Mq95vfX7H7NRkH1nNd/PdxEEQYgrZe9Bqay+Db
 eqGJ2YPTRjekdQo2Amv5IO5e/SkbbAgPg3HCuTNd53p7wdYOaUAt8eefaXz+beZlZoPgC
 wJTbU9/2cPlmC8DYNin/yn7dMwDj+7JjhBHaXUvxISHWA6C1dOp4b5dKvuaTv+93EMowg
 W83JPVtShczi3172boxNVdWl0zt31AjuatAwD5V3OsCCghtRMpR/I5c3GCuewYsBjqyC4
 AeF2E/LCLnUfgtnn9Qp5rHMrRAO7wLVW/zgV7ZOyNSljKPKBe9uFtyK+V21eXS88WYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798240610;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=hbtMl077DYeR+EhlxLIHY6K9Yr0kGKzG4/2+IzXU5yc=;
 b=vzB2dybKKkCVm8PCkd7t7rxQtC0Omx2s6w9YckquWB0CvXKhUxmxtqdHHkqbxtqo2tRp
 9p8qrKcndCFW9MDbkg0xONUshKdCezryZhnRubfOKY79EHz0fjKFEtXYlqewDbiEUWXZl
 C4h3lGo1fJbTPkwucaNBQDwwHpB6T+LgWYSORSUS6N+WW3Hx7Kdto6CdVhnVPfJbYlKB4
 k+YCf4KWn5fb0+FD4/01+4oHZZvTATiVj8cAkYpWxwQodmnrKRwxuSKDeiabEa6slts6d
 dA/5IyAfYudwT3LAYpBHcF64qXO8xX8oXdO5vxnWuLTfhRyR50et93haiBqfuT1JlGA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 413671F000DA;
 Fri, 25 Dec 2026 23:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798240610;
 bh=hbtMl077DYeR+EhlxLIHY6K9Yr0kGKzG4/2+IzXU5yc=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=MdypHIXCN86/22muHUZM+53aqYlB39nHsMrit1jThIF+o6DbJDhCb9xw9pow//0vO
 RbX02beR619AFMDWIFydEZ4AEn1KmP7yJZYJSllsWdQJCoCT+CVCOISJ+Kh+lSwgVM
 INhETdcMGzBh418aIyI+pwV3K4KQPdxh3sQD9bf9JtBhcS0V5ScI7lAwaQpZKQLENF
 JTHU/jqQ5tcoQVISFwVDVqvGC+8BgH1mdTnW5Nx8jaOtncosrSpx7YtviFeEAFJVUM
 Pq9YsnIIz+J6uwzwBf06Sk/ZfNCve9Ld3rEK/GySimPd9FjjvwByiqZjqn7sjin3gY
 DiOl+oZjq5h7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C1CB957A9F;
 Fri, 25 Dec 2026 23:16:49 +0000 (UTC)
From: Sidharth Saha via B4 Relay <devnull+ssaha2000.gmail.com@kernel.org>
Subject: [PATCH v3 0/3] drm/vkms: Add KUnit tests for packed RGB format
 conversions
Date: Fri, 25 Dec 2026 16:16:29 -0700
Message-Id: <20261225-rgb565-test-v3-0-9415d61c3173@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBQFr0K6tob+QqWuvIdxUcovNBHQtjYaw
 t0tuEATl/OSmTcRj86iJ8dsIg6j9XYcEvBdRnSnhhapbRITyEEwxgR1bV2Kkgb0gfKmMlJzLWu
 OJBk3h8Y+19r58mGH90eKhm3srA+je62PkS3r/3hkNKdwMIXUTCkhi1PbK3vd67EnSyfC5gKwX
 xeSa0QFAkvQwlTf7jzPb0A2Pp/3AAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798240609; l=2742;
 i=ssaha2000@gmail.com; s=20261116; h=from:subject:message-id;
 bh=DZyPl0QmUm/rl3/x6I6nWQKw21yoowGBX3qvMtoV2lY=;
 b=+4evcwjzQRp8NykWyfLmIkdsNXm7W8xzp8oduZK6oQ2dRrz6l/NGMyuVQuwWWVtWuESyhHf3X
 q9afJFJvm3zDyGuVZDLlBTT3h96S9yazSTAqrVOm6hz0sPcgm4GyraP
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
wrote the test structures and functions.

Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
---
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


