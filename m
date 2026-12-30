Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBAF606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 02:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4ljUXz6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B13310E4F8;
	Wed, 30 Dec 2026 02:04:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C92C10E4F8
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 02:04:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1F6FF605DF;
 Wed, 30 Dec 2026 02:04:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7AD61F000D9;
 Wed, 30 Dec 2026 02:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798596267;
 bh=afICFJClgrGrgZjoX4BwozzDGI9S2TzytLE4D8d2wDQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=L4ljUXz6rMX8fpDqavFuG3hDk9fWIgqhDPhMD5ce3hzINKNetUJdDT7MH2puHXb9V
 MWVaHgTog19BYDU9L/SOmIs28KQwtDvK1W/OO6ShbHxXSrPdceWsIj+aK59L6bX36w
 t22wvXWdHIlSDRQIyaJKe8xQg07kTZ2w2FGs7akpyThxGrTNIAV3hXn3Pqbt26SKDW
 ygO11v6yshauncU8mrO4vjYKNNZSrvsgejbBuXiVclk20pmdnjdqxVVX0zHBJNVHBH
 3/k4fA7xOCD1f8jrHjINJS34/rSSfa+OCGCrjxC3FwAHO3hmXjbXhy7cXCPnvJT2O7
 S/bnJpOysmNxA==
Message-ID: <sashiko-outbox-292247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fbcon: Keep the cursor blinking when the console lock
 is busy
To: "Leonard Widler" <leow149@lucidmail.xyz>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230015453.2106011-1-leow149@lucidmail.xyz>
References: <20261230015453.2106011-1-leow149@lucidmail.xyz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 02:04:27 +0000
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
- [Medium] fbcon: unlocked requeue in fb_flashcursor() races with
  fbcon_del_cursor_work()
- [Low] fbcon: data race reading par->cur_blink_jiffies in
  fb_flashcursor()
--

commit b3dc76cbfa315654e91ec1c4a08e046efd4aa3ef
Author: Leonard Widler <leow149@lucidmail.xyz>

fbcon: Keep the cursor blinking when the console lock is busy

This commit requeues par->cursor_work in fb_flashcursor() when
console_trylock() fails so that cursor blinking does not stop after
console lock contention.

> diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/=
fbcon.c
> index 6013b84224e4d..741ac49333049 100644
> --- a/drivers/video/fbdev/core/fbcon.c
> +++ b/drivers/video/fbdev/core/fbcon.c
> @@ -404,8 +404,15 @@ static void fb_flashcursor(struct work_struct *work)
>  	/* instead we just fail to flash the cursor if we can't get
>  	 * the lock instead of blocking fbcon deinit */
>  	ret =3D console_trylock();
> -	if (ret =3D=3D 0)
> +	if (ret =3D=3D 0) {
> +		/*
> +		 * Try again at the next blink. If the blinking was stopped
> +		 * meanwhile, that run sees cursor_blink_on and ends it.
> +		 */
> +		queue_delayed_work(system_power_efficient_wq, &par->cursor_work,
> +				   par->cur_blink_jiffies);
>  		return;
> +	}

[Severity: Medium]
Can this unlocked queue_delayed_work() race with fbcon_del_cursor_work()
and leave par->cursor_work pending after blinking is stopped?

fbcon_del_cursor_work() uses non-synchronous cancel_delayed_work() and
relies on console_lock to prevent a running fb_flashcursor() from
re-arming the work:

CPU0                              CPU1
cursor_blink_store()              fb_flashcursor()
  console_lock()
  fbcon_del_cursor_work()
    par->cursor_blink_on =3D false
    cancel_delayed_work(...)
                                    console_trylock() =3D=3D 0
                                    queue_delayed_work(...)  <-- re-armed
  console_unlock()

Because cursor_blink_show() checks delayed_work_pending(&par->cursor_work)
instead of par->cursor_blink_on, reading cursor_blink in sysfs returns 1
until that work fires and takes console_lock (up to 65.5 seconds if
vc_cur_blink_ms is set to USHRT_MAX).

If fbcon_add_cursor_work() is called again with a shorter interval while
that work is pending, queue_delayed_work() is a no-op and keeps the stale
delay.  This also causes a spurious wakeup after blanking and contradicts
the serialization comments in fb_flashcursor() and fbcon_del_cursor_work().

[Severity: Low]
Is this plain read of par->cur_blink_jiffies a data race?

This branch runs while another CPU holds console_lock, which is the lock
protecting plain writes to par->cur_blink_jiffies in fbcon_cursor() and
fbcon_init().  Without READ_ONCE()/WRITE_ONCE(), concurrent updates during
console output trigger an unmarked data race under KCSAN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230015453.2106=
011-1-leow149@lucidmail.xyz?part=3D1
