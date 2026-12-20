Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83DD606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=mgqiU9hf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD5F010E6CC;
	Sun, 20 Dec 2026 11:04:28 +0000 (UTC)
Received: from out-zbxj-a73.jellyfish.systems (out-zbxj-a73.jellyfish.systems
 [198.54.127.73])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2835610E264
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 10:47:28 +0000 (UTC)
Received: from localhost.localdomain (unknown [178.226.34.52])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail.spacemail.com (Postfix) with ESMTPSA id 4jsdHy37SRz8sWN;
 Sun, 20 Dec 2026 10:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
 s=spacemail; t=1797763344;
 bh=+G7JIjSC5CCmxcGB2tjGD5mcrC1an7UY66v3eVr1Ov8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=mgqiU9hfzw0uWQrK6QJUUk6aGRsldSxBCAAX62tnyeEeX+k8Pfs8RaOUtawiQJCX6
 h1AOZ2IRsvHhV8KoP5mmIF21fqRp7gv0DQxHe4sH1v+10HGDXYx4MpfnbHuxa1Owo/
 REn6kE5MQueXbsx0YxkQ/Cb5wB/umPiKspyx2Cv1SPUmj2ifKWMZ6N/XwRh6nvZ+PP
 F6mTtwk+e54AqxHqJqeGTkykr+9AILhM7MWxRrP9vKyCwm9HXZpE7IE0vQBGDo2dIw
 G1+5CqrE1X6A0gY5a6uV2CIX1uSX9PT7704soxEDatCTjY5vhSQndY+UA3Ly8C8LK5
 r91aH8D0mQbBA==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de,
	linux-fbdev@vger.kernel.org
Cc: Antonino Daplas <adaplas@gmail.com>,
	dri-devel@lists.freedesktop.org
Subject: [PATCH 3/4] fbdev: i810: Bound the I2C adapter name copy
Date: Sun, 20 Dec 2026 11:41:13 +0100
Message-ID: <20261220104115.7415-4-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <20261220104115.7415-1-github@ilyasm.dev>
References: <20261220104115.7415-1-github@ilyasm.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: github@ilyasm.dev
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use strscpy() to copy the name into the I2C adapter's array. All three
names passed by the driver fit with their terminators.

Link: https://docs.kernel.org/process/deprecated.html#strcpy
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
 drivers/video/fbdev/i810/i810-i2c.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/i810/i810-i2c.c b/drivers/video/fbdev/i810/i810-i2c.c
index 7db17d0d8a..6141e9d2ff 100644
--- a/drivers/video/fbdev/i810/i810-i2c.c
+++ b/drivers/video/fbdev/i810/i810-i2c.c
@@ -91,7 +91,7 @@ static int i810_setup_i2c_bus(struct i810fb_i2c_chan *chan, const char *name)
 {
         int rc;
 
-        strcpy(chan->adapter.name, name);
+	strscpy(chan->adapter.name, name);
         chan->adapter.owner             = THIS_MODULE;
         chan->adapter.algo_data         = &chan->algo;
         chan->adapter.dev.parent        = &chan->par->dev->dev;
-- 
2.53.0

