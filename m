Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB47606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSMAg61P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61DD610EC55;
	Wed,  9 Dec 2026 18:43:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CF5610EC55
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 18:43:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9384640F7E;
 Wed,  9 Dec 2026 18:43:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4509C1F0092B;
 Wed,  9 Dec 2026 18:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796841792;
 bh=kMokm/yLXbgPl9dFCkDwoDhxfzcbYO738oOOEvkffRU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oSMAg61P3jPhNmcJamKOzRw9cnsWnI0Y8hGQXGAZTPzMO8QUgC+1K4HwT+Q0AX2OJ
 eeTXF7XhMCYkTnPX0/OZ4peWIpHIKNUYoJhB4gIN8eqjHhVTyZcjVlanX7kbkjhX6f
 XPZs2PeiT4AZL7rWTchPGAfQcMPCLPy7wieLoZUCunyXcKJnJVhq8kZZiavmnE47vd
 jXmQJkGVKRMJmwNkJmUIyI+TNxzkJvk6/J4JrhW6zya0cLgPxDKLyIVGoxMCHftSSM
 ePB7pXy2jS/LtVlA0NCQ635LZ/92UWCZLQkBX+KBjur21Pztpun6DRLU+R9eLQvgt3
 cwzwqZQaalkyw==
Message-ID: <sashiko-outbox-259376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/12] drm/tidss: Add support for AM62P display
 subsystem
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-beagley-ai-display-v6-10-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
 <20261209-beagley-ai-display-v6-10-191e4892223a@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:43:11 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/tidss: UAF and ordering race on drvdata in tidss_remove()
  vs tidss_bind()
- [Medium] drm/tidss: unlocked tidss->irq_mask update in
  tidss_irq_install()
- [Low] drm/tidss: data race on global dispc_common_regmap across dual
  DSS instances
--

commit 9b5aa58f00e0b9454949dfc6639d8c0b6f6497ec
Author: Swamil Jain <s-jain1@ti.com>

drm/tidss: Add support for AM62P display subsystem

This commit adds the "ti,am62p-dss" compatible string to tidss_of_table[],
reusing dispc_am625_feats to enable the dual DSS instances on TI AM62P.

> diff --git a/drivers/gpu/drm/tidss/tidss_drv.c b/drivers/gpu/drm/tidss/ti=
dss_drv.c
> index 01e9ed91e0f71..c94b89ea68181 100644
> --- a/drivers/gpu/drm/tidss/tidss_drv.c
> +++ b/drivers/gpu/drm/tidss/tidss_drv.c
> @@ -321,6 +321,7 @@ static const struct of_device_id tidss_of_table[] =3D=
 {
>  	{ .compatible =3D "ti,am625-dss", .data =3D &dispc_am625_feats, },
>  	{ .compatible =3D "ti,am62a7-dss", .data =3D &dispc_am625_feats, },
>  	{ .compatible =3D "ti,am62l-dss", .data =3D &dispc_am62l_feats, },
> +	{ .compatible =3D "ti,am62p-dss", .data =3D &dispc_am625_feats, },
>  	{ .compatible =3D "ti,am65x-dss", .data =3D &dispc_am65x_feats, },
>  	{ .compatible =3D "ti,j721e-dss", .data =3D &dispc_j721e_feats, },
>  	{ }

[Severity: Medium]
Can tidss_remove() dereference a freed tidss_device when it races with a
deferred component bind?

On OLDI-enabled DSS instances, tidss_oldi_probe() calls component_add() ->
tidss_master_bind() -> tidss_bind(dev, true) under component_mutex without
holding device_lock(tidss_dev).  Concurrently, tidss_exit() unregisters
tidss_platform_driver before tidss_oldi_driver, running tidss_remove()
without component_mutex:

CPU0 (deferred OLDI probe)        CPU1 (rmmod tidss)
tidss_oldi_probe()
  component_add()
    ...
    tidss_bind(dev, true)
      devm_drm_dev_alloc()
      tidss->has_oldi_components =3D true
      platform_set_drvdata(..., tidss)
                                  tidss_remove()
                                    tidss =3D dev_get_drvdata(dev)
      tidss_modeset_init() fails
      platform_set_drvdata(..., NULL)
    devres_release_group()
      /* frees tidss */
                                    if (tidss &&
                                        !tidss->has_oldi_components)
                                      <-- use-after-free

When tidss_bind() fails (for example with -EPROBE_DEFER),
try_to_bring_up_aggregate_device() releases the component devres group and
frees tidss while tidss_remove() still holds the drvdata pointer.

There is also no release/acquire ordering between setting
tidss->has_oldi_components and platform_set_drvdata(), so on ARM64
tidss_remove() can see a non-NULL tidss with has_oldi_components still
false and call tidss_unbind() concurrently with tidss_bind().

[Severity: Medium]
Can tidss_irq_install() race with tidss_irq_resume() over tidss->irq_mask?

In tidss_bind(dev, true), pm_runtime_enable() runs before
tidss_irq_install() without holding device_lock(dev).  A concurrent write
of "on" to the device's power/control sysfs attribute can invoke
tidss_pm_runtime_resume() -> tidss_irq_resume() while tidss_irq_install()
is populating tidss->irq_mask:

CPU0 (component bind)         CPU1 (sysfs power/control)
tidss_bind(dev, true)
  pm_runtime_enable(dev)
  ...
  tidss_irq_install()
    tidss->irq_mask =3D 0
                              control_store()
                                pm_runtime_forbid()
                                  ...
                                  tidss_irq_resume()
                                    lock(&tidss->irq_lock)
                                    tidss_irq_update()  <-- data race
                                    unlock(&tidss->irq_lock)
    tidss->irq_mask |=3D ...

tidss_irq_install() updates tidss->irq_mask without holding tidss->irq_lock
and never calls tidss_irq_update(), so the DISPC hardware can be left with
a zero or partial IRQ enable mask while pm_runtime_forbid() keeps the
device resumed.

[Severity: Low]
Does enabling two DSS instances on AM62P introduce a data race on the
global dispc_common_regmap pointer?

AM62P is the first tidss SoC with two concurrent DSS instances (dss0 and
dss1).  dispc_init() writes the file-scope dispc_common_regmap without
synchronization while an already-bound sibling instance reads it via REG()
on every common-register access:

CPU0 (dss0 active)                CPU1 (dss1 probe)
<hardirq>
tidss_irq_handler()
  ...
  dispc_k3_clear_irqstatus()
    dispc_read(..., DISPC_IRQSTATUS)
                                  dispc_init()
                                    dispc_common_regmap =3D ...
      -> REG() reads dispc_common_regmap  <-- data race

Both AM62P instances write the same tidss_am65x_common_regs pointer, so
register offsets are not corrupted, but the concurrent unmarked read and
write is a data race under strict KCSAN and breaks multi-instance
isolation.  Indexing dispc->feat->common_regs directly from
struct dispc_device would eliminate the shared global.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-beagley-ai=
-display-v6-0-191e4892223a@ideasonboard.com?part=3D10
