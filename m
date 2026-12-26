Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52534606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 17:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btmRocjG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 997E910E592;
	Sat, 26 Dec 2026 17:33:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A62810E2D3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 17:33:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0ECB442ACE;
 Sat, 26 Dec 2026 17:33:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798306385;
 b=JijhqswCjVJHSEZXxrsYrRIu537BmunTHh6dDu48or1UpRaQgB0f+cTZaVcRPG2IeKiT
 gK78RH7RPXuUvDdz5FILzUrQVoowK+wIMjEZhxT40Z3xMPiIG8B676BUdLi2wNt7dAIN2
 NkxUECuQYZPnZVcKY1zYi7b5+/9+Cl7xcLcbS3umDVgyPba1lArxRg+QJRUDZFKNIZleW
 h9B4fbDEWEOlJ7IWbr1r8EpBe8o39eA//DAgPaag64tN9Ia4ptgC2v9VLCkhW/mwBK7sk
 C1sWUpVxkEIoRH4JHQp/JT/XjKBw/DQUO9e+v8qbXXX1K+n0ROtO2zFfwEWJiS8eGTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798306385;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=1Hpm9hh2l81KRoCzogtQn1v5WT7qLjRQ+xjjOZNjryc=;
 b=hMX5Jpaa8+hnYDzbZbZYJgkbDTycdweIzsMyZZclYtx8KFWgaeoAhCbUF2ziidWG8pwu
 V25MHZEp9l3hn9114KGhBD+hxfZXeVsyJK+oQzAUs+fvNxw9LEq1MKKJax7We2wSkMMqh
 oOe5ssYz0JawwfR35MRYlAxWWLpTVQtRKbR4fVUzJB0yUkg/WJ34hsipz26aTVxm/RMF6
 maM1nG7xNNhmBK9wc1oCeD1/VygKIbtA+8PnmN/R6s+1ZA0KrQwAJSpA1CZa3Av8Pbwxy
 GvUwzGs56V/8JJHrYpbx+VoLcrA2cYo03hXIvPxePS7tqe+KCm4Rs3lJ4JYui9xu2XQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 60D611F000D9;
 Sat, 26 Dec 2026 17:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798306385;
 bh=1Hpm9hh2l81KRoCzogtQn1v5WT7qLjRQ+xjjOZNjryc=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=btmRocjGzJjHs8Zwut9VQOIGpR24q8s96y0zri5VpYjpjucqdDaDrnln9KCvDgHJl
 uKH03GSSGa8ESbTycomXGN43EMUDcBvE9m21gCz/QcKbM0q7+4p2BbGB+p+OkEa/kI
 U822ieEto3H9yjkr21koUll9HGz9CujFnau9LCj8WxreoZe8eMQVQv9F5WCYIcWAeN
 nCQZNP6Bf+ulkTIzLruGARYeuG8NPeIj4iDw28p5xvcXhnXv18rIjA41513Jx1SyIb
 I2EPAWuRW8xvBVzHD+1tn4VLy7EnnJH3vbiDQbtTg0QJN3tR98chzbabteLCHd655N
 kVYQhSeQytHIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C7A4957D9B;
 Sat, 26 Dec 2026 17:33:04 +0000 (UTC)
From: Chris Jean via B4 Relay <devnull+gaarai.gaarai.com@kernel.org>
Subject: [PATCH 0/3] drm/panel: st7703: Add Aislpc R36Max panel
Date: Sat, 26 Dec 2026 11:33:04 -0600
Message-Id: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDWpIW3iKmJRNRiJn3QQibi7Y
 vkt3rtAKDAJlMkFgQ4WXuaILE3AD27uSXEbDajRZIhGhdxM7lSyWatzVejGd8ahts5CbNZAHZ/
 fr6p/y96M5Ld3Avf9AEd4oYZxAAAA
X-Change-ID: 20261226-r36max-st7703-40bcf6a207a7
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Chris Jean <gaarai@gaarai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798306384; l=2613;
 i=gaarai@gaarai.com; s=20261226; h=from:subject:message-id;
 bh=Uz10HFnlQhwwNXUxcTfJEuP4LNSfLr/OTjOL/LOpN7s=;
 b=FqZ0pIBCAVHgu/yW+ywkpoybjDSl95VEH0Tu4GY0WDuD0JAKxGn8wdvDnaEYNQ29VWR+z7jEu
 Iclt6XOmtHgAKdf4F556DFl7k1o5by8qDSsnimHQWPJ33rzsUAlfcb6
X-Developer-Key: i=gaarai@gaarai.com; a=ed25519;
 pk=Jlsngc10KV90nc06Nn2tgbDIar86dSCWeODyZ3qZxGw=
X-Endpoint-Received: by B4 Relay for gaarai@gaarai.com/20261226 with
 auth_id=2001
X-Original-From: Chris Jean <gaarai@gaarai.com>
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
Reply-To: gaarai@gaarai.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Aislpc R36Max is an RK3326 handheld game console with a 4.0" 720x720
MIPI DSI panel driven by a Sitronix ST7703. This series adds the panel to
the st7703 driver.

Since commit a8e72d97ce2e ("drm/panel: st7703: move init commands to
prepare()"), the init sequence is sent before the video stream starts,
which this panel needs. Two things still differ from the panels the
driver already supports, and both are needed for a picture:

- sleep out and display on must also be sent from prepare, before the
  video stream starts, as the vendor kernel does. With the current
  driver flow (sleep out and display on from enable) the panel keeps
  showing a stale frame. Patch 3 adds a display_on_in_prepare flag to
  the panel description; it is only set for this panel, so the other
  panels are unchanged.
- the DSI clock has to be non-continuous.

The board device tree will follow in a separate series.

Testing: the driver code of patch 3, unchanged, backported to 6.18 and
run on an R36Max: picture on a cold power-on, on a warm restart and
after resume from suspend to RAM, each checked by a camera with button
presses moving a menu. The same panel description without the flag
showed no live picture after a warm restart. On this mainline base: the
driver builds for arm64 with W=1 and no warnings, and checkpatch
--strict is clean.

AI assistance: this series was prepared with an AI coding assistant,
Claude Code (Claude Opus 5.5), working on a port of an open-source
handheld firmware to this device. I asked it to bring up the panel on
mainline drivers, then to prepare the change for upstream. It found the
required differences by experiments on the device (several kernels
tried one after another, with the screen checked by a camera), took the
init sequence and timings from the vendor device tree, and wrote the
code and these messages. I reviewed the series, tested it on my device,
and am responsible for it.

Signed-off-by: Chris Jean <gaarai@gaarai.com>
---
Chris Jean (3):
      dt-bindings: vendor-prefixes: Add Aislpc
      dt-bindings: display: panel: rocktech,jh057n00900: Add Aislpc R36Max panel
      drm/panel: st7703: Add Aislpc R36Max panel

 .../display/panel/rocktech,jh057n00900.yaml        |  2 +
 .../devicetree/bindings/vendor-prefixes.yaml       |  2 +
 drivers/gpu/drm/panel/panel-sitronix-st7703.c      | 92 ++++++++++++++++++++++
 3 files changed, 96 insertions(+)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-r36max-st7703-40bcf6a207a7

Best regards,
--  
Chris Jean <gaarai@gaarai.com>


