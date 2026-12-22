Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92B5606A684
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UifWOwv7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E539410F709;
	Tue, 22 Dec 2026 08:35:23 +0000 (UTC)
X-Greylist: delayed 33559 seconds by postgrey-1.36 at gabe;
 Tue, 22 Dec 2026 01:52:29 UTC
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net
 [13.76.78.106])
 by gabe.freedesktop.org (Postfix) with ESMTP id 8BA9F10E47E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 01:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
 Date:Message-ID:Content-Type:Content-Transfer-Encoding:
 MIME-Version; bh=J9gmJrFeGSXPeipOKmagY9QJe43gvFo2GmpbJoMeAxU=;
 b=UifWOwv7v3s5ozGf76uQxdnSYGfLKH1pNtDMaxQfskI0k2ajNa4/YQnCilOPmr
 2Ili4VAMKcd7Eyg1sgjZC4DRo8KeOchBLOPZhVVfck6inBCVJqlnXzyPafJYEawX
 UwoYDpArkk9fhJbCdUXw2v2VNFALq22aOxSzo0U/qL8E0=
Received: from whu.edu.cn (unknown [10.1.14.8])
 by app1 (Coremail) with UTF8SMTP id Bg4BCgCXRh7a1ylrxrC_AA--.45406S2;
 Tue, 22 Dec 2026 09:52:26 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
 by mtasvr (Coremail) with SMTP id _____wDHGFTW1ylr4PEcAQ--.15252S2;
 Tue, 22 Dec 2026 09:52:24 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/bridge: sii9234: release ctx->lock before disable_irq()
Date: Tue, 22 Dec 2026 09:52:22 +0800
Message-ID: <179790434299.243262.7325185446527410145@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: Bg4BCgCXRh7a1ylrxrC_AA--.45406S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu. edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJF15Zry5tF4rGry7Wr1rWFg_yoW8ury7pF
 W7Jr90vrWrXF4I9a17A3ZY9a4fAan3WayxCry7Wa4av3WYqF1SyFn7JFyYqFWrXr97Jwsx
 Kws8tryrCr1UAr7anT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
 cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
 v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
 6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
 126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
 12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
 Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xS
 Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
 0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
 6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
 vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
 42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
 IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUTfHjUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUJCGspRmUPjAAAsn
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sii9234_cable_out(), called from sii9234_remove(), acquires ctx->lock
and calls disable_irq() while holding it.  Meanwhile, the threaded
interrupt handler sii9234_irq_thread() acquires ctx->lock on entry.  If
sii9234_irq_thread() is running when sii9234_cable_out() disables the
IRQ, disable_irq() waits for the IRQ thread to finish while the IRQ
thread blocks on ctx->lock, causing a deadlock.

Check ctx->state under ctx->lock, release ctx->lock before calling
disable_irq(), and then reacquire ctx->lock to power off the device and
update ctx->state to ST_OFF.

Fixes: c0374eb804a2 ("drm/bridge: add Silicon Image SiI9234 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/gpu/drm/bridge/sii9234.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/sii9234.c b/drivers/gpu/drm/bridge/sii9234.c
index 9fef332db248..4f944d63cf21 100644
--- a/drivers/gpu/drm/bridge/sii9234.c
+++ b/drivers/gpu/drm/bridge/sii9234.c
@@ -608,12 +608,23 @@ static void sii9234_cable_in(struct sii9234 *ctx)
 
 static void sii9234_cable_out(struct sii9234 *ctx)
 {
+	bool irq_enabled = false;
+
+	mutex_lock(&ctx->lock);
+	if (ctx->state != ST_OFF)
+		irq_enabled = true;
+	mutex_unlock(&ctx->lock);
+
+	if (!irq_enabled)
+		return;
+
+	disable_irq(to_i2c_client(ctx->dev)->irq);
+
 	mutex_lock(&ctx->lock);
 
 	if (ctx->state == ST_OFF)
 		goto unlock;
 
-	disable_irq(to_i2c_client(ctx->dev)->irq);
 	tpi_writeb(ctx, TPI_DPD_REG, 0);
 	/* Turn on&off hpd feature for only QCT HDMI */
 	sii9234_hw_off(ctx);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

