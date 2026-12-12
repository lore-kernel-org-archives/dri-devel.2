Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E19606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 14:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcHb0ROa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0746A10E073;
	Sat, 12 Dec 2026 14:54:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 062C710E073
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 14:54:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A8CD04347C;
 Sat, 12 Dec 2026 14:54:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76E691F00936;
 Sat, 12 Dec 2026 14:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797087264;
 bh=62R+FkddjgjUWqNUMZen+YkS9iqx9/q7Cz0fFdvNHkE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jcHb0ROa1fczKfbz9Z0YOatoaXsVTvx3HBHtdSaZPfTpcJI4U03EkbdmERU9D630Z
 aH3XiQoZ0K1slVH/X6CSiiaCqh71pjRkmkXZSCQ5akYHbS+mCqUY7dGpjkV2OKdcnl
 SFLHwrcOFptSVzSUPh60MWwBHWHx6bSZ9Un9kjr88R4/QiMt0pSgnMNl0iNivAwXBX
 CVwEH6JD/bPj7A89mCmTl3DFDKIDDvA76ilaY8r1BfJtIrRge3ayq6Vj9NLs5CsDl+
 3YvGc4YazZJqZ4mehOpZmLTxQcAVEp2lsif92z7WdJPkAMoL7K9i6pF5SvZbyqCZmY
 NoBRxf36W6aqg==
Message-ID: <sashiko-outbox-265679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/gud: initialize backlight pointer before it can be
 used
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261212144413.3789915-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212144413.3789915-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:54:24 +0000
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
- [Medium] drm/gud: unsynchronized concurrent writes and reads of
  gconn->backlight
--

commit f233a94559aeff794c0fa5f3cf24409e768a0f06
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

drm/gud: initialize backlight pointer before it can be used

This commit assigns gconn->backlight in
gud_connector_backlight_update_status() before queueing backlight_work so t=
he
worker does not dereference a NULL gconn->backlight during registration.

> diff --git a/drivers/gpu/drm/gud/gud_connector.c b/drivers/gpu/drm/gud/gu=
d_connector.c
> index ba607b66d2370..11e40f78f6afc 100644
> --- a/drivers/gpu/drm/gud/gud_connector.c
> +++ b/drivers/gpu/drm/gud/gud_connector.c
> @@ -110,6 +110,8 @@ static int gud_connector_backlight_update_status(stru=
ct backlight_device *bd)
>  	struct drm_connector *connector =3D bl_get_data(bd);
>  	struct gud_connector *gconn =3D to_gud_connector(connector);
> =20
> +	gconn->backlight =3D bd;
> +
>  	/* The USB timeout is 5 seconds so use system_long_wq for worst case sc=
enario */
>  	queue_work(system_long_wq, &gconn->backlight_work);
> =20

[Severity: Medium]
Does this unmarked store to gconn->backlight introduce data races with
registration, the backlight worker, and unregister?

CPU0                                CPU1
gud_connector_backlight_register()
  backlight_device_register()
    ...
                                    gud_connector_backlight_update_status()
  gconn->backlight =3D bd;              gconn->backlight =3D bd;  <-- data =
race

gud_connector_backlight_register() and gud_connector_early_unregister() hold
connector->mutex, while gud_connector_backlight_update_status() holds
bd->ops_lock and bd->update_lock, and
gud_connector_backlight_update_status_work() holds none of those locks.

During registration, a sysfs brightness write races on the NULL-to-bd
transition.  In steady state, any overlapping brightness write also runs th=
is
store while the worker reads gconn->backlight->props.brightness or while
gud_connector_early_unregister() reads gconn->backlight.

Even though both writers store the same pointer, unmarked concurrent access=
es
trigger KCSAN reports and violate LKMM and queue_work() handoff ordering,
allowing compiler load or store tearing.

Storing the requested brightness directly in struct gud_connector inside
gud_connector_backlight_update_status() so the worker does not dereference
gconn->backlight at all, or using WRITE_ONCE()/READ_ONCE() on
gconn->backlight, would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212144413.3789=
915-1-yuanfuxie@stu.pku.edu.cn?part=3D1
