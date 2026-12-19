Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1A7606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4mjIc2p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C939410E53F;
	Sat, 19 Dec 2026 11:58:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1025E10E53F
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:58:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3878660214;
 Sat, 19 Dec 2026 11:58:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797681526;
 b=xl9lfDKx76hqvgGP0s/h0K2DPXpi1Se2mtVBUZvxSBQ30QH0JCaIxnO2npAGM4O00SbM
 LuyBwb2Q5JScX3ZvoT/kvXR9FWjQnKbR+AheAAnweSA4xLfW6bEmLiwW9StPyZXpRmQ/a
 BlgZ6KxGS3Gq5jmaXEg0D8EPUSbzTQGBHPlN28nZZfBM7zfCiYwK9Qt5KZnmcYJE1cv+9
 x4FQxD6Ms49v+mMY3ofYwwNYCAKVvTB5t8RMyBJCmUpddIGUHfCnRSMkPxiWzQlRH+kM2
 3P/QQ10r4qj2vc7O2mOHEYTs5BceoUqjBFyLkgjU03lbUB/w0+h14n0svRu3fIVJuoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797681526;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=4UJSzASEp45f44rTXkwzJmLJQC7b62DePIPAlvYBd88=;
 b=d6XxhtZxDQ1KornTitUCdcl34etf2Prg57Vd+6rU/ym9f99/yElK2+3PN7IpJkI/Xl3x
 WzYny2TON9KX/HM+/R4VrtTg10VZRkMh3RGdXWlBUAMnIh5Jz2MWa74B4+PvV3Wqwrk/x
 7xaCHSVGqKgMUHrpD4rNfPEGxxChLH0LNsRsKhgdrYpKwHZ+0IZbpwBl3SiGwP0J0HhCb
 GtZAxfh+vFiWYS/EGz8A6zdV1siZULAUVOQ2IaUrQZsb9lrc0fV+p8GovHt/GysR6+U6L
 gOpC64HmANTfs33ROy8YC2bIOvVT9Z+/GJVYr1MJ2kNvJf5bhYYKgitZ36Owzy3HMDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6F8DC1F000D9;
 Sat, 19 Dec 2026 11:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797681526;
 bh=4UJSzASEp45f44rTXkwzJmLJQC7b62DePIPAlvYBd88=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=D4mjIc2pyDsBbdWOzyolNkyelogd8OBeMP+I7+UkKpcAH8HFGacDWQMtZsO+Z91Hd
 h2mDHFHJBLV/9ggH3MiAq6Qd4ZS5HIw6CvniyWIVT8CEaNQESsapCBWaKevbtDB9Ph
 F5HeU5QML+FlhEX2ED+Mqr1/LOb8gWN8unb7SPqT4CrpfEHg8ha2uxVZ6Hs5kGlHzX
 kvUMWwpP1jbazPrukqbsMSNZt8u85/AMlnDIk9HxKoQEV0lpVZxqzzy9W8VYde6hzT
 /OFj2wZruWNDSOffoxDdwBLeOCmUXYfBx38WmoveHN8afvbsy54MWMAEFXzBCTRQeO
 LZw4n+6qH8Slw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C092F55857;
 Sat, 19 Dec 2026 11:58:45 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay
 <devnull+azkali.limited.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 18:58:45 +0700
Subject: [PATCH] gpu: host1x: mipi: Release the clock on power down
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQrCMBAF0KsMf92BTNBAcxVxkaZjHVtrSaoIp
 XcXdfk2b0PVYloRaUPRl1V7zIgkDSFf0zwoW49I8M4H8dLyqkNJfLfFOE8jT5pGdqE9BHcMknp
 BQ1iKXuz9W0/nv+uzu2levxX2/QMLkvABdwAAAA==
X-Change-ID: 20261219-tegra-mipi-clk-leak-069460561ad1
To: Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Jonathan Hunter <jonathanh@nvidia.com>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, 
 Thierry Reding <treding@nvidia.com>, dri-devel@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681524; l=1731;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=MJLJWDqyrfHLBtqKcLfNwrjc/L6SKJr6qSssHiICxwc=;
 b=Wpo1Np+Tp7ace9v8OnhMAMc+LnwBoau1n/FSGrkgz19+TiWialk1kh/w97i30uSjDi7uLHI7e
 Ldf8Ja2OcN8AFEuy8rsnoEiZc2XnlrjQwpYFf8vWhfoOW0Z5gsWyfbk
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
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
Reply-To: azkali.limited@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

tegra114_mipi_power_down() enables the calibration clock to write the
pad registers and never disables it again. Every power down leaks one
enable and the clock stays on for good.

Fixes: 15372d4be7f0 ("gpu: host1x: mipi: Power down regulators when unused")
Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
Found on the NVIDIA SHIELD Portable (Tegra114) by watching the enable
count of the mipi-cal clock in clk_summary: it went up by one on every
panel power down. With this change it is back to 0 after boot and after
each panel off/on cycle, and the panel still comes back.

Nobody noticed so far as mipi-cal sits under clk_m on Tegra114. A
separate patch for the clock driver moves it under PLL_P_OUT3, which then
stays on because of this leak.

Tested on top of v7.4-rc7, build tested on linux-next.

I wrote the change. The Claude AI assistant spotted the growing enable
count while testing, drafted this commit message and ran the builds and
the tests on the device.
---
 drivers/gpu/host1x/tegra114-mipi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/host1x/tegra114-mipi.c b/drivers/gpu/host1x/tegra114-mipi.c
index 49ed05d1a623..06130d453b9e 100644
--- a/drivers/gpu/host1x/tegra114-mipi.c
+++ b/drivers/gpu/host1x/tegra114-mipi.c
@@ -197,6 +197,8 @@ static int tegra114_mipi_power_down(struct tegra_mipi *mipi)
 	value |= MIPI_CAL_BIAS_PAD_PDVCLAMP;
 	tegra_mipi_writel(mipi, value, MIPI_CAL_BIAS_PAD_CFG0);
 
+	clk_disable(mipi->clk);
+
 	return 0;
 }
 

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-tegra-mipi-clk-leak-069460561ad1

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


