Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD13606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzcgY3GK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 816D010E296;
	Fri, 11 Dec 2026 13:23:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C59810E296
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:23:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2D22C45483;
 Fri, 11 Dec 2026 13:23:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796995433;
 b=xQMtzUUR7mb0WwkMOsmLd6dH8wHf09RdlmYipcOeArY4UmBDfeOk1gTkj81GWVUtMdr0
 Dq/3ZbJWE0F6I/AYJUrR8msbmeAUKlYcMDFoMLIrGCwpCWnN6X2EQ3Tm0PkDwqZbhzn8B
 9BHGn/PPbaoamoexLeu9kE+sfL3GyCzf5/YdLUnNFA8y64mBf4d35pOTUBuKJWQWALB5z
 mxadncw9iTl9HTwoRkFdL7iBRqfR3230RDAeh0xVU7Fy0xv/O2stBpAHsgsE8Hj7XORFk
 wfAxNPzLqKgqg0Wwu+25NO4OVWODHXm/PKO4f8uOPDZ7JpjIO/qhoGHAGaKMInFlWOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796995433;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=XfGhHPQGzAt0PcWYswVXgfaf8Q01mdfkN4ASGZL1Zlk=;
 b=QP5gcTPc3WA7aZdoQU2yfqPsyqbh4kEqaGAy7lClwLONLQxK/WOOQpAQL3bflOgtIqlJ
 rcp9uScHAabw5SlucNmiYrNvePhkmmm5eCqJm+mzN4uhUpqAPMb6RNYdkGxI0v0FSw0x7
 SOtShEJo34FrIDcvMfO7yFQ/JQ/juY/fiDfrrzBmTPHOS/5al16F2rPk6MdASxPAAQRQV
 0sJKutYtFOAWA8NEUtr2O7opA6pBq/kszVUvWrwU9xfhPBg3Qxx9EOnxzqjyhmEAp+/mm
 WrDEUuKceEHvzviwIKveGthM9TclQCvSYwD/gXuRdVJhXf0SL4LpvCqkmgUwwv4pPNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6D2BD1F0092B;
 Fri, 11 Dec 2026 13:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796995433;
 bh=XfGhHPQGzAt0PcWYswVXgfaf8Q01mdfkN4ASGZL1Zlk=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=OzcgY3GKxi/MBoSQiILzjgM0TXiVT+cGQX9iOw34TF3TC4Jqe2/zvxsN58bovuLDk
 lgRRrTw7RQRqPBdpO4GIMePkPu48dS1lLGRP5g3RQ4n1M3CRUHC8neL2X4M3YL6doz
 b/6rsEGjF4cZpbst2Hg2d5w9V+8XHPF8zrvz67OJeMCxMUW42dsf+MsJAdJBqANPVE
 eO8ULL13IScRTHqJquED8WYNUyiYu0TeD1VVyZaxc4PEA5RmRxRpZ4B47RMVpL4h19
 w9ThkErRKd1QKzOWTX0+wPK88080QqtkgBqlmn8tGLD5vRwpRji0s0JP1zEtY0hLDM
 8rXlG+Y9E11ng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id DB5E952822;
 Fri, 11 Dec 2026 13:23:51 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH RFC v2 0/5] drm/tiny: GPIO-backed parallel DBI display on
 the Securifi Almond+
Date: Fri, 11 Dec 2026 16:23:50 +0300
Message-Id: <20261211-b4-almondplus-drm-gpio-rfc-v2-0-b018f31ac0bf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42Q0WrEIBBFfyX4XIsa4+o+FQr7AX0t+zBONHGJS
 VaT0LLk32vT/YDCMHCHy50z8yDZpeAyOVcPktwWcpjGIsRLRbCHsXM0tEUTwYTigjNqJYUhTmM
 7D2umbYq0m8NEk0cKJ2MEB80V16QEzMn58HWEf5KPyzu5/g3zam8Ol9/Ypy25+1pWL0+vhewoT
 jGGpaAYAWisMrUHhmgbycGWjoqBbtipFLpaySMKFuwL8bnirBi8VUr7mgFqFNjY2ipshESuEUB
 rplEeTH3Iy5S+jyds/ED4z70bp4x6Z0C2Amwr/FsXIQyvhZxc933/AWGAgVNdAQAA
X-Change-ID: 20261210-b4-almondplus-drm-gpio-rfc-a79921a81618
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Noralf_Tr=C3=B8nnes?= <noralf@tronnes.org>, 
 Thierry Reding <treding@nvidia.com>, Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796995430; l=2638;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=bRP7y3Ln2j6wlfmONQp5cOroEzHYnXt1lwM+LPaq9A4=;
 b=0/RYdtZwvPDhk6WQcaByLwYUY4oxbyq9h997ckmC/KMLSilcyWEdTTooCNLbPfe5+8Jhxe6nV
 m9f8LHpft/BDBflYA3UUpHR3W33E4TMqhLVdk8gDI3RjYuTcdr2pmZq
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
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
Reply-To: filipp.dunsky@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Almond+ has a fixed 480x320 LCD with an ILI9488 on a parallel
8080-style bus. Commands and parameters use the low eight data lines,
while RGB565 pixels use all sixteen. The driver uses the standard GPIO
consumer API and the MIPI DBI helpers. The board DTS and the local
Cortina-specific transport optimization are outside this RFC.

Feedback on the placement in drm/tiny and on the local parallel DBI
transport is welcome. The binding requires the already-posted Securifi
vendor prefix; the driver needs no other patches from that series.

Built for ARM with SPI enabled, and with SPI disabled for both built-in
and module configurations. On Almond+ the GPIO path completed nine
480x320 KMS updates, an explicit CRTC disable/enable and backlight
cycling. Normal driver unbind turned off the backlight. After rebind,
three further full-screen commits passed. The test read back backlight
power through sysfs and checked the GPIO output level after unbind.
These checks did not include panel pixel readback.

Changes in v2:
- Split the set-window error fix, transport-independent logging and
  the SPI-disabled build cleanup into separate DBI changes.
- Skip updates while hardware enable has failed and serialize display
  disable with DRM unplug. Turn off the backlight and assert reset
  on normal driver removal.
- Link to v1: https://patch.msgid.link/20261210-b4-almondplus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com

Link: https://lore.kernel.org/r/20261209-cs75xx-platform-v10-1-157c730d7a41@gmail.com

---
Fil Dunsky (5):
      drm/mipi-dbi: Stop pixel writes when window setup fails
      drm/mipi-dbi: Log command failures without an SPI dependency
      drm/mipi-dbi: Build the default read command list with SPI
      dt-bindings: display: Describe the Securifi Almond+ LCD
      drm/tiny: Add a driver for the Securifi Almond+ LCD

 .../display/panel/securifi,almondplus-panel.yaml   |  90 +++++
 MAINTAINERS                                        |   7 +
 drivers/gpu/drm/drm_mipi_dbi.c                     | 107 ++---
 drivers/gpu/drm/tiny/Kconfig                       |  14 +
 drivers/gpu/drm/tiny/Makefile                      |   1 +
 drivers/gpu/drm/tiny/almondplus-panel.c            | 442 +++++++++++++++++++++
 include/drm/drm_mipi_dbi.h                         |  13 +-
 7 files changed, 622 insertions(+), 52 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-b4-almondplus-drm-gpio-rfc-a79921a81618
prerequisite-patch-id: 104c6fb668f30ac8c2c5b3b6c524c18caa8808c4

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


