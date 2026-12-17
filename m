Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452F8606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzMzxzCi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD2BA10EA11;
	Thu, 17 Dec 2026 21:42:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D9C910E890
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 21:42:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 43E8244628;
 Thu, 17 Dec 2026 21:42:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1514F1F000D9;
 Thu, 17 Dec 2026 21:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797543755;
 bh=/PI1yAJI+yHTL/bloC/gXck6Ue6i1uveLJ2SZelv/cM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dzMzxzCiXQ+wQs7FXQbptyYEPOmZOiv+4YKNsdWZPBADTEITZlSNYQGG23Nj0n55e
 tFgzl6z3qoKDOH6OhmxRBV5PxMRrGSJP5rNA7l+aiTG9LXFXB+qfg6CTL9wLuLEtXu
 iNS3tNqmybVhL4KJ7IYYpcmHtH4Bt7D9w4jerdpuBFp/CjUf+vrax1mJAFTshDcJgS
 5U7Q59ayw4cwbQDEmjroyDoH7WYt036RUw9zRh4GPSQRn4O+d9KK7cRnTrGA0NqAiU
 ugQLXkoY0Ua61NJ5n16A7ocK/zs2U7Y81WF6Z3CcPVYHK+gQmNDFYiI92F5cuENGF4
 QAu2B0ZSe6Qgw==
Message-ID: <sashiko-outbox-276280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 20/24] drm/tests: hdmi: Add HDMI 2.0 scrambling
 helpers coverage
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v4-20-47945d3f6b71@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v4-0-47945d3f6b71@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v4-20-47945d3f6b71@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:42:34 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/tests: unconditional I2C adapter setup in
  __connector_hdmi_init()
- [Low] drm/tests: scdc_test_flush_work() can spuriously return false on
  self-rearm
--

commit 69316a0b6749c36bbad1b0992fe900d1e7321e12
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: hdmi: Add HDMI 2.0 scrambling helpers coverage

This commit adds a fake DDC adapter emulating an SCDC register map and a
new KUnit suite covering drm_hdmi_mode_needs_scrambling(),
drm_connector_hdmi_{enable,disable}_scrambling(), and the SCDC status
monitoring work.

> diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers=
/gpu/drm/tests/drm_hdmi_state_helper_test.c
> index 325ad781b5315..82ae4a86c850a 100644
> --- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c

[ ... ]

> @@ -356,12 +533,21 @@ __connector_hdmi_init(struct kunit *test,
>  	conn->ycbcr_420_allowed =3D !!(hdmi_funcs->supported_formats &
>  				     BIT(DRM_OUTPUT_COLOR_FORMAT_YCBCR420));
> =20
> +	if (ddc_algo) {
> +		ret =3D register_fake_ddc_adapter(test, ddc_algo);
> +		KUNIT_ASSERT_EQ(test, ret, 0);
> +	}
> +
>  	priv->hdmi_funcs =3D *hdmi_funcs;
>  	ret =3D drmm_connector_hdmi_init(drm, conn,
>  				       &dummy_connector_funcs,
>  				       &priv->hdmi_funcs,
>  				       DRM_MODE_CONNECTOR_HDMIA,
> -				       NULL);
> +				       ddc_algo ? &priv->ddc : NULL);

[ ... ]

> @@ -379,7 +565,10 @@ __connector_hdmi_init(struct kunit *test,
>  }
> =20
>  #define drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test, funcs=
, edid)	\
> -	__connector_hdmi_init(test, funcs, edid, ARRAY_SIZE(edid))
> +	__connector_hdmi_init(test, funcs, edid, ARRAY_SIZE(edid), &fake_ddc_al=
go)
> +
> +#define drm_kunit_helper_connector_hdmi_init_with_ddc_algo(test, funcs, =
edid, algo) \
> +	__connector_hdmi_init(test, funcs, edid, ARRAY_SIZE(edid), algo)

[Severity: Low]
Should drm_kunit_helper_connector_hdmi_init_with_edid_funcs() keep passing
NULL for ddc_algo instead of &fake_ddc_algo?

Because no caller passes NULL, the if (ddc_algo) check in
__connector_hdmi_init() is dead code and all ~66 pre-existing non-DDC test
executions now register and remove a fake I2C adapter via i2c_add_adapter()
and i2c_del_adapter().

i2c_del_adapter() blocks in wait_for_completion(&adap->dev_released), and
under CONFIG_DEBUG_KOBJECT_RELEASE=3Dy kobject_release() delays each deleti=
on
by 1 to 4 seconds.  Across the existing test suites this adds roughly 165
seconds on average and risks hitting KUnit's 300-second timeout.

Passing &fake_ddc_algo only from tests that exercise DDC/SCDC would avoid
the extra bus churn and teardown delays.

[ ... ]

> +/*
> + * Check the SCDC monitoring work got armed and stop it, so that the tes=
t can
> + * safely inspect the fake sink afterwards.
> + *
> + * Return: true if the work was pending or running, false if it was idle.
> + */
> +static bool scdc_test_flush_work(struct drm_connector *connector)
> +{
> +	bool armed;
> +
> +	armed =3D flush_delayed_work(&connector->hdmi.scdc_work);
> +	scdc_test_stop_work(connector);
> +
> +	return armed;
> +}

[Severity: Low]
Can scdc_test_flush_work() spuriously return false when scdc_work re-arms
itself?

flush_delayed_work() re-enables IRQs between timer_delete_sync() and
flush_work().  If the 1000 ms timer already fired before timer_delete_sync(=
),
the kworker can re-arm the delayed work and finish process_one_work() before
start_flush_work() acquires pool->lock:

kunit thread                        kworker
drm_connector_hdmi_enable_scrambling()
  schedule_delayed_work(&scdc_work)
  ... (delayed > 1000 ms) ...
                                    process_one_work()
                                      set_work_pool_and_clear_pending()
                                      drm_connector_hdmi_scdc_work()
scdc_test_flush_work()
  flush_delayed_work()
    local_irq_disable()
    timer_delete_sync() -> 0
    local_irq_enable()
                                        schedule_delayed_work(&scdc_work)
                                      ... exits process_one_work()
    flush_work()
      start_flush_work() -> false   <-- PWQ clear, worker gone
  scdc_test_stop_work()
    cancel_delayed_work_sync() -> true (discarded)

Because scdc_test_stop_work() discards the return value of
cancel_delayed_work_sync(), scdc_test_flush_work() returns false and
spuriously fails drm_test_hdmi_scrambling_enable_disable() or
drm_test_hdmi_scrambling_work_restore().

Separately, in the common path where the timer has not expired,
flush_delayed_work() forces an extra run of drm_connector_hdmi_scdc_work()
that rewrites SCDC_TMDS_CONFIG before the tests assert its value, which can
mask a failure in the initial setup path.

Returning cancel_delayed_work_sync(&connector->hdmi.scdc_work) directly
avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v4-0-47945d3f6b71@collabora.com?part=3D20
