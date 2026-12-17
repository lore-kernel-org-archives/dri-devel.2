Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA90606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mspfMaiV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03D6B10EFF6;
	Thu, 17 Dec 2026 13:38:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFE47113080
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:38:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 152C961DC1;
 Thu, 17 Dec 2026 13:38:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD5FE1F00936;
 Thu, 17 Dec 2026 13:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797514710;
 bh=UrwwUpxzCutjJp0uPr2DdQrrxJURmBWXTEyYoDvlW8I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mspfMaiVkTmcbfUDQ3qVXJQMfEg+PY2rVJD3lXA4MeQP1PVujsiKClFiwVn4WBPky
 IqWmUsTVRBQCbWjiZUnMsewEmTU1NYDLQ5dd7FjdxeE4L8diqvg1VjHreswKhG7kCd
 nlQiNmTk4ggud2C3qmhVxGBnr3PQSfio0iUvElODljdVtylo5/aQCiYU2KkNWw2XZJ
 7UMVyI9Zoymy3jJi3FMUfxauriksuC22QArdo1Vko71r5n8TnlndCZPrfrZ7psa9yY
 b88MZi3TzeqknM/jqLLZ93dJh2CiWANieU7ApQsjW6www+1DNUWHKewGXYLXGZ3E72
 dN7AcpnPTLdkw==
Message-ID: <sashiko-outbox-275375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 20/24] drm/tests: hdmi: Add HDMI 2.0 scrambling
 helpers coverage
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-20-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-20-3e838d2231b2@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:38:30 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] drm/tests: fake_ddc_algo and err_ddc_algo use deprecated
  .master_xfer
- [Low] drm/tests: unsynchronized work_busy() check can spuriously fail
- [Low] drm/tests: unlocked read of priv->scdc_regs races with
  fake_scdc_xfer()
- [Low] drm/tests: unconditional I2C adapter setup in
  __connector_hdmi_init()
--

commit 674cc7b4e3df600f2566c6966eaae06b22577c06
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: hdmi: Add HDMI 2.0 scrambling helpers coverage

This patch adds a fake DDC/SCDC I2C adapter to the HDMI state helper KUnit
tests and introduces a test suite covering HDMI 2.0 scrambling helpers and
SCDC status monitoring work.

> diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers=
/gpu/drm/tests/drm_hdmi_state_helper_test.c
> index 325ad781b5315..bfa72824cc16f 100644
> --- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c

[ ... ]

> @@ -310,11 +379,119 @@ static const struct drm_encoder_helper_funcs test_=
encoder_helper_funcs =3D {

[ ... ]

> +static const struct i2c_algorithm fake_ddc_algo =3D {
> +	.master_xfer =3D fake_scdc_xfer,
> +	.functionality =3D fake_scdc_func,
> +};
> +
> +static int err_scdc_xfer(struct i2c_adapter *adapter,
> +			 struct i2c_msg *msgs, int num)
> +{
> +	struct drm_atomic_helper_connector_hdmi_priv *priv =3D
> +		i2c_get_adapdata(adapter);
> +
> +	priv->scdc_xfer_count++;
> +
> +	return -EIO;
> +}
> +
> +static const struct i2c_algorithm err_ddc_algo =3D {
> +	.master_xfer =3D err_scdc_xfer,
> +	.functionality =3D fake_scdc_func,
> +};

[Severity: Low]
Should fake_ddc_algo and err_ddc_algo initialize .xfer instead of
.master_xfer?  struct i2c_algorithm in include/linux/i2c.h deprecates
master_xfer in favor of xfer.

[ ... ]

> @@ -356,12 +533,19 @@ __connector_hdmi_init(struct kunit *test,
>  	conn->ycbcr_420_allowed =3D !!(hdmi_funcs->supported_formats &
>  				     BIT(DRM_OUTPUT_COLOR_FORMAT_YCBCR420));
> =20
> +	ret =3D register_fake_ddc_adapter(test, ddc_algo);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
>  	priv->hdmi_funcs =3D *hdmi_funcs;
>  	ret =3D drmm_connector_hdmi_init(drm, conn,
>  				       &dummy_connector_funcs,
>  				       &priv->hdmi_funcs,
>  				       DRM_MODE_CONNECTOR_HDMIA,
> -				       NULL);
> +				       &priv->ddc);
>  	KUNIT_ASSERT_EQ(test, ret, 0);

[ ... ]

> @@ -379,7 +563,10 @@ __connector_hdmi_init(struct kunit *test,
>  }
> =20
>  #define drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test, funcs=
, edid)	\
> -	__connector_hdmi_init(test, funcs, edid, ARRAY_SIZE(edid))
> +	__connector_hdmi_init(test, funcs, edid, ARRAY_SIZE(edid), &fake_ddc_al=
go)

[Severity: Low]
Does __connector_hdmi_init() need to register a fake I2C adapter for all
existing HDMI tests that never use DDC or SCDC?

Because drm_kunit_helper_connector_hdmi_init_with_edid_funcs() passes
&fake_ddc_algo unconditionally, every existing test in the check, reset,
mode_valid, and infoframes suites now runs i2c_add_adapter() and
i2c_del_adapter().  i2c_del_adapter() blocks in
wait_for_completion(&adap->dev_released) after device_unregister(), and
under CONFIG_DEBUG_KOBJECT_RELEASE kobject_release() delays each release
by 1 to 4 seconds, adding minutes of teardown stalls that can push the
module past KUnit's 300-second default timeout.

Skipping register_fake_ddc_adapter() and passing NULL when ddc_algo is
NULL, and supplying &fake_ddc_algo only from tests that use DDC, would
avoid this overhead.

[ ... ]

> @@ -4126,13 +4313,519 @@ static struct kunit_suite drm_atomic_helper_conn=
ector_hdmi_infoframes_test_suite

[ ... ]

> +static void drm_test_hdmi_scrambling_enable_disable(struct kunit *test)
> +{

[ ... ]

> +	ret =3D drm_connector_hdmi_enable_scrambling(conn, conn_state);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	KUNIT_EXPECT_EQ(test, priv->scdc_regs[SCDC_SOURCE_VERSION], 1);
> +	KUNIT_EXPECT_EQ(test, priv->scdc_regs[SCDC_TMDS_CONFIG],
> +			SCDC_TMDS_CONFIG_SCRAMBLED);

[Severity: Low]
Can this unlocked read of priv->scdc_regs[SCDC_TMDS_CONFIG] race with
fake_scdc_xfer()?

Once drm_connector_hdmi_enable_scrambling() arms scdc_work, the kworker
can run drm_connector_hdmi_try_scrambling_setup() and write
priv->scdc_regs[SCDC_TMDS_CONFIG] via memcpy() under priv->ddc.bus_lock
while the test thread reads it without synchronization.  The same plain
read appears in drm_test_hdmi_scrambling_work_restore(); while both sides
see the same byte value, KCSAN reports this as a data race when
CONFIG_KCSAN_REPORT_VALUE_CHANGE_ONLY=3Dn.

Reading the register via drm_scdc_readb() or cancelling scdc_work before
inspecting priv->scdc_regs would serialize the access.

> +	KUNIT_EXPECT_EQ(test, priv->scrambler_enable_count, 1);
> +	KUNIT_EXPECT_EQ(test, priv->scrambler_disable_count, 0);
> +	KUNIT_EXPECT_TRUE(test, conn->hdmi.scrambler_enabled);
> +	/* The work may be executing already, i.e. not pending */
> +	KUNIT_EXPECT_TRUE(test, work_busy(&conn->hdmi.scdc_work.work));

[Severity: Low]
Can this work_busy() check spuriously fail when scdc_work finishes a run
and re-arms itself?

work_busy() checks work_pending() without holding pool->lock, then
acquires pool->lock to check find_worker_executing_work().  Because
process_one_work() clears the pending bit before invoking
drm_connector_hdmi_scdc_work(), the following interleaving returns 0 even
though the work was re-armed:

KUnit thread                      kworker
------------                      -------
                                  process_one_work()
                                    clear pending bit
                                    drm_connector_hdmi_scdc_work()
work_busy()
  work_pending() -> false
  (preempted)
                                      schedule_delayed_work()
                                    remove from pool->busy_hash
  lock(&pool->lock)
  find_worker_executing_work() -> NULL
  returns 0  <-- spurious failure

The same work_busy() assertion in drm_test_hdmi_scrambling_work_restore()
has the same window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v3-0-3e838d2231b2@collabora.com?part=3D20
