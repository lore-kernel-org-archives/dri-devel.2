Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA0E606A6A8
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fT4QMJ6p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 772CE112490;
	Wed,  9 Dec 2026 16:50:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F20381124B4
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:50:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B6D60418CF;
 Wed,  9 Dec 2026 16:50:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C351F00936;
 Wed,  9 Dec 2026 16:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796835019;
 bh=L/SNSeIBM9HCF+JLiiOnGKjNetaGUnAvHxjH+nrXSnI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fT4QMJ6pgCdJFPVEZqGKW0Db5ux9/jTLaAI6lfuiAKFXe7GMYHHVRqcc4h1Qj+pN4
 JErO+5a2v3pz1x/JbVUC88Q5yvC2U8JQIlPdl3EZWi7gq0X1OG3tx6DAO9PONqnmb7
 S7+36ES5/ix7jP4jzFqjdiwZnUErXVg8o9B5FZtfzUKMad67xsqzVYpExUUOVp6u5n
 7F/1fA+CliSmlxRow+2Cm19CA1CVnPOYdmKYpFiSyMIN1B8eJ79XkAFcwEVfjJx4Cw
 nq0vuhAtvLYPIkGc+IYZSIC1Kot7dUdAU0MD+mNkCCNjhjkBI9bj446uATeh+/dF6P
 +E67YZYnCMhzw==
Message-ID: <sashiko-outbox-259189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 17/17] drm/panthor: Reset partitions before starting
 arbitration
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-18-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-18-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:50:19 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/panthor: adev->pc[i] left set when
  partition_ensure_reset() fails
- [Low] drm/panthor: partition_ensure_reset() polls strictly for
  WINDOW_OPEN
--

commit b0e0e147c67139493c0bb28fe6779adcc985338f
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Reset partitions before starting arbitration

This commit masks partition interrupts during initialization and adds
partition_ensure_reset() to bring each partition back to PART_STATE_RESET
before enabling interrupts.

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_partition_contro=
l.c b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
> index 3b472403f49d1..2c0f8dc0b3bfb 100644
> --- a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c

[ ... ]

> @@ -368,6 +369,54 @@ void panthor_partition_control_term(struct panthor_a=
rbitration *adev)
>  	}
>  }
> =20
> +static int partition_ensure_reset(struct panthor_partition_control *pc)
> +{
> +	int ret =3D 0;
> +	int count =3D 0;
> +
> +again:
> +	if ((count >=3D PART_ENSURE_RESET_RETRY_COUNT) &&
> +	    (partition_state_get(pc) !=3D PART_STATE_RESET))
> +		return -ETIMEDOUT;
> +
> +	count++;
> +
> +	switch (partition_state_get(pc)) {
> +	case PART_STATE_RESET:
> +		/* clear any remnants of this operation */
> +		gpu_write(pc->iomem, AM_PART_IRQ_CLEAR, PART_CONTROL_IRQ_MASK);
> +		pc->closing =3D false;
> +		pc->last_cmd.aw_id =3D AW_UNASSIGNED;
> +		pc->last_cmd.cmd =3D 0;
> +		return 0;
> +	case PART_STATE_WINDOW_OPENING:
> +		ret =3D partition_state_wait(pc, PART_STATE_WINDOW_OPEN);
> +		fallthrough;

[Severity: Low]
Can this stall probe for the full 5-second timeout if hardware advances past
PART_STATE_WINDOW_OPEN before partition_state_wait() observes it?

partition_state_wait() polls for strict equality up to
PART_STATE_TRANSITION_TIMEOUT_US.  If preemption or poll sleep happens while
an autonomous reset moves the partition on to PART_STATE_WINDOW_CLOSED or
PART_STATE_RESET, the wait times out before falling through.

Polling until the state leaves PART_STATE_WINDOW_OPENING and jumping to aga=
in
would avoid that stall.

[ ... ]

> @@ -429,6 +479,10 @@ static int partition_control_init(struct panthor_arb=
itration *adev, int i)
> =20
>  	adev->pc[i] =3D pc;
> =20
> +	ret =3D partition_ensure_reset(pc);
> +	if (ret)
> +		return ret;
> +
>  	partition_irq_resume(pc);
> =20
>  	return 0;

[Severity: Medium]
Should adev->pc[i] only be assigned after partition_ensure_reset() succeeds?

When partition_ensure_reset() fails, panthor_arbitration_probe() unwinds via
panthor_partition_control_term() while runtime PM is still active.  With
adev->pc[i] already set, panthor_partition_control_term() runs window_close=
()
and partition_state_wait() under WARN_ON() on the unrecovered partition.

That triggers a WARN_ON() splat and, if the partition is stuck in
PART_STATE_WINDOW_OPEN, adds another 5-second timeout to probe teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D17
