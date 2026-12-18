Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4345606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRCZFGEy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E2C210E725;
	Fri, 18 Dec 2026 18:55:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1627510E725
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:55:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3F93D61859;
 Fri, 18 Dec 2026 18:55:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE6C31F000D9;
 Fri, 18 Dec 2026 18:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797620116;
 bh=QRE9FE8PPJRZspcDb4g2BmpSIBjL6RaDUZ9FawtH8x8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HRCZFGEyFhxOZ/Uiv3VyDGJ7rwhnUK1G46fo8ezlQ9fZ83nORw7mb5ZOq/EY3H3xU
 AnrX+GPPW2e/m9t9dWXTyHOMkJwsprpeC4XNwBKZTyndTgH35NEPFQqMJ7FJFfF/1X
 Xy5rFVdyGfhQdrPdfS0KA85U0F4v21ecwCJhUosUG4Ddw34mIegxU5Ty61s/Si0xBp
 /CvrrMFoHfuARt3cQ+SaKOIKY/uyrslLLe14lW8zU3rP62FvGAPSBEEDRqY0D5Y3Qd
 axF7rxTo1IKhABAAIed+6JeLXQS7oVnFNCzK4XMActqXCTCMjX1Qi0WZvyZTX79IKN
 kqMrc3X+ZSY2A==
Message-ID: <sashiko-outbox-278458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 13/42] drm/vkms: Add KUnit test for device lifecycle
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-13-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-13-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:55:15 +0000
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/vkms: connector refcount cycle and extra get leak
  vkms_config
- [Medium] drm/vkms: missing vkms_destroy() in uncreated-device KUnit
  test
- [Medium] drm/vkms: missing second vkms_destroy() in double-destroy
  KUnit test
- [Medium] drm/vkms: missing config refcount check in connector lifetime
  KUnit test
- [Medium] drm/vkms: KUNIT_ASSERT failures leak live devices in
  vkms_lifecycle_test
- [Medium] drm/vkms: slow lifecycle stress tests registered as
  KUNIT_SPEED_NORMAL
- [Medium] drm/vkms: vkms_config refcount leak on __vkms_create() error
  paths
- [Low] drm/vkms: duplicated create/destroy loop across six lifecycle
  KUnit tests
- [Low] drm/vkms: trailing line-continuation backslash in tests/Makefile
- [Low] drm/vkms: direct mutation of config->dev_name and wrong errno
  comment
- [Low] drm/vkms: misplaced EXPORT_SYMBOL_IF_KUNIT macros and include in
  vkms_drv.c
--

commit 31143a76196e9b85e9ae5528284e1d4fc9092e76
Author: Louis Chauvet <louis.chauvet@bootlin.com>

drm/vkms: Add KUnit test for device lifecycle

This commit adds a KUnit test suite exercising VKMS device creation,
destruction, and connector configuration lifetimes, and exports
vkms_create() and vkms_destroy() for KUnit.

> diff --git a/drivers/gpu/drm/vkms/tests/Makefile b/drivers/gpu/drm/vkms/t=
ests/Makefile
> index d4d9ba8d4c541..a7810a12c9c82 100644
> --- a/drivers/gpu/drm/vkms/tests/Makefile
> +++ b/drivers/gpu/drm/vkms/tests/Makefile
> @@ -3,6 +3,7 @@
>  vkms-kunit-tests-y :=3D \
>  	vkms_config_test.o \
>  	vkms_format_test.o \
> -	vkms_color_test.o
> +	vkms_color_test.o \
> +	vkms_lifecycle_test.o \
> =20
>  obj-$(CONFIG_DRM_VKMS_KUNIT_TEST) +=3D vkms-kunit-tests.o

[Severity: Low]
Should the trailing backslash on vkms_lifecycle_test.o be dropped?  It is
currently harmless because of the blank line below it, but removing that
blank line later would merge obj-$(CONFIG_DRM_VKMS_KUNIT_TEST) into
vkms-kunit-tests-y.

> diff --git a/drivers/gpu/drm/vkms/tests/vkms_lifecycle_test.c b/drivers/g=
pu/drm/vkms/tests/vkms_lifecycle_test.c
> new file mode 100644
> index 0000000000000..acfee0a6361f5
> --- /dev/null
> +++ b/drivers/gpu/drm/vkms/tests/vkms_lifecycle_test.c

[ ... ]

> +/*
> + * vkms_init() may already have registered a device named DEFAULT_DEVICE=
_NAME,
> + * so give each test configuration its own name: vkms_create() fails with
> + * -EEXIST otherwise.
> + */
> +static void vkms_lifecycle_test_set_unique_name(struct kunit *test,
> +						struct vkms_config *config,
> +						const char *name)
> +{
> +	const char *new_name =3D kstrdup_const(name, GFP_KERNEL);
> +
> +	KUNIT_ASSERT_NOT_NULL(test, new_name);
> +	kfree_const(config->dev_name);
> +	config->dev_name =3D new_name;
> +}

[Severity: Low]
Should this go through a vkms_config helper instead of freeing and
overwriting config->dev_name directly?  Outside vkms_config.c, dev_name is
treated as an internal field read via vkms_config_get_device_name().

Also, the comment says vkms_create() fails with -EEXIST on a duplicate
name, but __vkms_create() returns -ENODEV when faux_device_create()
returns NULL.

> +static void vkms_lifecycle_test_create_destroy_default(struct kunit *tes=
t)
> +{
> +	struct vkms_config *config;
> +	int ret, i;
> +
> +	for (i =3D 0; i < LIFECYCLE_ITERATIONS; i++) {
> +		config =3D vkms_config_default_create(true, true, false, false);
> +		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
> +		vkms_lifecycle_test_set_unique_name(test, config, test->name);
> +
> +		ret =3D vkms_create(config);
> +		KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +		vkms_destroy(config);
> +		vkms_config_destroy(config);
> +	}
> +}

[ ... ]

> +static void vkms_lifecycle_test_stress_many_cycles(struct kunit *test)
> +{
> +	struct vkms_config *config;
> +	int ret, i;
> +
> +	for (i =3D 0; i < STRESS_ITERATIONS; i++) {
> +		config =3D vkms_config_default_create(true, true, true, false);
> +		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
> +		vkms_lifecycle_test_set_unique_name(test, config, test->name);
> +
> +		ret =3D vkms_create(config);
> +		KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +		vkms_destroy(config);
> +		vkms_config_destroy(config);
> +	}
> +}

[Severity: Low]
Could these six create/destroy test functions be collapsed into a shared
helper or a parameterized table like default_config_cases in
vkms_config_test.c?  They repeat the same loop and differ only in the
vkms_config_default_create() flags and iteration count.

> +static void vkms_lifecycle_test_interleaved_create_destroy(struct kunit =
*test)
> +{
> +	struct vkms_config *configs[5];
> +	char name[64];
> +	int ret, i, j;
> +
> +	for (j =3D 0; j < 20; j++) {
> +		for (i =3D 0; i < 5; i++) {
> +			configs[i] =3D vkms_config_default_create(i & 1, i & 2, i & 4, false);
> +			KUNIT_ASSERT_NOT_ERR_OR_NULL(test, configs[i]);
> +
> +			snprintf(name, sizeof(name), "%s-%d", test->name, i);
> +			vkms_lifecycle_test_set_unique_name(test, configs[i], name);
> +
> +			ret =3D vkms_create(configs[i]);
> +			KUNIT_ASSERT_EQ(test, ret, 0);
> +		}
> +
> +		for (i =3D 4; i >=3D 0; i--) {
> +			vkms_destroy(configs[i]);
> +			vkms_config_destroy(configs[i]);
> +		}
> +	}
> +}

[Severity: Medium]
Can an assertion failure here leave live VKMS devices registered?

KUNIT_ASSERT_* aborts the test immediately without running the teardown
loop, so if vkms_create() or vkms_lifecycle_test_set_unique_name() fails
for i > 0, configs[0..i] are leaked and configs[0..i-1] remain registered
as live faux_device and DRM devices.  Because vkms_exit() only destroys
default_config, unloading vkms.ko would leave those devices behind with
dangling driver pointers.  The same leak of config occurs on mid-test
assertion failures in the other tests; registering cleanup via
kunit_add_action_or_reset() would avoid it.

> +static void vkms_lifecycle_test_destroy_uncreated_device(struct kunit *t=
est)
> +{
> +	struct vkms_config *config;
> +
> +	config =3D vkms_config_default_create(true, true, false, false);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
> +
> +	KUNIT_ASSERT_NULL(test, config->dev);
> +
> +	vkms_config_destroy(config);
> +}

[Severity: Medium]
Is a vkms_destroy(config) call missing here?  As written, this test only
checks config->dev and destroys the config, so it never exercises the
NULL-device early return in __vkms_destroy().

> +static void vkms_lifecycle_test_double_destroy(struct kunit *test)
> +{
> +	struct vkms_config *config;
> +	int ret;
> +
> +	config =3D vkms_config_default_create(true, true, false, false);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
> +	vkms_lifecycle_test_set_unique_name(test, config, test->name);
> +
> +	ret =3D vkms_create(config);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	vkms_destroy(config);
> +	KUNIT_ASSERT_NULL(test, config->dev);
> +
> +	vkms_config_destroy(config);
> +}

[Severity: Medium]
Should this call vkms_destroy(config) a second time after checking
config->dev?  Right now it only destroys the device once and never tests
double destruction.

[ ... ]

> +static void vkms_lifecycle_test_connector_ref_outlives_config(struct kun=
it *test)
> +{
> +	struct vkms_config_connector *connector_cfg;
> +	struct vkms_config *config;
> +
> +	config =3D vkms_config_default_create(false, false, false, false);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
> +	KUNIT_ASSERT_FALSE(test, list_empty(&config->connectors));
> +
> +	connector_cfg =3D list_first_entry(&config->connectors,
> +					 struct vkms_config_connector, link);
> +
> +	/* Simulate the rmdir while DRM hold the device */
> +	vkms_config_connector_get(connector_cfg);
> +	vkms_config_destroy_connector(connector_cfg);
> +	vkms_config_destroy(config);

[Severity: High]
Does every configuration with a connector permanently leak struct
vkms_config?

In commit "drm/vkms: Reference-count vkms_config and
vkms_config_connector", vkms_config_create_connector() takes a reference
on config while config->connectors owns the connector's initial reference:

drivers/gpu/drm/vkms/vkms_config.c:vkms_config_create_connector() {
    ...
	kref_init(&connector_cfg->refcnt);

	vkms_config_get(config);
	list_add_tail_rcu(&connector_cfg->link, &config->connectors);
    ...
}

On normal teardown via vkms_config_destroy(config), config->refcnt drops
from 2 to 1 and vkms_config_release() never runs, leaking config and all
attached objects on every test cycle.  Even when a connector is unlinked
explicitly, vkms_config_destroy_connector() calls vkms_config_get() a
second time while vkms_config_connector_release() only calls
vkms_config_put() once, still leaving config->refcnt at 1 after the final
vkms_config_connector_put().

> +
> +	/* The connector must survive, detached from the configuration. */
> +	KUNIT_EXPECT_EQ(test, kref_read(&connector_cfg->refcnt), 1);
> +	KUNIT_EXPECT_TRUE(test, connector_cfg->unlinked);
> +
> +	/* Last reference: connector and configuration are freed here. */
> +	vkms_config_connector_put(connector_cfg);
> +}

[Severity: Medium]
Should this test also assert kref_read(&config->refcnt) =3D=3D 1 before the
final vkms_config_connector_put()?  Without that check, the test passes
silently even though config->refcnt is 2 here and config is leaked rather
than freed as the comment claims.

> +static struct kunit_case vkms_lifecycle_test_cases[] =3D {
> +	KUNIT_CASE(vkms_lifecycle_test_create_destroy_default),
> +	KUNIT_CASE(vkms_lifecycle_test_create_destroy_with_overlay),
> +	KUNIT_CASE(vkms_lifecycle_test_create_destroy_with_pipeline),
> +	KUNIT_CASE(vkms_lifecycle_test_create_destroy_minimal),
> +	KUNIT_CASE(vkms_lifecycle_test_create_destroy_writeback),
> +	KUNIT_CASE(vkms_lifecycle_test_stress_many_cycles),
> +	KUNIT_CASE(vkms_lifecycle_test_interleaved_create_destroy),
> +	KUNIT_CASE(vkms_lifecycle_test_destroy_uncreated_device),
> +	KUNIT_CASE(vkms_lifecycle_test_double_destroy),
> +	KUNIT_CASE(vkms_lifecycle_test_create_after_destroy),
> +	KUNIT_CASE(vkms_lifecycle_test_connector_ref_outlives_config),
> +	{}
> +};

[Severity: Medium]
Should the multi-cycle and 500-iteration stress tests use KUNIT_CASE_SLOW()
instead of KUNIT_CASE()?

CONFIG_DRM_VKMS_KUNIT_TEST defaults to KUNIT_ALL_TESTS, and this suite
runs 891 full vkms_create()/vkms_destroy() cycles (each registering a
faux_device, allocating a 384 KiB gamma LUT table and ordered workqueue,
and running drm_client_setup()).  Registering them at normal speed stalls
KUNIT_ALL_TESTS runs under UML/QEMU/KASAN and prevents speed filtering from
skipping them.

> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_=
drv.c
> index 7e4ae3ac0841b..acce852305449 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -18,6 +18,7 @@
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_atomic_helper.h>
>  #include <drm/drm_colorop.h>
> +#include <kunit/visibility.h>
>  #include <drm/drm_drv.h>
>  #include <drm/drm_fbdev_shmem.h>
>  #include <drm/drm_file.h>
> @@ -225,6 +226,7 @@ static int __vkms_create(struct vkms_config *config)
>  	faux_device_destroy(fdev);
>  	return ret;
>  }
> +EXPORT_SYMBOL_IF_KUNIT(vkms_create);
> =20
>  int vkms_create(struct vkms_config *config)
>  {

[Severity: Medium]
Does __vkms_create() leak the config reference on its out_devres error
paths?

In commit "drm/vkms: Reference-count vkms_config and
vkms_config_connector", __vkms_create() calls no_free_ptr(cfg) when
assigning vkms_device->config, disarming __free(vkms_config_put) before
dma_coerce_mask_and_coherent(), vkms_modeset_init(), drm_vblank_init(),
and drm_dev_register().  If any of those fail (for example,
vkms_modeset_init() returning -EINVAL on an invalid configfs device),
out_devres returns without calling vkms_config_put(config).  Deferring
no_free_ptr(cfg) until right before return 0 would prevent the leak.

> @@ -289,6 +291,7 @@ static void __vkms_destroy(struct vkms_config *config)
> =20
>  	vkms_config_put(config);
>  }
> +EXPORT_SYMBOL_IF_KUNIT(vkms_destroy);
> =20
>  void vkms_destroy(struct vkms_config *config)
>  {

[Severity: Low]
Should EXPORT_SYMBOL_IF_KUNIT(vkms_create) and
EXPORT_SYMBOL_IF_KUNIT(vkms_destroy) be moved immediately after
vkms_create() and vkms_destroy() rather than after the static helpers
__vkms_create() and __vkms_destroy()?

Also, #include <kunit/visibility.h> above is placed in the middle of the
<drm/...> include block instead of after it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D13
