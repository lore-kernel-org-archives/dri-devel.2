Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA47606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KD05LpZr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BB0410E21C;
	Thu, 10 Dec 2026 19:54:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16E2610E21C
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:54:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C08D3411A1;
 Thu, 10 Dec 2026 19:54:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796932474;
 b=HT0cCuVZhQgAHfZ88sKwbXX4gDeUIKZE2cKhMyeb67vnQBq/JTpA26sZw8Urx/4Ec+3A
 Di/BsnIgwNkeSCqe7F0kTfDMpFxLH2eUfQAaBQU5IoEACvnX+c8M3gj4A64w+PVCwzlJR
 ViYP801ViBJYlnwipSECk+iictbCqFAizjjmT1UL2VR+Xd9HxSDYBPGHLqrvOadriRAIf
 3jjUGd8PbLk0lYZkRZ97F+B3fDUOqn+Lu55B6M6D/RgaN8neOkbeeZ4ptlAkzN1IIGjRo
 ydBAmfg9OJBQ+Yfb901MRPH8tepQzhqnt4GtoD0jsVqNJOuVoT2L1RuDdxw2UUVS5Qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796932474;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=AcQXlc93/otgFdNYTM/UPQ9KDv3HBRBPL9o8ndUg8o4=;
 b=1po1o9SqVMYQfe5SIYV42eNedYDXTrcXaP70X5+vQ44P92hK3DTqpyecZmBDS+madi9I
 ocTyyQds0vYKvo9Pcrvt6O7vhIgQtWjuOBbp0PcWqke3hXV6eUEGH9+d/P1U6m0sVBKnO
 TJFHq27EgK1TXOyy4eJX1OJPW205EhWWR+GtkxjXb8WtHNqXRYhL7hbSBDIUBv4nZ+m99
 cbLOoD5Tcbzab6wLUcFzCQw8a2EHWTBk7dOfQovhLckTD9HTgKo5Wlmx+RLN+dGFAtUVe
 O0Z9gjfLgohJRdutwkGKM/O2tG0pkjZLKGt0I2F049kHIllJ2LC6woAPJgWW5BraadQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 146EF1F00936;
 Thu, 10 Dec 2026 19:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796932474;
 bh=AcQXlc93/otgFdNYTM/UPQ9KDv3HBRBPL9o8ndUg8o4=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=KD05LpZrmN8OmyjvfSKhDpECf44/TOJJG+qjRVoLbXVto3RK3V3BuxI2g+FokKD8r
 QyIGBk+IucPagv/MmegMVyy19jz4phykjJIRqtfcLbzweVmDdwFZrai/QglbW14uyB
 u3bbCenZZlM3fiVrA7uV4gbQx+1yGthABSEaY7eAyVYDPHw1JmvRcAqqScJ3t/0mif
 pGEqY9o+2b4oqx+HWJgHU4WfgyaPVLparm72y6GI7vunNIg9mfgXxFwwDLL/KlufoN
 gqfhVcxnbb9TXiVeX6Sw8gLjxix7UmiXf1EH+WcCr5msbagtJ4j02N0MF0Gh9Ad23k
 y7R/xlPg1EoGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6BB28522A4;
 Thu, 10 Dec 2026 19:54:33 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH RFC 0/3] drm/tiny: GPIO-backed parallel DBI display on the
 Securifi Almond+
Date: Thu, 10 Dec 2026 22:54:32 +0300
Message-Id: <20261210-b4-almondplus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2PTWoDMQxGrzJ4XYPt8ThytoUeoNuShaSRE5fMT
 +2ZUgi5e900IASfeDxJN1WlZKnq2N1Uke9c8zK3YF86xRecz6Lz2LJyxgXrrNHkNV6nZR7X617
 1WCZ9XvOiS2KNhxidRbDBgmqCtUjKPw/5h3p/e1Wn/2Hd6VN4+9M+sSJfe1u9PVnCKpqXacrbs
 XPRIUcKsU9omGnwFql1DgZhMIdWLH3wDxVufGkXtwdMAxKFAKk3yMCOB+op8OA8W2BEAAPs1el
 +/wVuzmfkBQEAAA==
X-Change-ID: 20261210-b4-almondplus-drm-gpio-rfc-a79921a81618
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796932472; l=2259;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=YkNb9T8YWzXSjdBOOZA+38o1omTVK+9J4GXYEKdEZM4=;
 b=GfDDZIxEKkNEf0wZ4v+Vo4EqDcWbcS0yEMENlmNbefqpXeOKUr4YWxMM70sfee/3i742M6C5Y
 6SaZNaOgdnaAX1Ai4vvrHLXRqVNziE7lyF/evX7NVOQrswR5XZc3c+6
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
while RGB565 pixels use all sixteen. RD remains inactive. The panel
can use the DBI helpers for format conversion and damage transfers.
The first patch propagates window setup failures and allows the
command error path to run with a non-SPI transport.

I'd appreciate feedback on whether drm/tiny and a transport local to
the driver are the right shape for this board, particularly how to
represent parallel DBI when the connector and controller are fixed.
The series uses the standard GPIO consumer API. The board DTS and
Cortina-specific transfer optimization are outside this RFC.

The board ran the GPIO driver on an earlier v7.4-rc4 integration.
The tested path completed full-screen KMS updates and backlight
cycling. Eight steady full-screen updates averaged 384 ms. This
covers the board's normal GPIO timing, with no external timing
capture at the panel connector.

The devicetree schema has one dependency, the Securifi vendor prefix
in the already-posted Cortina platform series. The driver needs no
other patches from that series to build.

Link: https://lore.kernel.org/r/20261209-cs75xx-platform-v10-1-157c730d7a41@gmail.com
---
Fil Dunsky (3):
      drm/mipi-dbi: Handle command errors on non-SPI buses
      dt-bindings: display: Describe the Securifi Almond+ LCD
      drm/tiny: Add a driver for the Securifi Almond+ LCD

 .../display/panel/securifi,almondplus-panel.yaml   |  90 +++++
 MAINTAINERS                                        |   7 +
 drivers/gpu/drm/drm_mipi_dbi.c                     |  30 +-
 drivers/gpu/drm/tiny/Kconfig                       |  14 +
 drivers/gpu/drm/tiny/Makefile                      |   1 +
 drivers/gpu/drm/tiny/almondplus-panel.c            | 413 +++++++++++++++++++++
 include/drm/drm_mipi_dbi.h                         |   6 +-
 7 files changed, 546 insertions(+), 15 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-b4-almondplus-drm-gpio-rfc-a79921a81618
prerequisite-patch-id: 104c6fb668f30ac8c2c5b3b6c524c18caa8808c4

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


