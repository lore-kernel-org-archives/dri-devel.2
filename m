Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C60A606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrIReUEd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA03110F2F7;
	Fri, 18 Dec 2026 23:27:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF7C2113B93
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:27:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 543466132F;
 Fri, 18 Dec 2026 23:27:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8251F000D9;
 Fri, 18 Dec 2026 23:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636427;
 bh=S2jqQqjXuVWUGxcvNZYeDbe/2HXv/qrssiMWmxwDW98=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HrIReUEdWnO8dHjyC3byaBO/2Mhy5OJK8HjPGzVS5fsEuY4Ylu1/D/ZLc9JkNZsMc
 GmvH8eEDKjDGGfzgd0JQKJWlHhzQUAFqRgqIDCVCxulrvBZO4VoOr3WWWl3Hdnc9p2
 WF75Sk4o8FdtoaQpCj4jisqFA+sBHr2sGe/M5YTIeZcHDcb2d1hKY5B7WCxWlHhvKI
 ju/njhtJSxM5vl1+HEUmXh7yVu2bbOKDy8F10lML+64bM0O0CB4kwC6B2g/Sjay3Ot
 1GJ1ThmzhLbck16xsXHQgr6hTtmrcO80mBkdzg6FthbxxVg5T7KYS79FkEvOCW4X9k
 hBSx3iVEN0yDA==
Message-ID: <sashiko-outbox-278782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 05/70] regulator: core: drop the supply event
 forwarding when registration fails
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-5-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-5-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:27:06 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] regulator: NULL deref in
  unregister_regulator_event_forwarding() on wash path
- [Medium] regulator: unlocked event forwarding teardown races with
  supply resolution
--

commit ae18b79d5b2cad48240b97928fc958ba54433458
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

regulator: core: drop the supply event forwarding when registration fails

This commit adds a call to unregister_regulator_event_forwarding() in
the wash error path of regulator_register() before putting rdev->supply.

> diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
> index 8b734c2d9c84e..d65b75c48006c 100644
> --- a/drivers/regulator/core.c
> +++ b/drivers/regulator/core.c
> @@ -6392,6 +6392,7 @@ regulator_register(struct device *dev,
>  	regulator_remove_coupling(rdev);
>  	mutex_unlock(&regulator_list_mutex);
>  wash:
> +	unregister_regulator_event_forwarding(rdev);
>  	regulator_put(rdev->supply);
>  	kfree(rdev->coupling_desc.coupled_rdevs);
>  	mutex_lock(&regulator_list_mutex);

[Severity: High]
Can unregister_regulator_event_forwarding() dereference a NULL
rdev->supply here?

After regulator_resolve_supply() registers rdev->supply_fwd_nb,
set_machine_constraints() may fail to enable rdev->supply for an
always-on or boot-on regulator:

drivers/regulator/core.c:set_machine_constraints() {
	...
	if (ret < 0) {
		_regulator_put(rdev->supply);
		rdev->supply =3D NULL;
		return ret;
	}
	...
}

Because rdev->supply is cleared without unregistering event forwarding,
rdev->supply_fwd_nb.notifier_call remains non-NULL when
regulator_register() unwinds to wash:.
unregister_regulator_event_forwarding() only checks notifier_call and
passes NULL rdev->supply to regulator_unregister_notifier(), which
dereferences regulator->rdev.

Calling unregister_regulator_event_forwarding() before putting
rdev->supply in set_machine_constraints() would avoid both the NULL
pointer dereference and the dangling notifier on the supply chain.

[Severity: Medium]
Can unregister_regulator_event_forwarding() at wash: race with a
concurrent regulator_resolve_supply()?

Once set_consumer_device_supply() or device_add(&rdev->dev) publishes
rdev, another thread can take a device reference via
regulator_dev_lookup() and call regulator_resolve_supply(rdev).  If a
later step such as device_add(&rdev->bdev) fails, wash: tears down event
forwarding and puts rdev->supply without holding rdev->mutex or clearing
rdev->supply:

CPU0                            CPU1
regulator_register()            regulator_resolve_supply()
  ...                             regulator_lock_two(rdev, r, ...)
  device_add(&rdev->bdev) fails   set_supply(rdev, r)
  wash:                           register_regulator_event_forwarding()
                                    supply_fwd_nb.notifier_call =3D ...
    unregister_regulator_event_
      forwarding(rdev)
    regulator_put(rdev->supply)
                                    regulator_register_notifier(...)
                                      <-- use-after-free of rdev->supply

CPU0 sees the non-NULL notifier_call, clears it, and frees rdev->supply
before CPU1 registers the notifier, leading to a use-after-free of
rdev->supply and a dangling supply_fwd_nb on the supply notifier chain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D5
