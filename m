Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2897606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2ueDhRl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11AF51126E1;
	Wed, 16 Dec 2026 10:19:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39DED1126BB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:15:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9250A62702;
 Wed, 16 Dec 2026 10:15:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B24E81F01567;
 Wed, 16 Dec 2026 10:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797416111;
 bh=/vAzl7+24TECl4hUAjBN6PTAZxXYLVs54tD0PtMKxM4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=T2ueDhRlyNkzTTZeceGkHmkipGFCcMCZHd2uRCqhd8LI3GkvnnzICVEpilEDQNX1I
 j3KfZLzZxJrtnA2zqFBizA8GB8Km7DDvOaJ8Fi5M5FjdkBW5E3dgBxywRidV9VG1gL
 KTapwTKxV89gHiOyNaOjWu2EthwxpYsKk9/5n/USL+xyJFUrrTs9ziRSzpoB7Q/epW
 zCGkibkfz+oSM9ORZRULWXYr3BFuYVmv2BGNTqCVURSShJNUpypRtEnJAMxV9vy+Y7
 VJdcXIhgesdiLNInc26X/kH8YtQRlhoi2WjFu/b/773I3E+iv/Wo8s3JzLwtRd0rpr
 9DZj8fS9HmNMw==
Date: Wed, 16 Dec 2026 11:15:07 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sam Ravnborg <sam@ravnborg.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 kernel@collabora.com, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 21/25] drm/tests: hdmi: Add HDMI 2.0 scrambling
 helpers coverage
Message-ID: <ayJgTvqRDRPwGRW5@houat>
References: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
 <20261202-drm-conn-hdmi-cleanup-v2-21-ba7d32550ea4@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="mi3rpaqwbszxhc6q"
Content-Disposition: inline
In-Reply-To: <20261202-drm-conn-hdmi-cleanup-v2-21-ba7d32550ea4@collabora.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--mi3rpaqwbszxhc6q
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 21/25] drm/tests: hdmi: Add HDMI 2.0 scrambling
 helpers coverage
MIME-Version: 1.0

Hi,

On Wed, Dec 02, 2026 at 04:20:15AM +0200, Cristian Ciocaltea wrote:
> In order to provide test coverage for the scrambling helpers, i.e.
> drm_hdmi_mode_needs_scrambling() and
> drm_connector_hdmi_{enable,disable}_scrambling(), as well as the SCDC
> status monitoring work, provide a fake DDC adapter modelling the SCDC
> register map of a sink, and let __connector_hdmi_init() optionally hook
> it up to the connector, so that the sink side of the scrambling setup
> can be verified.

Given that DDC is mandatory for HDMI iirc, is there a reason to make it
optional?

> Add tests to make sure that:
>=20
> - drm_hdmi_mode_needs_scrambling() accounts for the mode, bpc and output
>   format when comparing the TMDS character rate against 340 MHz
> - enabling scrambling configures both the sink and the source, and
>   advertises the source SCDC version, while disabling reverts that
> - enabling scrambling for a mode not needing it clears any stale
>   scrambling setup on the sink side, without involving the source
> - enabling scrambling fails without touching the sink when the source or
>   the sink lack support, or when there is no DDC adapter
> - DDC and source-side failures are reported and rolled back
> - disabling scrambling is a no-op unless enabled, and copes with
>   scrambler_enabled being forced by the driver
> - the monitoring work restores the sink setup when lost, stops once the
>   sink reports scrambling as active, and never touches the DDC bus after
>   the connector got unregistered
>=20
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> ---
>  drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 700 +++++++++++++++=
+++++-
>  1 file changed, 697 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers=
/gpu/drm/tests/drm_hdmi_state_helper_test.c
> index d32e79c55334..44204fcd4e16 100644
> --- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
> @@ -4,6 +4,9 @@
>   * Kunit test for drm_hdmi_state_helper functions
>   */
> =20
> +#include <linux/i2c.h>
> +#include <linux/workqueue.h>
> +
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_atomic_state_helper.h>
>  #include <drm/drm_atomic_uapi.h>
> @@ -19,6 +22,7 @@
> =20
>  #include <drm/display/drm_hdmi_helper.h>
>  #include <drm/display/drm_hdmi_state_helper.h>
> +#include <drm/display/drm_scdc_helper.h>
> =20
>  #include "../drm_crtc_internal.h"
> =20
> @@ -41,6 +45,16 @@ struct drm_atomic_helper_connector_hdmi_priv {
> =20
>  	u8 spd_infoframe[HDMI_INFOFRAME_SIZE(SPD)];
>  	size_t spd_infoframe_len;
> +
> +	/* Fake DDC adapter exposing an SCDC register map */
> +	struct i2c_adapter ddc;
> +	u8 scdc_regs[256];
> +	unsigned int scdc_xfer_count;
> +	int scdc_xfer_err;
> +
> +	unsigned int scrambler_enable_count;
> +	unsigned int scrambler_disable_count;
> +	int scrambler_enable_ret;
>  };
> =20
>  #define connector_to_priv(c) \
> @@ -310,13 +324,87 @@ static const struct drm_encoder_helper_funcs test_e=
ncoder_helper_funcs =3D {
>  	.atomic_enable =3D test_encoder_atomic_enable,
>  };
> =20
> +#define TEST_SCDC_I2C_ADDR	0x54
> +
> +/*
> + * Minimal SCDC sink model: register reads are expected as a one byte of=
fset
> + * write followed by a read, and register writes as a single message car=
rying
> + * the offset followed by the data, matching drm_scdc_{read,write}().
> + */
> +static int fake_scdc_xfer(struct i2c_adapter *adapter,
> +			  struct i2c_msg *msgs, int num)
> +{
> +	struct drm_atomic_helper_connector_hdmi_priv *priv =3D
> +		i2c_get_adapdata(adapter);
> +	unsigned int offset;
> +
> +	priv->scdc_xfer_count++;
> +
> +	if (priv->scdc_xfer_err)
> +		return priv->scdc_xfer_err;
> +
> +	if (msgs[0].addr !=3D TEST_SCDC_I2C_ADDR || msgs[0].flags & I2C_M_RD ||
> +	    !msgs[0].len)
> +		return -ENXIO;
> +
> +	offset =3D msgs[0].buf[0];
> +
> +	if (num =3D=3D 2 && msgs[0].len =3D=3D 1 &&
> +	    msgs[1].addr =3D=3D TEST_SCDC_I2C_ADDR && msgs[1].flags & I2C_M_RD)=
 {
> +		if (offset + msgs[1].len > sizeof(priv->scdc_regs))
> +			return -EINVAL;
> +
> +		memcpy(msgs[1].buf, &priv->scdc_regs[offset], msgs[1].len);
> +		return num;
> +	}
> +
> +	if (num =3D=3D 1) {
> +		if (offset + msgs[0].len - 1 > sizeof(priv->scdc_regs))
> +			return -EINVAL;
> +
> +		memcpy(&priv->scdc_regs[offset], &msgs[0].buf[1], msgs[0].len - 1);
> +		return num;
> +	}
> +
> +	return -EOPNOTSUPP;
> +}
> +
> +static u32 fake_scdc_func(struct i2c_adapter *adapter)
> +{
> +	return I2C_FUNC_I2C;
> +}
> +
> +static const struct i2c_algorithm fake_scdc_algorithm =3D {
> +	.master_xfer =3D fake_scdc_xfer,
> +	.functionality =3D fake_scdc_func,
> +};
> +
> +static void i2c_del_adapter_wrapper(void *ptr)
> +{
> +	i2c_del_adapter(ptr);
> +}
> +
> +/*
> + * The SCDC monitoring work may still be pending when a test completes, =
make
> + * sure it is gone before the DDC adapter gets removed.
> + */
> +static void cancel_scdc_work_wrapper(void *ptr)
> +{
> +	struct drm_connector *connector =3D ptr;
> +
> +	if (connector->hdmi.scdc_work_initialized)
> +		cancel_delayed_work_sync(&connector->hdmi.scdc_work);
> +}
> +
>  static
>  struct drm_atomic_helper_connector_hdmi_priv *
>  __connector_hdmi_init(struct kunit *test,
>  		      const struct drm_connector_hdmi_funcs *hdmi_funcs,
> -		      const void *edid_data, size_t edid_len)
> +		      const void *edid_data, size_t edid_len,
> +		      bool with_scdc)
>  {
>  	struct drm_atomic_helper_connector_hdmi_priv *priv;
> +	struct i2c_adapter *ddc =3D NULL;
>  	struct drm_connector *conn;
>  	struct drm_encoder *enc;
>  	struct drm_device *drm;
> @@ -356,14 +444,37 @@ __connector_hdmi_init(struct kunit *test,
>  	conn->ycbcr_420_allowed =3D !!(hdmi_funcs->supported_formats &
>  				     BIT(DRM_OUTPUT_COLOR_FORMAT_YCBCR420));
> =20
> +	if (with_scdc) {
> +		strscpy(priv->ddc.name, "fake-scdc-ddc", sizeof(priv->ddc.name));
> +		priv->ddc.owner =3D THIS_MODULE;
> +		priv->ddc.algo =3D &fake_scdc_algorithm;
> +		priv->ddc.dev.parent =3D dev;
> +		i2c_set_adapdata(&priv->ddc, priv);
> +
> +		ret =3D i2c_add_adapter(&priv->ddc);
> +		KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +		ret =3D kunit_add_action_or_reset(test, i2c_del_adapter_wrapper,
> +						&priv->ddc);
> +		KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +		ddc =3D &priv->ddc;
> +	}
> +

I'd turn this into its own function

>  	priv->hdmi_funcs =3D *hdmi_funcs;
>  	ret =3D drmm_connector_hdmi_init(drm, conn,
>  				       &dummy_connector_funcs,
>  				       &priv->hdmi_funcs,
>  				       DRM_MODE_CONNECTOR_HDMIA,
> -				       NULL);
> +				       ddc);
>  	KUNIT_ASSERT_EQ(test, ret, 0);
> =20
> +	if (with_scdc) {
> +		ret =3D kunit_add_action_or_reset(test, cancel_scdc_work_wrapper,
> +						conn);
> +		KUNIT_ASSERT_EQ(test, ret, 0);
> +	}
> +
>  	drm_connector_helper_add(conn, &dummy_connector_helper_funcs);
>  	drm_connector_attach_encoder(conn, enc);
> =20
> @@ -379,7 +490,10 @@ __connector_hdmi_init(struct kunit *test,
>  }
> =20
>  #define drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test, funcs=
, edid)	\
> -	__connector_hdmi_init(test, funcs, edid, ARRAY_SIZE(edid))
> +	__connector_hdmi_init(test, funcs, edid, ARRAY_SIZE(edid), false)
> +
> +#define drm_kunit_helper_connector_hdmi_init_with_scdc(test, funcs, edid=
)	\
> +	__connector_hdmi_init(test, funcs, edid, ARRAY_SIZE(edid), true)
> =20
>  static
>  struct drm_atomic_helper_connector_hdmi_priv *
> @@ -4098,13 +4212,593 @@ static struct kunit_suite drm_atomic_helper_conn=
ector_hdmi_infoframes_test_suite
>  	.test_cases	=3D drm_atomic_helper_connector_hdmi_infoframes_tests,
>  };
> =20
> +struct drm_hdmi_mode_needs_scrambling_test {
> +	const char *desc;
> +	u8 vic;
> +	unsigned int bpc;
> +	enum drm_output_color_format fmt;
> +	bool expected;
> +};
> +
> +static const struct drm_hdmi_mode_needs_scrambling_test
> +drm_hdmi_mode_needs_scrambling_params[] =3D {
> +	{ "1080p60 RGB 8bpc",     16,  8, DRM_OUTPUT_COLOR_FORMAT_RGB444,   fal=
se },
> +	{ "2160p30 RGB 8bpc",     95,  8, DRM_OUTPUT_COLOR_FORMAT_RGB444,   fal=
se },
> +	{ "2160p30 RGB 10bpc",    95, 10, DRM_OUTPUT_COLOR_FORMAT_RGB444,   tru=
e },
> +	{ "2160p30 YUV422 12bpc", 95, 12, DRM_OUTPUT_COLOR_FORMAT_YCBCR422, fal=
se },
> +	{ "2160p60 RGB 8bpc",     97,  8, DRM_OUTPUT_COLOR_FORMAT_RGB444,   tru=
e },
> +	{ "2160p60 YUV420 8bpc",  97,  8, DRM_OUTPUT_COLOR_FORMAT_YCBCR420, fal=
se },
> +	{ "2160p60 YUV420 12bpc", 97, 12, DRM_OUTPUT_COLOR_FORMAT_YCBCR420, tru=
e },
> +};
> +
> +static void
> +drm_hdmi_mode_needs_scrambling_desc(const struct drm_hdmi_mode_needs_scr=
ambling_test *t,
> +				    char *desc)
> +{
> +	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
> +}
> +
> +KUNIT_ARRAY_PARAM(drm_hdmi_mode_needs_scrambling, drm_hdmi_mode_needs_sc=
rambling_params,
> +		  drm_hdmi_mode_needs_scrambling_desc);
> +
> +/*
> + * Test that drm_hdmi_mode_needs_scrambling() requires scrambling only w=
hen the
> + * TMDS character rate resulting from the mode, bpc and output format ex=
ceeds
> + * 340 MHz.
> + */
> +static void drm_test_hdmi_mode_needs_scrambling(struct kunit *test)
> +{
> +	const struct drm_hdmi_mode_needs_scrambling_test *params =3D test->para=
m_value;
> +	struct drm_display_mode *mode;
> +	struct drm_device *drm;
> +	struct device *dev;
> +
> +	dev =3D drm_kunit_helper_alloc_device(test);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
> +
> +	drm =3D __drm_kunit_helper_alloc_drm_device(test, dev, sizeof(*drm), 0,
> +						  DRIVER_MODESET);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, drm);
> +
> +	mode =3D drm_kunit_display_mode_from_cea_vic(test, drm, params->vic);
> +	KUNIT_ASSERT_NOT_NULL(test, mode);
> +
> +	KUNIT_EXPECT_EQ(test,
> +			drm_hdmi_mode_needs_scrambling(mode, params->bpc, params->fmt),
> +			params->expected);
> +}
> +
> +static int count_scrambler_enable(struct drm_connector *connector)
> +{
> +	struct drm_atomic_helper_connector_hdmi_priv *priv =3D
> +		connector_to_priv(connector);
> +
> +	priv->scrambler_enable_count++;
> +
> +	return priv->scrambler_enable_ret;
> +}
> +
> +static int count_scrambler_disable(struct drm_connector *connector)
> +{
> +	struct drm_atomic_helper_connector_hdmi_priv *priv =3D
> +		connector_to_priv(connector);
> +
> +	priv->scrambler_disable_count++;
> +
> +	return 0;
> +}
> +

Is there any drawback to always register them for HDMI 2.0 too?

> +static const struct drm_connector_hdmi_funcs scdc_connector_hdmi_funcs =
=3D {
> +	.vendor =3D "Vendor",
> +	.product =3D "Product",
> +	.supported_hdmi_ver =3D HDMI_VERSION_2_0,
> +	.supported_formats =3D BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444),
> +	.max_bpc =3D 8,
> +	.scrambler_enable =3D count_scrambler_enable,
> +	.scrambler_disable =3D count_scrambler_disable,
> +	.avi =3D {
> +		.clear_infoframe =3D accept_infoframe_clear_infoframe,
> +		.write_infoframe =3D accept_infoframe_write_infoframe,
> +	},
> +	.hdmi =3D {
> +		.clear_infoframe =3D accept_infoframe_clear_infoframe,
> +		.write_infoframe =3D accept_infoframe_write_infoframe,
> +	},
> +};
> +
> +#define SCDC_TMDS_CONFIG_SCRAMBLED \
> +	(SCDC_SCRAMBLING_ENABLE | SCDC_TMDS_BIT_CLOCK_RATIO_BY_40)
> +
> +/*
> + * drm_connector_hdmi_enable_scrambling() arms the SCDC monitoring work =
with
> + * a delay. Cancel it, so that the test alone controls when the work run=
s,
> + * whether or not it has already done so. As the fake sink never reports
> + * scrambling as active, a past run leaves the sink setup unchanged.
> + */
> +static void scdc_test_stop_work(struct drm_connector *connector)
> +{
> +	cancel_delayed_work_sync(&connector->hdmi.scdc_work);
> +}
> +
> +static void scdc_test_run_work(struct drm_connector *connector)
> +{
> +	struct work_struct *work =3D &connector->hdmi.scdc_work.work;
> +
> +	work->func(work);
> +}
> +
> +/*
> + * Test that enabling scrambling configures both the sink, through SCDC,=
 and
> + * the source, advertises the source SCDC version and starts monitoring =
the
> + * sink status, while disabling it reverts all of that.
> + */
> +static void drm_test_hdmi_scrambling_enable_disable(struct kunit *test)
> +{
> +	struct drm_atomic_helper_connector_hdmi_priv *priv;
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector *conn;
> +	int ret;
> +
> +	priv =3D drm_kunit_helper_connector_hdmi_init_with_scdc(test,
> +				&scdc_connector_hdmi_funcs,
> +				test_edid_hdmi_4k_rgb_yuv420_dc_max_600mhz);
> +	KUNIT_ASSERT_NOT_NULL(test, priv);
> +
> +	conn =3D &priv->connector;
> +	KUNIT_ASSERT_TRUE(test, conn->display_info.hdmi.scdc.scrambling.support=
ed);
> +
> +	conn_state =3D kunit_kzalloc(test, sizeof(*conn_state), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, conn_state);
> +
> +	conn_state->hdmi.scrambler_needed =3D true;
> +
> +	priv->scdc_regs[SCDC_SINK_VERSION] =3D 1;
> +
> +	ret =3D drm_connector_hdmi_enable_scrambling(conn, conn_state);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	KUNIT_EXPECT_EQ(test, priv->scdc_regs[SCDC_SOURCE_VERSION], 1);
> +	KUNIT_EXPECT_EQ(test, priv->scdc_regs[SCDC_TMDS_CONFIG],
> +			SCDC_TMDS_CONFIG_SCRAMBLED);
> +	KUNIT_EXPECT_EQ(test, priv->scrambler_enable_count, 1);
> +	KUNIT_EXPECT_EQ(test, priv->scrambler_disable_count, 0);
> +	KUNIT_EXPECT_TRUE(test, conn->hdmi.scrambler_enabled);
> +	/* The work may be executing already, i.e. not pending */
> +	KUNIT_EXPECT_TRUE(test, work_busy(&conn->hdmi.scdc_work.work));
> +
> +	ret =3D drm_connector_hdmi_disable_scrambling(conn);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	KUNIT_EXPECT_EQ(test, priv->scdc_regs[SCDC_TMDS_CONFIG], 0);
> +	KUNIT_EXPECT_EQ(test, priv->scrambler_enable_count, 1);
> +	KUNIT_EXPECT_EQ(test, priv->scrambler_disable_count, 1);
> +	KUNIT_EXPECT_FALSE(test, conn->hdmi.scrambler_enabled);
> +	KUNIT_EXPECT_FALSE(test, delayed_work_pending(&conn->hdmi.scdc_work));
> +}
> +
> +/*
> + * Test that enabling scrambling for a mode that doesn't need it leaves =
the
> + * source alone, but clears any stale scrambling setup on the sink side.
> + */
> +static void drm_test_hdmi_scrambling_enable_not_needed(struct kunit *tes=
t)
> +{
> +	struct drm_atomic_helper_connector_hdmi_priv *priv;
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector *conn;
> +	int ret;
> +
> +	priv =3D drm_kunit_helper_connector_hdmi_init_with_scdc(test,
> +				&scdc_connector_hdmi_funcs,
> +				test_edid_hdmi_4k_rgb_yuv420_dc_max_600mhz);
> +	KUNIT_ASSERT_NOT_NULL(test, priv);
> +
> +	conn =3D &priv->connector;
> +	KUNIT_ASSERT_TRUE(test, conn->display_info.hdmi.scdc.scrambling.support=
ed);
> +
> +	conn_state =3D kunit_kzalloc(test, sizeof(*conn_state), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, conn_state);

You should use atomic_create_state here

> +	conn_state->hdmi.scrambler_needed =3D false;

And here an assertion

> +	priv->scdc_regs[SCDC_TMDS_CONFIG] =3D SCDC_TMDS_CONFIG_SCRAMBLED;

I'd move this part above to make it clear it's part of the
initial state setup, not the behaviour you want to test

> +	ret =3D drm_connector_hdmi_enable_scrambling(conn, conn_state);
> +	KUNIT_EXPECT_EQ(test, ret, 0);
> +
> +	KUNIT_EXPECT_EQ(test, priv->scdc_regs[SCDC_TMDS_CONFIG], 0);
> +	KUNIT_EXPECT_EQ(test, priv->scrambler_enable_count, 0);
> +	KUNIT_EXPECT_FALSE(test, conn->hdmi.scrambler_enabled);
> +	KUNIT_EXPECT_FALSE(test, conn->hdmi.scdc_work_initialized);
> +}
> +
> +/*
> + * Test that enabling scrambling fails without touching the sink when the
> + * source doesn't support it.
> + */
> +static void drm_test_hdmi_scrambling_enable_source_unsupported(struct ku=
nit *test)
> +{
> +	struct drm_connector_hdmi_funcs hdmi_funcs =3D scdc_connector_hdmi_func=
s;
> +	struct drm_atomic_helper_connector_hdmi_priv *priv;
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector *conn;
> +	int ret;
> +
> +	hdmi_funcs.supported_hdmi_ver =3D HDMI_VERSION_1_4;

I really don't think we should modify data. I'd rather create multiple
sets of drm_connector_hdmi_funcs for 1.4 and 2.0 if we need to.

> +	priv =3D drm_kunit_helper_connector_hdmi_init_with_scdc(test, &hdmi_fun=
cs,
> +				test_edid_hdmi_4k_rgb_yuv420_dc_max_600mhz);
> +	KUNIT_ASSERT_NOT_NULL(test, priv);
> +
> +	conn =3D &priv->connector;
> +	KUNIT_ASSERT_TRUE(test, conn->display_info.hdmi.scdc.scrambling.support=
ed);
> +
> +	conn_state =3D kunit_kzalloc(test, sizeof(*conn_state), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, conn_state);
> +
> +	conn_state->hdmi.scrambler_needed =3D true;
> +
> +	ret =3D drm_connector_hdmi_enable_scrambling(conn, conn_state);
> +	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
> +
> +	KUNIT_EXPECT_EQ(test, priv->scdc_xfer_count, 0);
> +	KUNIT_EXPECT_EQ(test, priv->scrambler_enable_count, 0);
> +	KUNIT_EXPECT_FALSE(test, conn->hdmi.scrambler_enabled);
> +}
> +
> +/*
> + * Test that enabling scrambling fails without touching the sink when the
> + * sink doesn't support it.
> + */
> +static void drm_test_hdmi_scrambling_enable_sink_unsupported(struct kuni=
t *test)
> +{
> +	struct drm_atomic_helper_connector_hdmi_priv *priv;
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector *conn;
> +	int ret;
> +
> +	priv =3D drm_kunit_helper_connector_hdmi_init_with_scdc(test,
> +				&scdc_connector_hdmi_funcs,
> +				test_edid_hdmi_4k_rgb_yuv420_dc_max_340mhz);
> +	KUNIT_ASSERT_NOT_NULL(test, priv);
> +
> +	conn =3D &priv->connector;
> +	KUNIT_ASSERT_FALSE(test, conn->display_info.hdmi.scdc.scrambling.suppor=
ted);
> +
> +	conn_state =3D kunit_kzalloc(test, sizeof(*conn_state), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, conn_state);
> +
> +	conn_state->hdmi.scrambler_needed =3D true;
> +
> +	ret =3D drm_connector_hdmi_enable_scrambling(conn, conn_state);
> +	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
> +
> +	KUNIT_EXPECT_EQ(test, priv->scdc_xfer_count, 0);
> +	KUNIT_EXPECT_EQ(test, priv->scrambler_enable_count, 0);
> +	KUNIT_EXPECT_FALSE(test, conn->hdmi.scrambler_enabled);
> +}
> +
> +/*
> + * Test that enabling scrambling fails on a connector without a DDC adap=
ter,
> + * which is needed to configure the sink.
> + */
> +static void drm_test_hdmi_scrambling_enable_no_ddc(struct kunit *test)
> +{
> +	struct drm_atomic_helper_connector_hdmi_priv *priv;
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector *conn;
> +	int ret;
> +
> +	priv =3D drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
> +				&scdc_connector_hdmi_funcs,
> +				test_edid_hdmi_4k_rgb_yuv420_dc_max_600mhz);
> +	KUNIT_ASSERT_NOT_NULL(test, priv);
> +
> +	conn =3D &priv->connector;
> +	KUNIT_ASSERT_TRUE(test, conn->display_info.hdmi.scdc.scrambling.support=
ed);
> +
> +	conn_state =3D kunit_kzalloc(test, sizeof(*conn_state), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, conn_state);
> +
> +	conn_state->hdmi.scrambler_needed =3D true;
> +
> +	ret =3D drm_connector_hdmi_enable_scrambling(conn, conn_state);
> +	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
> +
> +	KUNIT_EXPECT_EQ(test, priv->scrambler_enable_count, 0);
> +	KUNIT_EXPECT_FALSE(test, conn->hdmi.scrambler_enabled);
> +}
> +
> +/*
> + * Test that a failure to configure the sink through SCDC is reported an=
d the
> + * source is left alone.
> + */
> +static void drm_test_hdmi_scrambling_enable_ddc_error(struct kunit *test)
> +{
> +	struct drm_atomic_helper_connector_hdmi_priv *priv;
> +	struct drm_connector_state *conn_state;
> +	struct drm_connector *conn;
> +	int ret;
> +
> +	priv =3D drm_kunit_helper_connector_hdmi_init_with_scdc(test,
> +				&scdc_connector_hdmi_funcs,
> +				test_edid_hdmi_4k_rgb_yuv420_dc_max_600mhz);
> +	KUNIT_ASSERT_NOT_NULL(test, priv);
> +
> +	conn =3D &priv->connector;
> +	KUNIT_ASSERT_TRUE(test, conn->display_info.hdmi.scdc.scrambling.support=
ed);
> +
> +	conn_state =3D kunit_kzalloc(test, sizeof(*conn_state), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, conn_state);
> +
> +	conn_state->hdmi.scrambler_needed =3D true;
> +
> +	priv->scdc_xfer_err =3D -EIO;

And same story there. We should have a dedicated set of functions that
always return an error.

Maxime

--mi3rpaqwbszxhc6q
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayJkqwAKCRAnX84Zoj2+
dn0/AX0R8MmQs9I5gw+tqZxUnlYTmyXcECUgA9Dg+macJ/enmd61rI8YjPS3yDiz
u5vY5E4BgIfxUVL+KF6r3j2Zp5pO36KPqNEbzVBobjZwZTjsoUkP6x60QGfQPtKj
e8sXijXBmA==
=mMKE
-----END PGP SIGNATURE-----

--mi3rpaqwbszxhc6q--
