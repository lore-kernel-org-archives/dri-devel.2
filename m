Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99406606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 07:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/jRDVAx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09F4910E3C2;
	Sun, 29 Nov 2026 07:30:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D090A10E43E
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 07:30:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 10CDD60D7A;
 Sun, 29 Nov 2026 07:30:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1795937440;
 b=kcWI9FyXaQyBwqMtInRJ748DnDyx31iVaJiilikBhgScSyZD324q5CXS6HUuENlDgElp
 a8oYrtyE3EcceK7SBr9JPLmsVzny/wfHf6RzaTwbrHlaP4oxE3xpaE/EXvdsepPwABjmd
 piyw9zJENbvlhOs71Zc44gRcbzkI1cSrzBcqzcR8GlxptjuGMZaMQSfNM4epIsQshFmsi
 dxV3gddq6YT45PaqHJ1I4FTSUH5G427CzY5p/6KjMgDwuzJm60xUvqg/C4mBjEcWb45/6
 ahFTs68tXK4pFnTyS8xYsBXcJUxgL8v4VX+X2LzvGII5EZkc1izE1XYXm/harS4/Vww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1795937440;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=jgwOOJPNw2JYw4twTaAbcjnGM2T9sCow0tTXncxd2hs=;
 b=Ay3r/HgzdIuJdtgNMccLErrZv8Jf711zpAHZu/g0TLq2t2vnT4VxrJ3egx9JSTj4kjsD
 9JPYmCYYrULFT1P3OoYTpbhLT9eHEQsz8ihK2l1Y25KOFwpmJYjq1K0VgBYXwHKGhx+QV
 cQ8HNi3A4EVEqFxwGziteixOBmftouxbBjVHCzJfijTOyRfv2xct4/9nWsclGLxdt3QFQ
 ivucZCBsruLNpXmutjDp9606DAcqqJGcw/8DuHZkXh7JrtCyPQhMib7NV/BoKouqAnOyD
 vrIiILz06QuSOKhYCcltcD19KQezUfxfXXY04WlYWGLWsMI7CfbrlfDmt9bDGdA19RA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 70A521F00897;
 Sun, 29 Nov 2026 07:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795937440;
 bh=jgwOOJPNw2JYw4twTaAbcjnGM2T9sCow0tTXncxd2hs=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=d/jRDVAxVvc5OkJkNqgJHlDFw8bjpzeqboV2WrGsiK3K6VHU80YagVugkte4nMJHa
 Vtc6s2iBI4ITNE3H9wGyE9Lfg+Q9feibtz9Rkrwy0E1/9/Y90ZLApwfb+1gX+iwT3p
 bH78et9+fPcNTJs6kIAOoSeQbiObgIam9xhBZUPviMFJ3oERg/CfCm5nPLxuaw6Br+
 kQ5p6xk4o+NzmiO69zBJOD67l3jXPhRIoKGegjAIUrmfv84GvqkbNsID1J0Cn6H04+
 xUgNHOCMEb6I1ckoagXRHoCiiS6JzjG0bUvq2UryHf2Tfd4v5Aszpq0KuZq6Tf3gg6
 2PZuKrof9PTIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id F20184E390;
 Sun, 29 Nov 2026 07:30:35 +0000 (UTC)
From: Arina Kharlamova via B4 Relay
 <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:30:34 +0400
Subject: [PATCH] drm/ingenic: Disable the clocks after shutting down the
 display
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-s2p-d81-v1-1-96754f58581c@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNL3WKjAt0UC0NdI4OkxKRkc0OTxNQUJaDqgqLUtMwKsEnRsRB+cWl
 SVmpyCUi7Um0tANq9EARrAAAA
X-Change-ID: 20261129-s2p-d81-20babc714aed
To: Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sam Ravnborg <sam@ravnborg.org>
Cc: linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937435; l=1843;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=cxC+QNRePocMrHkK4JakpH6LtIwnoCxbjenQFwFwCVU=;
 b=4z8vYwEPYoheF5HtXciwrRM3i/2qCFhqOV7ApTmKImk0IyoZO8m7cYkoz3Oajd3J16WNv87lS
 3HyqXNYhL8NCCYr4mgwpNVAjofKTdA5lb9N1IbIATi7fYwT+o3jK008
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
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
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

ingenic_drm_unbind() disables the LCD and pixel clocks before it calls
drm_dev_unregister() and drm_atomic_helper_shutdown(). The shutdown
disables the CRTC and the planes, which writes the LCD controller
registers through the regmap, and the vblank interrupt stays enabled
until then. All of that now happens with the clocks already off.

Unregister the device and shut down the display first, then remove the
clock notifier and disable the clocks.

Fixes: 90b86fcc47b4 ("DRM: Add KMS driver for the Ingenic JZ47xx SoCs")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d..bc4a6dec680d 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -1441,13 +1441,14 @@ static void ingenic_drm_unbind(struct device *dev)
 	struct ingenic_drm *priv = dev_get_drvdata(dev);
 	struct clk *parent_clk = clk_get_parent(priv->pix_clk);
 
+	drm_dev_unregister(&priv->drm);
+	drm_atomic_helper_shutdown(&priv->drm);
+
 	clk_notifier_unregister(parent_clk, &priv->clock_nb);
 	if (priv->lcd_clk)
 		clk_disable_unprepare(priv->lcd_clk);
 	clk_disable_unprepare(priv->pix_clk);
 
-	drm_dev_unregister(&priv->drm);
-	drm_atomic_helper_shutdown(&priv->drm);
 	dev_set_drvdata(dev, NULL);
 }
 

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d81-20babc714aed

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


