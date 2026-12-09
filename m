Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990EE606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9pQuXby
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2DE510E18F;
	Wed,  9 Dec 2026 18:19:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B16710E1CA
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 18:19:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6408360DB6;
 Wed,  9 Dec 2026 18:19:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2B0F1F00A06;
 Wed,  9 Dec 2026 18:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796840361;
 bh=fyBnQ3YDHfdcuhunTMJrQKlpQXKI3nLQIQeEAdeJy48=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=M9pQuXby8oYlEMSXUPghGVKU/jxTpBvNY4bO6llAzAzP3cDRF7zbFYFU5xF/A/3Ux
 T0Juv8qgNXoOPBpK12zV9NZ39A87Vou7JfBAm9qj/W5kTf9EniwJ//n5ILWacl4F9p
 i/HAl+RWn48dicUnKfCv1TIaTGKzXLFtwn409iww5zIEIjIveQ6DeBpuMiIq6pO6lx
 DBYMtWATpq+a8xbeb0ynWMy47M0iMHOoJN3HCipOCSRgc7XwkUnhCsBEX9mBJnVyW9
 BBACjzPV1lWWokER2Tm9+/ovv6VQUhXj88kukcBg2G1I2NGC5iozzD/sJrLiII4sbd
 or8DfwLL5aPsA==
Message-ID: <sashiko-outbox-259349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 09/12] drm/tidss: oldi: Add power domain support
To: "Tomi Valkeinen" <tomi.valkeinen@ideasonboard.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-beagley-ai-display-v6-9-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
 <20261209-beagley-ai-display-v6-9-191e4892223a@ideasonboard.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:19:20 +0000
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
- [Medium] drm/tidss: async OLDI pm_runtime_put() skips dispc suspend
  and leaks fclk
- [Medium] drm/tidss: tidss_oldi_atomic_pre_enable() ignores
  pm_runtime_get_sync() error
--

commit 6e6156fc017c65c12ebdc80d817eb11042210bcb
Author: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

drm/tidss: oldi: Add power domain support

This commit enables runtime PM on OLDI auxiliary devices so the device
framework manages their power domains during bridge enable and disable.
For dual-link mode, it creates secondary OLDI devices first and adds a
DL_FLAG_PM_RUNTIME device link from the primary OLDI TX to its companion.

> diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/t=
idss_oldi.c
> index f790b370bb87c..1288ca75a606c 100644
> --- a/drivers/gpu/drm/tidss/tidss_oldi.c
> +++ b/drivers/gpu/drm/tidss/tidss_oldi.c

[ ... ]

> @@ -247,6 +250,8 @@ static void tidss_oldi_atomic_pre_enable(struct drm_b=
ridge *bridge,
>  	if (oldi->link_type =3D=3D OLDI_MODE_SECONDARY_CLONE_SINGLE_LINK)
>  		return;
> =20
> +	WARN_ON(pm_runtime_get_sync(oldi->dev) < 0);
> +
>  	connector =3D drm_atomic_get_new_connector_for_encoder(state,
>  							     bridge->encoder);
>  	if (WARN_ON(!connector))

[Severity: Medium]
Should tidss_oldi_atomic_pre_enable() return early when
pm_runtime_get_sync(oldi->dev) fails?

As written, a failed power-domain resume only warns and falls through to
tidss_oldi_config(), tidss_oldi_set_serial_clk(), and
tidss_oldi_tx_power(oldi, true).  That writes DISPC_VP_DSS_OLDI_CFG, spins
on DSS_SYSSTATUS, and enables LVDS IO power on an unpowered OLDI TX.

Returning early on error avoids programming the unpowered hardware while
keeping usage_count balanced with tidss_oldi_atomic_post_disable(), since
pm_runtime_get_sync() increments usage_count even when it fails.

> @@ -292,6 +297,8 @@ static void tidss_oldi_atomic_post_disable(struct drm=
_bridge *bridge,
> =20
>  	/* Clear OLDI Config */
>  	tidss_disable_oldi(oldi->tidss, oldi->parent_vp);
> +
> +	pm_runtime_put(oldi->dev);
>  }

[Severity: Medium]
Can this asynchronous pm_runtime_put(oldi->dev) prevent tidss_dev from
suspending during tidss_unbind() and leak dispc->fclk?

Each OLDI auxiliary device is a child of tidss_dev, and tidss_dev does not
ignore children for runtime PM.  In tidss_unbind(),
drm_atomic_helper_shutdown() calls tidss_oldi_atomic_post_disable(), and
immediately afterwards tidss_unbind() tears down runtime PM on tidss_dev:

drivers/gpu/drm/tidss/tidss_drv.c:tidss_unbind() {
	...
	drm_atomic_helper_shutdown(ddev);

	tidss_irq_uninstall(ddev);
	...
	pm_runtime_dont_use_autosuspend(dev);
	pm_runtime_disable(dev);
	...
}

Because pm_runtime_put() queues suspend asynchronously on pm_wq, oldi->dev
can still be RPM_ACTIVE when pm_runtime_dont_use_autosuspend() runs.  With
tidss_dev->power.child_count non-zero, rpm_check_suspend_allowed() returns
-EBUSY, skipping tidss_pm_runtime_suspend() and dispc_runtime_suspend().

Once pm_runtime_disable() runs, the later child suspend can no longer
suspend tidss_dev, permanently leaking the clk_prepare_enable() reference
on dispc->fclk and leaving DSS clocked across unbind or module removal.

In dual-link mode, pm_runtime_put_sync() on oldi->dev alone is also not
enough because rpm_suspend_suppliers() idles companion_dev asynchronously
via pm_request_idle(), keeping child_count non-zero until companion_dev
suspends as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-beagley-ai=
-display-v6-0-191e4892223a@ideasonboard.com?part=3D9
