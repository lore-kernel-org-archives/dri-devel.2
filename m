Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C044606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PL3fHL1D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07C6310E6AC;
	Wed, 23 Dec 2026 02:24:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74E2010E6AC
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 02:24:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A84906111F;
 Wed, 23 Dec 2026 02:24:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495681F000DA;
 Wed, 23 Dec 2026 02:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797992692;
 bh=HJJBdtsiRTHCmAf6YMdP03WnGH1uoG6B04foVFA5+oA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PL3fHL1DjM2K/9H53Eoa81zH3IeWr9j561XWZcSwdO6fs6fJKrxiShGOxmyHpneX2
 Gy4RIS5D9qndARtfbKTqi5K7y2MFM16sl268TDrvtjjdGAVlxxRgJKP172mEkifuOS
 yFZbOMJVABNxFcVt5iyWS+fCf7hLSPh/F4qeHKqTI+7BrI3pp9eNG8TdZxQ2TraSkb
 YRcH3qghTmXmJfk4I72wVDqtNNv4n0WbWOpDHbt+DQV9xdAL40sQrqXS8nXXacn+OE
 wLAS87V+gQ1xP6mKxZ6EkKREFkDtYYFuMYDCmkynajVd4rsC4eNZjnsSTJJEadxLXT
 iXAYaE+EUJ+5w==
Message-ID: <sashiko-outbox-285268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/5] drm/tests: hdmi: Add HDMI 2.0 scrambling helpers
 coverage
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-drm-conn-hdmi-cleanup-v5-1-542723c217b7@collabora.com>
References: <20261223-drm-conn-hdmi-cleanup-v5-0-542723c217b7@collabora.com>
 <20261223-drm-conn-hdmi-cleanup-v5-1-542723c217b7@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:24:51 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/tests: scdc_test_stop_work() can spuriously return false
  while work runs
- [Low] drm/tests: unconditional fake I2C adapter setup causes teardown
  stalls
--

commit 22abfc07431e8205df42f21861639d0ac693c5ff
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/tests: hdmi: Add HDMI 2.0 scrambling helpers coverage

This patch adds a fake DDC/SCDC I2C adapter to the HDMI state helper KUnit
tests and introduces a new test suite covering HDMI 2.0 scrambling helpers
and the SCDC monitoring work.

> diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers=
/gpu/drm/tests/drm_hdmi_state_helper_test.c
> index 325ad781b5315..3d2b51ef4f107 100644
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
> +	KUNIT_ASSERT_EQ(test, ret, 0);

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
Should drm_kunit_helper_connector_hdmi_init_with_edid_funcs() still pass
NULL for ddc_algo instead of wiring &fake_ddc_algo unconditionally?

Every pre-existing test in the check, reset, mode_valid, and infoframes
suites now registers and deletes a global I2C adapter via
i2c_add_adapter() and i2c_del_adapter() even though none of them use
connector->ddc, leaving the ddc_algo =3D=3D NULL path dead code.

i2c_del_adapter() waits synchronously on adap->dev_released after
device_unregister().  With CONFIG_DEBUG_KOBJECT_RELEASE enabled,
kobject_release() delays each release by 1 to 4 seconds, adding roughly
165 seconds of teardown stalls across the 66 pre-existing non-DDC runs
and risking KUnit's 300-second timeout.

Passing &fake_ddc_algo only from tests that actually exercise DDC/SCDC
would avoid both the teardown stalls and the dead branch.

[ ... ]

> @@ -4126,13 +4315,523 @@ static struct kunit_suite drm_atomic_helper_conn=
ector_hdmi_infoframes_test_suite

[ ... ]

> +/*
> + * drm_connector_hdmi_enable_scrambling() arms the SCDC monitoring work =
with
> + * a delay. Cancel it, so that the test alone controls when the work run=
s,
> + * whether or not it has already done so, and can safely inspect the fake
> + * sink afterwards. As the fake sink never reports scrambling as active,=
 a
> + * past run leaves the sink setup unchanged.
> + *
> + * Return: true if the work was pending, i.e. it got armed.
> + */
> +static bool scdc_test_stop_work(struct drm_connector *connector)
> +{
> +	return cancel_delayed_work_sync(&connector->hdmi.scdc_work);
> +}

[Severity: Low]
Can scdc_test_stop_work() spuriously return false if scdc_work is already
running when cancel_delayed_work_sync() is called?

If scheduling latency (for example under slow QEMU/UML or heavy CI load)
delays the KUnit thread past the 1000 ms poll delay, a kworker can start
executing drm_connector_hdmi_scdc_work() and sleep in
drm_scdc_set_high_tmds_clock_ratio()'s usleep_range(1000, 2000) before
re-arming the work:

KUnit thread                    kworker
drm_connector_hdmi_enable_scrambling()
  schedule_delayed_work()
  ... (delayed >=3D 1000 ms) ...
                                process_one_work()
                                  clear WORK_STRUCT_PENDING_BIT
                                  drm_connector_hdmi_scdc_work()
                                    usleep_range(1000, 2000)
scdc_test_stop_work()
  cancel_delayed_work_sync()
    __cancel_work()
      timer already expired
      PENDING already clear
      disables work -> false
                                    schedule_delayed_work() (suppressed)
    __flush_work() -> true
    returns false               <-- spurious KUNIT_EXPECT_TRUE() failure

Because __cancel_work_sync() suppresses the worker's re-arm via
WORK_CANCEL_DISABLE and discards __flush_work()'s true return value,
cancel_delayed_work_sync() returns false even though scdc_work was armed
and ran.  This can cause spurious KUNIT_EXPECT_TRUE() failures in
drm_test_hdmi_scrambling_enable_disable() and
drm_test_hdmi_scrambling_work_restore().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-drm-conn-h=
dmi-cleanup-v5-0-542723c217b7@collabora.com?part=3D1
