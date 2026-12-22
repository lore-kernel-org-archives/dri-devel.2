Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001CC606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYwnkXs6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6040810E089;
	Tue, 22 Dec 2026 03:36:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98D3210E089
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 03:36:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5CBC944639;
 Tue, 22 Dec 2026 03:36:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 318971F000DC;
 Tue, 22 Dec 2026 03:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797910606;
 bh=DTiAFkZrDfCftCcyAl3Waps2B/tnd93zBwiBeH2j4fU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OYwnkXs6IF3KOhlINIfspt2xVtDnHYS6YCZYbV29tfXsAiruKZyfJI+xIPn4P9MA3
 xIWV1la6Bu5a8LYj68R6Jv3Qv1R0B3fWn8VfVX0Z2NadBufvedITjsTSUGlgOowoqA
 UW3m+c3MqYJfOpC3FzkunfGhVl45GNhte9Dq1jhyaMWs/R5o9EOtvmmUHdB7vGFqhw
 WzIsHXvBkgYzRAQ8ZE1Q9ytzRVFWHvehpNs5ikawRLZGQSEIB+fwOtAD291JtIZxJD
 XTizjLGK8sZd10AenqeSV0J0WX9bQ2hMBi8A2RNuGtw4NZsbe3wIyKOH8XbfXvLPLn
 7dRpWgfgosT3Q==
Message-ID: <sashiko-outbox-283707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] backlight: qcom-wled: use disable_irq_nosync() for OVP
 IRQ under wled->lock
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <179790943910.243262.4702627617872226981@whu.edu.cn>
References: <179790943910.243262.4702627617872226981@whu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 03:36:44 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] backlight: qcom-wled: incomplete OVP guard and stale
  fault_sts after nosync
- [Medium] backlight: qcom-wled: wled_ovp_work() unmasks ONESHOT IRQ
  during OVP handler
--

commit cd044125b6a6b356e30b6748f73c50bcb2a56ff2
Author: Keqin Zhang <2024302183046@whu.edu.cn>

backlight: qcom-wled: use disable_irq_nosync() for OVP IRQ under wled->lock

This commit replaces disable_irq() with disable_irq_nosync() in
wled_module_enable() to avoid deadlocking against wled_ovp_irq_handler()
on wled->lock, and guards wled_auto_string_detection() under wled->lock
with !wled->disabled_by_short && wled->brightness.

> diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backligh=
t/qcom-wled.c
> index a95eb67366429..b404de9787d0a 100644
> --- a/drivers/video/backlight/qcom-wled.c
> +++ b/drivers/video/backlight/qcom-wled.c
> @@ -366,7 +366,7 @@ static int wled_module_enable(struct wled *wled, int =
val)
>  			schedule_delayed_work(&wled->ovp_work, HZ / 100);
>  		} else {
>  			if (!cancel_delayed_work_sync(&wled->ovp_work))
> -				disable_irq(wled->ovp_irq);
> +				disable_irq_nosync(wled->ovp_irq);
>  		}
>  	}

[Severity: Medium]
Can switching to disable_irq_nosync() let wled_ovp_work() unmask
wled->ovp_irq while an earlier wled_ovp_irq_handler() is still running?

With disable_irq_nosync(), a disable/re-enable cycle (such as short
recovery) schedules wled->ovp_work for 10 ms while an in-flight
wled_ovp_irq_handler() is active.  During the 40-80 ms probing loop in
wled_auto_string_detection(), wled_ovp_work() runs without wled->lock:

CPU0                              CPU1
wled_ovp_irq_handler()            wled_short_irq_handler()
  mutex_lock(&wled->lock)           mutex_lock(&wled->lock)
    (blocks)                        wled_module_enable(wled, false)
                                      disable_irq_nosync(wled->ovp_irq)
                                    msleep(WLED_SHORT_DLY_MS)
                                    wled_module_enable(wled, true)
                                      schedule_delayed_work(&wled->ovp_work)
                                    mutex_unlock(&wled->lock)
  wled_auto_string_detection()
    usleep_range(...)
                                  wled_ovp_work()  /* 10 ms later */
                                    enable_irq(wled->ovp_irq)
                                      <-- unmasks ONESHOT IRQ mid-detection

enable_irq() unconditionally unmasks the IRQ line without checking
desc->threads_oneshot, breaking IRQF_ONESHOT serialization and letting
synthetic OVP faults induced during string probing immediately re-queue
wled_ovp_irq_handler().

Also, if wled_auto_string_detection() finds no valid sinks and sets
wled->disabled_by_short =3D true, it neither cancels wled->ovp_work nor
disables wled->ovp_irq, leaving the IRQ enabled because later
wled_module_enable(wled, false) calls return -ENXIO.

> @@ -916,11 +916,11 @@ static irqreturn_t wled_ovp_irq_handler(int irq, vo=
id *_wled)
>  			int_sts, fault_sts);
> =20
>  	if (fault_sts & WLED3_CTRL_REG_OVP_FAULT_BIT) {
> -		if (wled->wled_auto_detection_required(wled)) {
> -			mutex_lock(&wled->lock);
> +		mutex_lock(&wled->lock);
> +		if (!wled->disabled_by_short && wled->brightness &&
> +		    wled->wled_auto_detection_required(wled))
>  			wled_auto_string_detection(wled);
> -			mutex_unlock(&wled->lock);
> -		}
> +		mutex_unlock(&wled->lock);
>  	}
> =20
>  	return IRQ_HANDLED;

[Severity: Medium]
Is checking !wled->disabled_by_short && wled->brightness sufficient to
guard wled_auto_string_detection() after disable_irq_nosync()?

In wled_short_irq_handler(), if wled_module_enable(wled, true) fails
after disabling the module, wled->lock is released with
WLED3_CTRL_REG_MOD_EN cleared while wled->brightness is still non-zero
and wled->disabled_by_short is still false.

An in-flight wled_ovp_irq_handler() then passes this guard, runs
wled_auto_string_detection(), and writes WLED3_CTRL_REG_MOD_EN back to
enabled.

Also, wled_ovp_irq_handler() reads WLED3_CTRL_REG_FAULT_STATUS outside
wled->lock.  After a disable/re-enable cycle, it can run
wled_auto_string_detection() on stale fault_sts during the 10 ms
soft-start window, risking misdiagnosis or disabled_by_short lockout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179790943910.243262=
.4702627617872226981@whu.edu.cn?part=3D1
