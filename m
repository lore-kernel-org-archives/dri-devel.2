Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912E7606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 07:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvtsmD9t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED14D10E40D;
	Sun, 29 Nov 2026 07:30:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16EC910E40D
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 07:30:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C006543202;
 Sun, 29 Nov 2026 07:30:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1795937434;
 b=Wewc5GRbfJYUZ4ozb4sysWcouLD9n9HwXewWhmmaj8NV5zVeEQ9EcIC/SG5UDxuhH4Oq
 Wd0D9akK6Um/10F2DHFYVDm5r8zshxz+IBwCWn5ttICo5P7a/L7PRmzb1jc4huYaPKsm+
 Cek/VFEdXMNdOhgnEp8vZtYgeSL3sOcxAxEk8hghlBpVOpaqVGehT4S5Z49reqc9slxR1
 rSk2MHatAo4pEE29StYsccUXt2OPMGTKsy6BzJes2tm+Hy9JXlWlyVq4ombK7v8u7+utl
 xettsa4nDPL2Fb1JJIFEFk8DQmMP3hsbzRYGInxrUCWYqpj+prVCodRr4XUasap/F/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1795937434;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=MUvlJ6Cw/Vut8TuPQy3y7q4fcXgZ+Y4lmvg5XODAF6E=;
 b=nCeMG/Nza9Y4oCg6ZX5eJImk5DJOS8U/DNL59d7P9zuec94ZetsXC0WrvTPmPJfeekzV
 b4A3ZW1IBg9d/PxZjgRQ2YtR5c2mSMgzBOn8a01EeG/qINSletZtfqH8cDs9rTK9BpJv+
 6dkkUaNh4/bDNnG6YmAVMEV5IpLzDx709QtyryiLHSQMWLw/IO01GndhQSC9fJXbfvlKm
 RhigvoUM7ruJbXkIAiPhpv2iMW6lXnk4EzK63uPfgvHyWCTdes6QqqE6pQZ08PrY9MZjE
 R3Q8sFhjRaZAMY3slKZNcZF13ZNkT59+8jIuaPwNnK9UPXnTDASaYRmy0Sj8SnUqR2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 52AAD1F00897;
 Sun, 29 Nov 2026 07:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795937434;
 bh=MUvlJ6Cw/Vut8TuPQy3y7q4fcXgZ+Y4lmvg5XODAF6E=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=BvtsmD9tIx30zzTu0DqciaK0WPpFmT0Rdhg/AIcz5C8pJaK76sFzhIUKp+WyUzg8t
 NsGg+h7COaIo3cQpKpc3WMc2YoKh6/EEQhT7SrDqq297qrgR40+gYf3Ng0NpbnqQwW
 zHbJSBfsQRYQwHZ6vCn1ey8CbtDvdOmtP7+pLDDyM+dQiSqvod3OvywWQqv1KjwOJY
 08blHrHvEei91krDtLCo09AGvBIcYe5pYq0Xop1ITkO7WK8yhsdXKaVKDRxHkbOshL
 Ar72rT3b89wIIBt0VobEShFjCNx1rWxry69oxsibvSNqHZbaGh089Ja8aE/pIx1HU0
 s3lXfMpyqPu/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D336C4E390;
 Sun, 29 Nov 2026 07:30:29 +0000 (UTC)
From: Arina Kharlamova via B4 Relay
 <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:30:06 +0400
Subject: [PATCH] drm/bridge: anx7625: Disable the HPD IRQ before destroying
 its workqueue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-s2p-d31-v1-1-02c6e8706e18@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDVphwiuIha0U8YC6SAScXfF8
 kv+9y4QCkwCdXJBoIOFlznCpAnYsZsHUuyiATUWxmClBFflMqOyvMTOWu/KXkOs10Cez++paX/
 L3k9kt3cO9/0AdlYTXGsAAAA=
X-Change-ID: 20261129-s2p-d31-3482accfd8b0
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Xin Ji <xji@analogixsemi.com>, Sam Ravnborg <sam@ravnborg.org>
Cc: dri-devel@lists.freedesktop.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937428; l=1677;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=rQ51S/3auENcvoKjNimQCQRx/5btuRR0yyDkOvT2gBM=;
 b=gNrGHCzEM49pSMDAo65spKrmboh40vNfLnh5qPsSynnwzxmvqJDmPARBMR1nWvCykh02bGc4V
 9uAZ1pwzjnRCYjRl5ctYcBmv6RKXv94cuEc91TFesaPdxrsnz3RrxI/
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

The HPD interrupt is requested with devm_request_threaded_irq(), so it
is only freed after anx7625_i2c_remove() returns. The remove callback
destroys the workqueue that the interrupt handler queues work on while
the interrupt is still enabled. An HPD edge in that window makes
anx7625_intr_hpd_isr() call queue_work() on a destroyed workqueue.

Disable the interrupt before the workqueue is destroyed. disable_irq()
also waits for a running handler to finish.

Fixes: 8bdfc5dae4e3 ("drm/bridge: anx7625: Add anx7625 MIPI DSI/DPI to DP")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/gpu/drm/bridge/analogix/anx7625.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/bridge/analogix/anx7625.c
index c3af88e14f8b..f217eedab4b9 100644
--- a/drivers/gpu/drm/bridge/analogix/anx7625.c
+++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
@@ -2977,8 +2977,10 @@ static void anx7625_i2c_remove(struct i2c_client *client)
 
 	drm_bridge_remove(&platform->bridge);
 
-	if (platform->pdata.intp_irq)
+	if (platform->pdata.intp_irq) {
+		disable_irq(platform->pdata.intp_irq);
 		destroy_workqueue(platform->workqueue);
+	}
 
 	if (platform->hdcp_workqueue) {
 		cancel_delayed_work(&platform->hdcp_work);

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d31-3482accfd8b0

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


