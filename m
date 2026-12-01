Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E599606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INeEd3HM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8198610F9F9;
	Tue,  1 Dec 2026 15:20:19 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E93B10F9FA
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 15:20:13 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so101026555e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 07:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138411; x=1796743211; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rEXrq6msW196zvMirb+n60+9HDPkczBvX/vtNOyWnCk=;
 b=INeEd3HMeRUI+EpQIoxpVTuXNVn15SS1pJOnlhHIrasy/jGCbKui1IqCZDXdYjl4Mv
 yrakLedhwqt2lEJ3bfmiBxbWWQZJIk0Uc8yEtjvuSm8fO9mwSCu8Tg3Rcq5124FbOFG7
 7kfRk6ClpwX9ffBFlz9Uh6XbWYBU1mbv+DW7dZzQzx6Z5ZXZVXqY6CsI7Ip9C62myHlT
 jbYP5DLobDgnWg8DrIBcRoTk0ylgfzTYYQtH9QfRuH23fNIOwrYT8Hjcu8i6AU7dPVk8
 lD9X8YmCoTG+/zycNKrjGpwNF/FkpBP1XewU5U6/NjtMUlK9rZqTCeSmHhOm3cA5bTiZ
 JVwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138411; x=1796743211;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rEXrq6msW196zvMirb+n60+9HDPkczBvX/vtNOyWnCk=;
 b=PeKsPJw669LNsGQ4U1vEfIZYUwV/nO3Gfzfu8jATdiO5h24gF0LgsMjwc//DN27xDt
 Zkf7QJ0UaCEWSzkuI8f25Q9nOefcLLY9i1L4eJmwVHivk13qK8/kKgOJWbllOw2Qko2i
 yNIV/W/DFHCdvKZRY4spsKf3twjh4QmQ/UvACZNO6bY7KOVY0wwDqOM1j/f3fM4gYxsp
 uKcCO25y+bg6Lda/P76HLj5zPRI3mGofEhSD6GA7OBonOj+5NJ8COZMok3FLvLVj1pPu
 vfYO/I/F8FI79G7XHkDrr3I5L19yhHe1K/KnI0LI5Z32vgs5IR96ljpl7wyecxCxhNrE
 lcPA==
X-Forwarded-Encrypted: i=1;
 AL+hErF8EqJA7qMG0uyJSn3kpvDOT4AsNjqf6uslP1P/Y68P+y9y20E1vSgoo23MyHTe7FLmhcfivFkc6C8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+12XgyIUMxOl/2iWWIw96T0qOpbwBbpM+DDc7VrPcSwxmLirtt
 rdEy6uQ7MbytLzvwwwYyvOq2WC1rUuPQ6vNU2WO5t/7yCb+hQbA9zjzL
X-Gm-Gg: AZFdTZcCmY5C1njIADCGNkKDSpAeu/5qULQmgXfo42DHk5pqRfveXAYut2xewn3uIQU
 ZAgQNSjN85rDS80VPcBIUsMLZmGIGUo1qAhX6COT4WZwx27xQwOsJqg8LUlmjzd4DvS7estokmj
 NkWcQf8ukv9tjg1kXk7opjch/FagsVKEkNgucIA1PQTpo5SSwM8HdP0pqwGkMASjXbfT2quztZ9
 reeL7PHTGiBQ1pO5sCXNjd41c57sL8Zv/2AsuRboCPq55ske6Us1OZexTI6PMv9KF8QE8UkBmeJ
 VgCzEqhItUkix+/6PzkuDgSq0kE30F+JlZlArKAxo9okU5Xvsxth0REpPWbESu/H7rIDrtlGJxI
 AZ6TNFJWKZNnOPpwDEaIJeyvY8NRueGe0qaNWB9Oe1muj863paPOfGAEyWFTKt/d2gGUnXHpim0
 ggW2VyP4yEyrifpE0Qv6zpA4Un+jrMYlaEaahF48abiLaIc1M5IU0MpmQorTDUMMvGFGDwvgNZY
 zwjuLmDpjlnMyAYv1s2JqiL4FWbaA5rI+6xymQif1zyYu0s2lRxDZzbagfpUW4KJe8496HKxo5D
 aW4VWYpV5ZojReSosaDr0aItqziPEYs=
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id
 5b1f17b1804b1-4bb8880767amr681796765e9.9.1796138411183; 
 Tue, 01 Dec 2026 07:20:11 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3882sm70217302f8f.49.2026.12.01.07.20.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:20:10 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, Jonathan Corbet <corbet@lwn.net>,
 Harry Wentland <harry.wentland@amd.com>,
 Lucas De Marchi <demarchi@kernel.org>,
 Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>,
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com,
 victoria@system76.com, thomas.petazzoni@bootlin.com,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH v7 19/43] drm/vkms: Introduce config for plane rotation
Date: Tue,  1 Dec 2026 16:19:58 +0100
Message-ID: <aw7lkngdWehz4NzB@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-19-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com>
 <20261126-vkms-all-config-v7-19-21194cda2468@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 12:29:02PM +0100, Louis Chauvet wrote:
> VKMS driver supports all the rotation on planes, but for testing it can be
> useful to only advertise few of them. This new configuration interface
> will allow configuring the rotation per planes.
> 
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  drivers/gpu/drm/vkms/tests/vkms_config_test.c | 53 ++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_config.c            | 46 +++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_config.h            | 59 +++++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_plane.c             |  5 ++-
>  4 files changed, 161 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_config_test.c b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> index 1e4ea1863420..dcb29ed8ac4a 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> @@ -1,5 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  
> +#include <drm/drm_mode.h>
>  #include <kunit/test.h>
>  
>  #include "../vkms_config.h"
> @@ -185,6 +186,12 @@ static void vkms_config_test_default_config(struct kunit *test)
>  			n_possible_crtcs++;
>  		}
>  		KUNIT_EXPECT_EQ(test, n_possible_crtcs, 1);
> +		KUNIT_EXPECT_EQ(test,
> +				vkms_config_plane_get_supported_rotations(plane_cfg),
> +				DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +		KUNIT_EXPECT_EQ(test,
> +				vkms_config_plane_get_default_rotation(plane_cfg),
> +				DRM_MODE_ROTATE_0);
>  	}
>  
>  	/* Encoders */
> @@ -481,6 +488,51 @@ static void vkms_config_test_valid_plane_type(struct kunit *test)
>  	vkms_config_destroy(config);
>  }
>  
> +static void vkms_config_test_valid_plane_rotations(struct kunit *test)
> +{
> +	struct vkms_config *config;
> +	struct vkms_config_plane *plane_cfg;
> +
> +	config = vkms_config_default_create(false, false, false, false);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
> +
> +	plane_cfg = get_first_plane(config);
> +
> +	/* Valid, no rotation, no reflection */
> +	vkms_config_plane_set_supported_rotations(plane_cfg, DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0);
> +	KUNIT_EXPECT_TRUE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, default rotation is not supported */
> +	vkms_config_plane_set_supported_rotations(plane_cfg, DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_90);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, supported rotations must contain at least one base rotation angle */
> +	vkms_config_plane_set_supported_rotations(plane_cfg, DRM_MODE_REFLECT_MASK);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_REFLECT_X | DRM_MODE_ROTATE_0);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, default rotation must contain exactly one base rotation angle */
> +	vkms_config_plane_set_supported_rotations(plane_cfg,
> +						  DRM_MODE_REFLECT_MASK | DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_REFLECT_X);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, multiple rotation bits in default_rotation */
> +	vkms_config_plane_set_supported_rotations(plane_cfg,
> +						  DRM_MODE_REFLECT_MASK | DRM_MODE_ROTATE_MASK);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0 | DRM_MODE_ROTATE_90);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	vkms_config_destroy(config);
> +}
> +
>  static void vkms_config_test_valid_plane_possible_crtcs(struct kunit *test)
>  {
>  	struct vkms_config *config;
> @@ -1003,6 +1055,7 @@ static struct kunit_case vkms_config_test_cases[] = {
>  	KUNIT_CASE(vkms_config_test_get_connectors),
>  	KUNIT_CASE(vkms_config_test_invalid_plane_number),
>  	KUNIT_CASE(vkms_config_test_valid_plane_type),
> +	KUNIT_CASE(vkms_config_test_valid_plane_rotations),
>  	KUNIT_CASE(vkms_config_test_valid_plane_possible_crtcs),
>  	KUNIT_CASE(vkms_config_test_invalid_crtc_number),
>  	KUNIT_CASE(vkms_config_test_invalid_encoder_number),
> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
> index 56ab9ea6e141..d4f15f1c53b0 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c
> @@ -2,8 +2,11 @@
>  
>  #include <linux/slab.h>
>  #include <linux/string_choices.h>
> +#include <linux/log2.h>
>  
> +#include <drm/drm_blend.h>
>  #include <drm/drm_connector.h>
> +#include <drm/drm_mode.h>
>  #include <drm/drm_print.h>
>  #include <drm/drm_debugfs.h>
>  #include <kunit/visibility.h>
> @@ -176,6 +179,35 @@ static bool valid_plane_number(const struct vkms_config *config)
>  	return true;
>  }
>  
> +VISIBLE_IF_KUNIT
> +bool vkms_config_valid_plane_rotation(const struct vkms_config *config,
> +				      const struct vkms_config_plane *plane_cfg)
> +{
> +	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
> +
> +	if ((vkms_config_plane_get_supported_rotations(plane_cfg) &
> +	     DRM_MODE_ROTATE_MASK) == 0) {
> +		drm_info(dev, "Configured supported rotations must contain at least one base rotation angle\n");
> +		return false;
> +	}
> +
> +	if (!is_power_of_2(vkms_config_plane_get_default_rotation(plane_cfg) &
> +			   DRM_MODE_ROTATE_MASK)) {
> +		drm_info(dev, "Configured default rotation must contain exactly one base rotation angle\n");
> +		return false;
> +	}
> +
> +	if ((vkms_config_plane_get_default_rotation(plane_cfg) &
> +	     vkms_config_plane_get_supported_rotations(plane_cfg)) !=
> +	    vkms_config_plane_get_default_rotation(plane_cfg)) {
> +		drm_info(dev, "Configured default rotation is not supported by the plane\n");
> +		return false;
> +	}
> +
> +	return true;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(vkms_config_valid_plane_rotation);
> +
>  static bool valid_planes_for_crtc(const struct vkms_config *config,
>  				  struct vkms_config_crtc *crtc_cfg)
>  {
> @@ -333,6 +365,12 @@ static bool valid_connector_possible_encoders(const struct vkms_config *config)
>  bool vkms_config_is_valid(const struct vkms_config *config)
>  {
>  	struct vkms_config_crtc *crtc_cfg;
> +	struct vkms_config_plane *plane_cfg;
> +
> +	vkms_config_for_each_plane(config, plane_cfg) {
> +		if (!vkms_config_valid_plane_rotation(config, plane_cfg))
> +			return false;
> +	}
>  
>  	if (!valid_plane_number(config))
>  		return false;
> @@ -394,6 +432,10 @@ static int vkms_config_show(struct seq_file *m, void *data)
>  			seq_printf(m, "\tname=%s\n",
>  				   vkms_config_plane_get_name(plane_cfg) ?
>  				   vkms_config_plane_get_name(plane_cfg) : "(null)");
> +			seq_printf(m, "\tsupported rotations=" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_supported_rotations(plane_cfg)));
> +			seq_printf(m, "\tdefault rotation=" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_default_rotation(plane_cfg)));
>  		}
>  
>  		vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
> @@ -444,6 +486,10 @@ struct vkms_config_plane __must_check *vkms_config_create_plane(struct vkms_conf
>  	if (ret)
>  		goto cleanup_plane_cfg;
>  
> +	vkms_config_plane_set_supported_rotations(plane_cfg,
> +						  DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0);
> +
>  	xa_init_flags(&plane_cfg->possible_crtcs, XA_FLAGS_ALLOC);
>  
>  	list_add_tail_rcu(&plane_cfg->link, &config->planes);
> diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
> index e428946cb70e..8587a4a28b19 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.h
> +++ b/drivers/gpu/drm/vkms/vkms_config.h
> @@ -54,6 +54,8 @@ struct vkms_config {
>   * @type: Type of the plane. The creator of configuration needs to ensures that
>   *        at least one primary plane is present.
>   * @possible_crtcs: Array of CRTCs that can be used with this plane
> + * @default_rotation: Default rotation that should be used by this plane
> + * @supported_rotation: Rotation that this plane will support
>   * @plane: Internal usage. This pointer should never be considered as valid.
>   *         It can be used to store a temporary reference to a VKMS plane during
>   *         device creation. This pointer is not managed by the configuration and
> @@ -66,6 +68,8 @@ struct vkms_config_plane {
>  
>  	const char *name;
>  	enum drm_plane_type type;
> +	unsigned int default_rotation;
> +	unsigned int supported_rotations;
>  	struct xarray possible_crtcs;
>  	bool default_pipeline;
>  
> @@ -370,6 +374,61 @@ vkms_config_plane_set_default_pipeline(struct vkms_config_plane *plane_cfg,
>  	plane_cfg->default_pipeline = default_pipeline;
>  }
>  
> +/**
> + * vkms_config_plane_get_default_rotation() - Get the default rotation for a plane
> + * @plane_cfg: Plane to get the default rotation from
> + *
> + * Returns:
> + * The default rotation for the plane.
> + */
> +static inline unsigned int
> +vkms_config_plane_get_default_rotation(const struct vkms_config_plane *plane_cfg)
> +{
> +	return plane_cfg->default_rotation;
> +}
> +
> +/**
> + * vkms_config_plane_set_default_rotation() - Set the default rotation for a plane
> + * @plane_cfg: Plane to set the default rotation to
> + * @default_rotation: New default rotation for the plane
> + */
> +static inline void
> +vkms_config_plane_set_default_rotation(struct vkms_config_plane *plane_cfg,
> +				       unsigned int default_rotation)
> +{
> +	plane_cfg->default_rotation = default_rotation;
> +}
> +
> +/**
> + * vkms_config_plane_get_supported_rotations() - Get the supported rotations for a plane
> + * @plane_cfg: Plane to get the supported rotations from
> + *
> + * Returns:
> + * The supported rotations for the plane.
> + */
> +static inline unsigned int
> +vkms_config_plane_get_supported_rotations(const struct vkms_config_plane *plane_cfg)
> +{
> +	return plane_cfg->supported_rotations;
> +}
> +
> +/**
> + * vkms_config_plane_set_supported_rotations() - Set the supported rotations for a plane
> + * @plane_cfg: Plane to set the supported rotations to
> + * @supported_rotations: New supported rotations for the plane
> + */
> +static inline void
> +vkms_config_plane_set_supported_rotations(struct vkms_config_plane *plane_cfg,
> +					  unsigned int supported_rotations)
> +{
> +	plane_cfg->supported_rotations = supported_rotations;
> +}
> +
> +#if IS_ENABLED(CONFIG_KUNIT)
> +bool vkms_config_valid_plane_rotation(const struct vkms_config *config,
> +				      const struct vkms_config_plane *plane_cfg);
> +#endif
> +
>  /**
>   * vkms_config_plane_set_name() - Set the plane name
>   * @plane_cfg: Plane to set the name to
> diff --git a/drivers/gpu/drm/vkms/vkms_plane.c b/drivers/gpu/drm/vkms/vkms_plane.c
> index 35aabec85b33..9545bbd1744f 100644
> --- a/drivers/gpu/drm/vkms/vkms_plane.c
> +++ b/drivers/gpu/drm/vkms/vkms_plane.c
> @@ -277,8 +277,9 @@ struct vkms_plane *vkms_plane_init(struct vkms_device *vkmsdev,
>  
>  	drm_plane_helper_add(&plane->base, &vkms_plane_helper_funcs);
>  
> -	drm_plane_create_rotation_property(&plane->base, DRM_MODE_ROTATE_0,
> -					   DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +	drm_plane_create_rotation_property(&plane->base,
> +					   vkms_config_plane_get_default_rotation(plane_cfg),
> +					   vkms_config_plane_get_supported_rotations(plane_cfg));
>  
>  	drm_plane_create_color_properties(&plane->base,
>  					  BIT(DRM_COLOR_YCBCR_BT601) |
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
