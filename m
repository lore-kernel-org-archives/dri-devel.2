Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA0A606A337
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Czibi3W4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDB8C10F6E6;
	Tue, 22 Dec 2026 08:35:22 +0000 (UTC)
X-Greylist: delayed 38660 seconds by postgrey-1.36 at gabe;
 Tue, 22 Dec 2026 03:17:25 UTC
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net
 [13.75.44.102])
 by gabe.freedesktop.org (Postfix) with ESMTP id A2B1210E232
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 03:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
 Date:Message-ID:Content-Type:Content-Transfer-Encoding:
 MIME-Version; bh=guI7kIhqOWa2KW131Izi4Acu5K8RB9c+LUs9RyQ91oE=;
 b=Czibi3W45J5MNNIpserJVyAm0MP6/QT3uCcQR/dZdz1+dvz/yMI31IwAiQONlI
 cvwuChnjzWDldaTu9LEehIyctwn5c4kIYg+eIRTYLRsrNNU9Kv50H10mk+hYBeZK
 KgaYjhm5rgDBlezhJmPQKVGc3Vg/AASeDaroeOoTQYLKg=
Received: from whu.edu.cn (unknown [10.1.14.8])
 by app1 (Coremail) with UTF8SMTP id Bg4BCgA35BvC6ylr2NS_AA--.14172S2;
 Tue, 22 Dec 2026 11:17:22 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
 by mtasvr (Coremail) with SMTP id _____wDXkt2_6ylrwiIdAQ--.53121S2;
 Tue, 22 Dec 2026 11:17:20 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] backlight: qcom-wled: use disable_irq_nosync() for OVP IRQ
 under wled->lock
Date: Tue, 22 Dec 2026 11:17:19 +0800
Message-ID: <179790943910.243262.4702627617872226981@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: Bg4BCgA35BvC6ylr2NS_AA--.14172S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu. edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGFykJw4xJFyDtr18uw47CFg_yoW5XrW8pa
 yay34Yy3yFqr1v93W8AF1UZryru3y8GrW7GryxJa47Zwn8ZFn3WF1xZa4S9FWUJrykJ39I
 9FyDZF4ruF48uw7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUkab7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
 cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
 v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
 6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
 0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
 7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
 WUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8E
 rcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
 8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41l
 IxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIx
 AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4UJVWxJr1lIxAIcVC2
 z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07U83ktUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcJCGspRzUVwAAAsh
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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

wled_module_enable() is called with wled->lock held from both
wled_update_status() and wled_short_irq_handler().  When disabling the
WLED module, if ovp_work is not pending, wled_module_enable() calls
disable_irq(wled->ovp_irq) while still holding wled->lock.

Meanwhile, the threaded interrupt handler wled_ovp_irq_handler()
acquires wled->lock before running wled_auto_string_detection().  If an
OVP interrupt is in flight when wled_module_enable(wled, false) calls
disable_irq(), disable_irq() waits for wled_ovp_irq_handler() to finish
while wled_ovp_irq_handler() blocks on wled->lock, causing a deadlock.

Use disable_irq_nosync() in wled_module_enable() instead, and guard
wled_auto_string_detection() in wled_ovp_irq_handler() under wled->lock
against !wled->disabled_by_short and wled->brightness so an already
in-flight OVP handler will not re-enable the module after it has been
disabled.

Fixes: 8663c188beea ("backlight: qcom-wled: Add auto string detection logic")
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

 drivers/video/backlight/qcom-wled.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index a95eb6736642..b404de9787d0 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -366,7 +366,7 @@ static int wled_module_enable(struct wled *wled, int val)
 			schedule_delayed_work(&wled->ovp_work, HZ / 100);
 		} else {
 			if (!cancel_delayed_work_sync(&wled->ovp_work))
-				disable_irq(wled->ovp_irq);
+				disable_irq_nosync(wled->ovp_irq);
 		}
 	}
 
@@ -916,11 +916,11 @@ static irqreturn_t wled_ovp_irq_handler(int irq, void *_wled)
 			int_sts, fault_sts);
 
 	if (fault_sts & WLED3_CTRL_REG_OVP_FAULT_BIT) {
-		if (wled->wled_auto_detection_required(wled)) {
-			mutex_lock(&wled->lock);
+		mutex_lock(&wled->lock);
+		if (!wled->disabled_by_short && wled->brightness &&
+		    wled->wled_auto_detection_required(wled))
 			wled_auto_string_detection(wled);
-			mutex_unlock(&wled->lock);
-		}
+		mutex_unlock(&wled->lock);
 	}
 
 	return IRQ_HANDLED;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

