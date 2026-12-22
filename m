Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B9E606A33C
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=GfFAsR06
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AFA410F745;
	Tue, 22 Dec 2026 08:35:24 +0000 (UTC)
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net
 [13.75.44.102])
 by gabe.freedesktop.org (Postfix) with ESMTP id 16D5110E372
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
 Date:Message-ID:In-Reply-To:References:Content-Type:
 Content-Transfer-Encoding:MIME-Version; bh=SV1MCcFaXXpXewe2n6fQp
 khovH0iXCkHRiqb2EMXaJ8=; b=GfFAsR06eLX7+O0JrgpSN4timAyKB6RJFG9CK
 99/C1v4cCJNGwvXdH+gmgJMlj2gzyxIOUOsWQpw1XLoCIls/VwTZgRLnKLiiLsvt
 lWJwTgxvK9kJhKmOQwo4VDSsx6tnrBrcI2dBEuelYhaqzallzoFfGN8Fz+5juJwe
 siYdfE=
Received: from whu.edu.cn (unknown [10.1.14.8])
 by app2 (Coremail) with UTF8SMTP id Bw4BCgCnnRhzHiprNGqMAA--.38567S2;
 Tue, 22 Dec 2026 14:53:39 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
 by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S13;
 Tue, 22 Dec 2026 14:53:37 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] backlight: qcom-wled: use disable_irq_nosync() for OVP
 IRQ under wled->lock
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231622.288180.7827423530621477032@whu.edu.cn>
In-Reply-To: <179790943910.243262.4702627617872226981@whu.edu.cn>
References: <179790943910.243262.4702627617872226981@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: Bw4BCgCnnRhzHiprNGqMAA--.38567S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu. edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7uFyrAw48Kr1fWryfJw4Dtwb_yoW8Ww4xpa
 yft34rJ3yrXF109FyUAw4UXryUWw48ArWUAr4kJ3y7X3s8ZFn3WFn7ZanIvFyUJrn3X3sI
 9F98trs5ZF4UAFJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUkSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
 cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
 v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
 6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
 0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
 7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
 WUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8E
 rcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
 8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41l
 IxAIcVC0I7IYx2IY67AKxVW7JVWDJwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMI
 IF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvE
 x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUT5fHDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUJCGspRmUg6wABsu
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lee, Daniel, Jingoo, and Helge,

Please ignore and drop this v1 patch; I am withdrawing it after finding
two subtle races introduced by switching to disable_irq_nosync():

1. With disable_irq_nosync(), an in-flight wled_ovp_irq_handler() can
   still be running wled_auto_string_detection() when a disable/re-enable
   cycle (e.g. from wled_short_irq_handler()) schedules wled->ovp_work,
   which runs enable_irq(wled->ovp_irq) 10 ms later without wled->lock
   and can unmask the IRQF_ONESHOT line mid-detection.  (Taking
   wled->lock inside wled_ovp_work() would in turn deadlock against
   cancel_delayed_work_sync(&wled->ovp_work) under wled->lock.)
2. Guarding wled_auto_string_detection() with !wled->disabled_by_short
   && wled->brightness is not sufficient if wled_module_enable(wled,
   true) fails in wled_short_irq_handler() (leaving MOD_EN cleared while
   brightness is non-zero), and wled_ovp_irq_handler() reads
   WLED3_CTRL_REG_FAULT_STATUS outside wled->lock, so an in-flight
   handler can act on stale fault_sts during soft-start.

The underlying AB-BA deadlock in v7.4-rc4 remains real:
wled_update_status() and wled_short_irq_handler() hold wled->lock across
wled_module_enable(wled, false) -> disable_irq(wled->ovp_irq), while
wled_ovp_irq_handler() acquires wled->lock to run
wled_auto_string_detection().

Since reworking the OVP IRQ / ovp_work / short-recovery state machine
safely requires testing on Qualcomm WLED hardware that I do not have, I
am withdrawing the v1 patch and leaving the deadlock report for your
review.  Apologies for the premature v1 patch.

Best regards,
Keqin Zhang

