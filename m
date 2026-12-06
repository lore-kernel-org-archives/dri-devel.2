Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B948606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kfce0rMY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8129010FC33;
	Tue,  8 Dec 2026 15:44:19 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAB6710E31A
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 00:47:45 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so16437375e9.0
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 16:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796518064; x=1797122864; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=q8gDogEogpT52CXSuj/KsLNdaRzRDJoftu3jQzTk7zQ=;
 b=kfce0rMY4XBb4d40lPs9rjOEzA7sc18k6JEKcF7C6AtKUs3Gta36vnMdni8Uxg8OZ6
 H8zEEO4l2YExhcmDKhV92B4iQ18FvQD3u0d5XrXSbdcgM6Id4rc6p7HoV+1rmyKL2O0S
 vAQ3GqecbaV45qGQpwCGdAIZugj/TwVFL7vVUVC6YjlcrtZIxOvyAGpMM9qdH8+k1hdu
 OrXvxB7hBgmYz2FygFcRyM94SVINsYTCjV3o7KIgPGiIMedWLUdOjJwO0fiHiZuH9ZNS
 LbFYmMbsQNiCLsLNa/9ikMTQoix3kJ6/KOyFUI56QyO60ZVh9lIpwAI9vIBKrdoytfzT
 fmPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796518064; x=1797122864;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q8gDogEogpT52CXSuj/KsLNdaRzRDJoftu3jQzTk7zQ=;
 b=xotpDJoeL5DTqTjvftzq8bgaossE4oi/trGOdMVoW5jpVRMfQ67FJP7gEwyA309Aps
 nUWbhhyUBsmrI7qx4+RgipOW9AgDisilXkiLUZPeS4cZ4D1F7dgSB1tT+uqLWoYfWWS6
 1Zxe2qpJ/Hou9hsVCEazOraOmssOnps/rDud+6x/KzdjzDkpiGshiBHagQzQzvc8fRUE
 IZXv/Kb/dBYYlamoOJUnmoFrs6PTVGKubReHbrd+Liw9Hd/z2p5KIyRVSAgbZ28VTuMW
 0aWT+8gjoI7UNo27D4x734xuS6W1fbdp7xfh9W7YibYgX0lPBeKMgl7DwKEOoYFh9EU6
 fpVg==
X-Forwarded-Encrypted: i=1;
 AL+hErGskCh6YJtxoq8VjhbPKAD5XfoEmbqZ/rgD6bkqKC+nqW94djoJTSQJyYN6wud6+GIeF2IvZvaye2M=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+AOY51zBWgfxZCX89vxF9FVhz5IzEQsYbvQZXb06fTmNW9ezRk
 K3HNg20lu9gshjJPlS5Wf839+3nMGCjN+zi3vs2cAFwOzP8Hbjsc7A3M
X-Gm-Gg: AZFdTZdVzlw7gxHvO+fvU7WQFKhV+u39jYmnoadA3Fbw+4UG7ZtCjY92S1M1Kvz76wX
 +/p+UvSG/7irEao8aaIOJW46pS2D6Z13mFyqWQlX9sOcMqMsc2ocZXzbPRxxllrzRU0cix9/aqK
 WafNtTx3FQc45N3VDNh16Gn/GUFfQCnYtKqllz0xTwvQuznRLl6ppPcPh7SGY3wVocO7vIKaFRe
 VR8voq7lrU0CvkKD9mHa1A/U5ML1W+OTghiDBn3Vm8iNQ/voH/tGh0Y1kXMta6YukwIaKJbpOm0
 Bplokc/CR5ilQ9mfhpfFTqrtv5rFBTzPhvlQ/00f/GmcSCo5o3KZJeCk1ai5zcnzQ6wcKs4zBsM
 j0bFMfK51q1x+hkJN7cRBn1J4xpbhj0EuxfGhCvzhdQT3vtqv/BVQR85oyJukV8As5ASDPcBbd/
 ZgfODDADAZiiLEIYncNOSpw1SDA12HqX5z7dvxWf9AkZRjyQX30t4tDOmoNDZSCcdbUumHBYEYn
 3vqkfkKyr7gLNMapBXViJA+T1QTj6fhCu/vL00spuwRfoE6raiHme43fOwDQmNIXyQinKyvBemp
 BIRT2OqhowxDRvLwKPM4aUSyblCRCe85EWuGuZZq4Q==
X-Received: by 2002:a05:600c:468f:b0:4a3:59c9:a743 with SMTP id
 5b1f17b1804b1-4bbeb8ede08mr131670405e9.27.1796518064061; 
 Sat, 05 Dec 2026 16:47:44 -0800 (PST)
Received: from IsoOmenaM3 ([91.136.216.173]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435d9e6sm13259565f8f.48.2026.12.05.16.47.41
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 05 Dec 2026 16:47:42 -0800 (PST)
From: Mika Tammi <mikatammi@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 Gert Wollny <gert.wollny@collabora.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, etnaviv@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/etnaviv: Run the PPU flop reset on the i.MX 8M Plus NPU
Date: Sun,  6 Dec 2026 01:47:40 +0100
Message-ID: <20261206004740.25246-1-mikatammi@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vendor driver runs its flop reset every time it initialises a VIP
core that lacks one of three hardware fixes (EVIS2_FLOP_RESET_FIX,
USC_EVICT_CTRL_FIFO_FLOP_RESET_FIX, USC_ASYNC_CP_RTN_FLOP_RESET_FIX in
its feature database). The NPU of the i.MX 8M Plus (model 0x8000,
revision 0x8002) lacks the two USC ones, and is not in etnaviv's
table.

Without the reset, the first job after the NPU has powered up can hang
it, with its memory controller left busy. With the reset, no hang was
seen anymore in extensive testing.

Add the NPU to the table.

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
Claude Fable 5.2 was used in the process.

Tested on an i.MX 8M Plus with v7.4-rc5: jobs that hung the NPU as its
first job after a power-up, about once in a hundred power-ups, did not
in several thousand power-ups with the patch, and Mesa's Teflon tests
run through. Reproducers are available on request.

 drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c b/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
index eb4b253ff..c15878d9a 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
@@ -141,6 +141,11 @@ static const struct etnaviv_flop_reset_entry {
 		.chip_model = 0x8000,
 		.revision = 0x6205,
 	},
+	{
+		/* VIPNano-SI+, the NPU of the i.MX 8M Plus */
+		.chip_model = 0x8000,
+		.revision = 0x8002,
+	},
 };
 
 bool etnaviv_flop_reset_ppu_require(const struct etnaviv_chip_identity *chip_id)
-- 
2.54.0

