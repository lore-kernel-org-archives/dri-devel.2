Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F6F606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNQuAhB2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E554A10EA7A;
	Mon, 21 Dec 2026 21:53:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC10910E553
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 21:53:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EB9A960E4B;
 Mon, 21 Dec 2026 21:53:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797889999;
 b=kUNox5v45UvmplgTmD0NsFIIiPUON+3FEOb/Q4YTMsjBNxJpHEcE7fea+Gjic2GmwneR
 4UgTmejhfn5y4/9POA1PRdBA1RcRtQbJhUDfzFrbMKqoph/BZoErqHF+ridwYy4OCXrCK
 6+FXp7y9oQ3CTdcfAnkXQlHZLJauHtu1QKd7/1TT7MGkK9VUjLs2XWMlwj07yz9bZ80Pt
 s01SIGRE9AK+UdaXEVqn3YTWBfgJ28O6TCc/JANgpDElyXt3gZdjZre2/+FZENXP1rz0v
 jLK6t2ZhxPkw6V5NL9PhyoCtkndOJDXb5UWSEsKt3Qw2zm8KQjcnj8+EQXStct4os6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797889999;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=kktnMMx0txZPb05trRn5dJ7q0XF7zGJEwAzx52sEUdo=;
 b=FZ3pWht+0Rhzh44qHskaF1hmtJyG0m1+dp82uqlaztNxbvB9xRTW/AbD199GeVZ3dlNl
 OboFqpsWg8xpsqERdbOpqei+M34Q05Zj8XiNyDtvbrgAoXkaxjm9ZG2hWvOKtb2JZvaoP
 7nvRom3HzBNEenV2Uwrh3cWnXoTUZqyGn6vF9lTZDN0NruMXq/Seq3k2yTPuxjzAMDDyb
 qcuIr5GsHkJOo9KdNO6MeXoEUXng0da+qxV3E6hbGaiUhftivYDEeWL1tr9uO5hM7izfd
 gIt9b/11BQXUVMDUK1WYVhxHmxmRdDHnxtc8ykLo5uCVaYUNXVgpohoJot9x6yUTYbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 20AFC1F000D9;
 Mon, 21 Dec 2026 21:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797889999;
 bh=kktnMMx0txZPb05trRn5dJ7q0XF7zGJEwAzx52sEUdo=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=aNQuAhB22qj8XMc76jqyusaD3l6a7JEKR8Te7zdjPrGmuGXjEG3bPL3WW8+FHGlkS
 uB0S4onn8wyRMLYJQNgIjSWkSvPvlTqOHA+EsQrXF2+O9NOvFF4ezwQJLqeocXiqqh
 OCiUMfTu/KXo4annpU+HsYPK5xDSaSjAvykJf9ph+yidhno3+yy0/3QW8/7FsJ3ucl
 jCufPENz5e8ddmVWU14269sunewaEex0fkiSuCXS0CZoMuc4dN2jDxlx85zH+vIHdQ
 fOHcIPSoSDxURRB/7Ffqj3R2s0+d4FPG8GI+q+4Fdqbh76y4zGjSwgaFrG2EjeJ5Mj
 IiDXqBbU+6WoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A825C564A1;
 Mon, 21 Dec 2026 21:53:18 +0000 (UTC)
From: Sidharth Saha via B4 Relay <devnull+ssaha2000.gmail.com@kernel.org>
Subject: [PATCH v2 0/5] drm/vkms: Add KUnit tests for packed RGB format
 conversions
Date: Mon, 21 Dec 2026 14:53:16 -0700
Message-Id: <20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NwQ6CMBAFf4Xs2RraQrWe/A/DoZQtbCJU20o0h
 H+34sGLx5nkzVsgYiCMcCoWCDhTJD9lELsC7GCmHhl1mUGUQnHOFQt9W6uaJYyJye7otJVWtxI
 hL24BHT232qX5csD7I0fTTw4Ukw+v7XHmH/s/PnNWMnFwlbbcGKWrcz8auu6tH6FZ1/UNEpBzA
 bsAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797889998; l=2179;
 i=ssaha2000@gmail.com; s=20261116; h=from:subject:message-id;
 bh=hrMjNaTbddL9NrKc3xcQcAJ4fgNmPquKi9my/zTvx14=;
 b=ihe+HWuI6CDDdoDkLW12mB3Gm2Lepyqz690chAAJpLB9f0yWeS8dX98RdsVXcx88DMxl7feN0
 kDxbbUP94R6CQkl/ibv3CSn30zxRuXELyGEJicOe5Ttimvt8y8BS6Mr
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

Each test is table-driven, with expected values computed by hand. All
cases pass on drm-misc-next, and the vkms KUnit suite builds and passes
after each patch.

An AI assistant (Claude Code) helped prepare v2: rebasing, resolving
the resulting conflicts, checking the Sashiko findings and drafting
this cover letter.

Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
---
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
Sidharth Saha (5):
      drm/vkms: Add KUnit test for RGB565 writeback conversion
      drm/vkms: Add KUnit test for BGR565 writeback conversion
      drm/vkms: Add KUnit tests for RGB332 and BGR233 read conversion
      drm/vkms: Add KUnit tests for RGB332 and BGR233 writeback conversion
      drm/vkms: Add KUnit tests for RGB565 and BGR565 read conversion

 drivers/gpu/drm/vkms/tests/vkms_format_test.c | 202 ++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_formats.c           |  24 ++-
 drivers/gpu/drm/vkms/vkms_formats.h           |   8 +
 3 files changed, 226 insertions(+), 8 deletions(-)
---
base-commit: 1223ebe9604b2eca5d8f56c15a239b03ae332a83
change-id: 20261116-rgb565-test-3d8f9c3c9b3e

Best regards,
--  
Sidharth Saha <ssaha2000@gmail.com>


