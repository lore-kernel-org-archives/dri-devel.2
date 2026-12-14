Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804F5607DD94
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBdCDIRJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21E5810F3D1;
	Mon, 14 Dec 2026 09:08:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A7B010F3C8
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DB0FA452DC;
 Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EB931F0180B;
 Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797239278;
 bh=PMEtT1S6JyXlagXh1gSah1B9OdL8OyqiXIuiG4j+7hI=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=KBdCDIRJzndJCawaIJEATKcTKuuguPzjevGHMk2X3wEQbqoJGWANn2XkxE46SRwcx
 RT+KEy3ySHdmCunpwEGT4f90/rELeFqwJdr/GxW27hM8w1N2/HiNFI4V+e0AWd1tFN
 ObuD9BnAL/oWf6gl4+Yz44QpS8z6O/6u89yHp2xYSnwPnGh97i0iM+sBgY+JQp2ON6
 CriRyKgDgDXG3dKJ1JUnc5gvOc2EYktHEFXcManNUaFxqFbITMrSeauUFB3BVSZiW5
 LGEFP9dugxFk6tkg4HwZ3MB5GRUFTrO5xXRGBatTPi/UPrzAKk7KlSrLs5UKGIPGsO
 oN/hW4GqvqH/A==
Date: Mon, 14 Dec 2026 10:07:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: sashiko-bot@kernel.org
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/gud: initialize backlight pointer before it can be
 used
Message-ID: <20261214-fair-watchful-labrador-0a2cf5@quoll>
References: <20261212144413.3789915-1-yuanfuxie@stu.pku.edu.cn>
 <sashiko-outbox-265679@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <sashiko-outbox-265679@kernel.org>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 14:54:24 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/gud: unsynchronized concurrent writes and reads of
>   gconn->backlight
> --
>=20
> commit f233a94559aeff794c0fa5f3cf24409e768a0f06
> Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
>=20
> drm/gud: initialize backlight pointer before it can be used
>=20
> This commit assigns gconn->backlight in
> gud_connector_backlight_update_status() before queueing backlight_work so=
 the
> worker does not dereference a NULL gconn->backlight during registration.
>=20
> > diff --git a/drivers/gpu/drm/gud/gud_connector.c b/drivers/gpu/drm/gud/=
gud_connector.c
> > index ba607b66d2370..11e40f78f6afc 100644
> > --- a/drivers/gpu/drm/gud/gud_connector.c
> > +++ b/drivers/gpu/drm/gud/gud_connector.c
> > @@ -110,6 +110,8 @@ static int gud_connector_backlight_update_status(st=
ruct backlight_device *bd)
> >  	struct drm_connector *connector =3D bl_get_data(bd);
> >  	struct gud_connector *gconn =3D to_gud_connector(connector);
> >
> > +	gconn->backlight =3D bd;
> > +
> >  	/* The USB timeout is 5 seconds so use system_long_wq for worst case =
scenario */
> >  	queue_work(system_long_wq, &gconn->backlight_work);
> >
>=20
> [Severity: Medium]
> Does this unmarked store to gconn->backlight introduce data races with
> registration, the backlight worker, and unregister?
>=20
> CPU0                                CPU1
> gud_connector_backlight_register()
>   backlight_device_register()
>     ...
>                                     gud_connector_backlight_update_status=
()
>   gconn->backlight =3D bd;              gconn->backlight =3D bd;  <-- dat=
a race
>=20
> gud_connector_backlight_register() and gud_connector_early_unregister() h=
old
> connector->mutex, while gud_connector_backlight_update_status() holds
> bd->ops_lock and bd->update_lock, and
> gud_connector_backlight_update_status_work() holds none of those locks.
>=20
> During registration, a sysfs brightness write races on the NULL-to-bd
> transition.  In steady state, any overlapping brightness write also runs =
this
> store while the worker reads gconn->backlight->props.brightness or while
> gud_connector_early_unregister() reads gconn->backlight.
>=20
> Even though both writers store the same pointer, unmarked concurrent acce=
sses
> trigger KCSAN reports and violate LKMM and queue_work() handoff ordering,
> allowing compiler load or store tearing.
>=20
> Storing the requested brightness directly in struct gud_connector inside
> gud_connector_backlight_update_status() so the worker does not dereference
> gconn->backlight at all, or using WRITE_ONCE()/READ_ONCE() on
> gconn->backlight, would avoid the race.
>=20
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212144413.37=
89915-1-yuanfuxie@stu.pku.edu.cn?part=3D1
>=20
>=20

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vul=
ab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvi=
ous
mistakes, but clearly doing any homework before posting thousands of emails=
 is
too much to ask).

Best regards,
Krzysztof




