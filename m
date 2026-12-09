Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF31B606A68B
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfFsp3V6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40F21112467;
	Wed,  9 Dec 2026 16:30:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C8F8112467
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:30:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CC4E542D96;
 Wed,  9 Dec 2026 16:30:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AD7C1F0092B;
 Wed,  9 Dec 2026 16:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796833810;
 bh=j8/bHWV/ZVIMNoul+qedqfzh/rs8Vqyon4V1sCByHl4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nfFsp3V6IV1PpYLMoOfeYKSFw1L9qpBc8QdeIVRZd6d7tFWk3a2wvba44ShFlFr0i
 +IckDiTBhOS5OQaNdhsa0rWdqIGgKTJ9LT3LSnAh9MXDlvLQka2gcmj66bbeQJ++fE
 zOg5aaLY54mGpqt+asUkkZfD5xpM1ZLPuy3LYPTMcRD/EagmNH0rHhbHaB0CMyQFbI
 KmBchAjj51BwTQ9vLsKSggzGYw1j/pqt+qqqj765vclORTu88Bkw8aeXp0OYO2m6He
 hYw+huKj/C3z+tQ1wKadF7IQ6rGe/uOVlP557FcMccPjNJ0s8bmEYqV7BW1BEjB0RQ
 UCCd2iE+pNrbw==
Message-ID: <sashiko-outbox-259161@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/17] drm/panthor: Add AM message helpers
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-5-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-5-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:30:10 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panthor: panthor_am_msg_send() skips draining FIFO when
  HW slot is idle
--

commit 4dd0a76da86dad760660d495f367c682e39a35cb
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Add AM message helpers

This commit adds a header with register definitions, version
negotiation, and FIFO-backed sending helpers for the AM_MESSAGE
registers on v15 GPUs.

> diff --git a/drivers/gpu/drm/panthor/panthor_am_msg.h b/drivers/gpu/drm/p=
anthor/panthor_am_msg.h
> new file mode 100644
> index 0000000000000..bc828e254517c
> --- /dev/null
> +++ b/drivers/gpu/drm/panthor/panthor_am_msg.h
> @@ -0,0 +1,182 @@

[ ... ]

> +static inline int panthor_am_msg_send(struct panthor_am_msg *msg, u64 me=
ssage)
> +{
> +	guard(spinlock_irqsave)(&msg->lock);
> +
> +	/*
> +	 * If there already is a pending message in the FIFO or the outgoing
> +	 * message is still not read by the receipient, add to the FIFO.
> +	 */
> +	if (!kfifo_is_empty(&msg->send_fifo) || panthor_am_msg_pending(msg)) {
> +		if (!kfifo_put(&msg->send_fifo, message))
> +			return -ENOSPC;
> +
> +		/*
> +		 * return -EBUSY to indicate to the caller to schedule work to
> +		 * retry sending messages in the FIFO.
> +		 */
> +		return -EBUSY;
> +	}

[Severity: Medium]
Can this leave the outgoing message register idle and drop messages with
-ENOSPC while send_fifo is non-empty?

Because the condition short-circuits on !kfifo_is_empty(&msg->send_fifo),
panthor_am_msg_pending(msg) is never checked once anything is queued.  If t=
he
recipient drains the hardware slot before retry work runs, later sends still
pile into the 4-entry send_fifo instead of dispatching the oldest entry.

In commit "drm/panthor: Add AM_RESOURCE_GROUP support", rg_send_msg() calls
mod_delayed_work() on every -EBUSY, deferring retry work on each send.  Five
messages arriving faster than the retry delay fill send_fifo and drop a
message with -ENOSPC, stalling handshakes or GPU transitions until timeout.

When send_fifo is non-empty and !panthor_am_msg_pending(msg), popping one
entry to panthor_am_msg_write() before kfifo_put() preserves FIFO order and
avoids spurious -ENOSPC drops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D4
