Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7847F606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzjOGXas
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C69A310F54D;
	Tue, 29 Dec 2026 10:42:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E707910EBBF;
 Tue, 29 Dec 2026 10:42:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 32AC260D9E;
 Tue, 29 Dec 2026 10:42:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A401F000DA;
 Tue, 29 Dec 2026 10:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798540950;
 bh=Top8nJ5Wo7WlYLkaLHSsV2wSm6YKhhs4IXVYVup2Fhk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SzjOGXas6WhyhE70BtX5jPKB6Qi9+AotMpbNLhNFyoMQYY4lYFcANEDb6oOCCYPQJ
 QPCjSm8aSuahGclKCePeQwqMyOF5am12FRI5IB7OsNUCILl8r5g6W+MTKP8EAPT6Q/
 raUKwdJLmnVF7b7S8MKjiYZfXCw0U6JXgALyqafGb06B0rBZOq4e+rOBO0tz1v3eLL
 wbSlLj2gizEy7O6/DXtCE3pVgFXxotsNFJdF1w5rRctOY5NTj6tl2TqfacvyM8VNb7
 3K23umGmtfWznaJBTvTtfoF9391Fs7vrbSdp1tVz6qB8nKsyic4jI233l5chuPkYeF
 zwNePn+wZP9GA==
Message-ID: <sashiko-outbox-291376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 19/19] drm/i915/dp: Add a connector debugfs knob to
 disable the DP symbol TG
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v9-19-b7226080d648@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v9-19-b7226080d648@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:42:30 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/i915/dp: intel_dp_config_required_rate() runs before
  dp_symbol_tg.enable
- [Low] drm/i915/dp: data race on connector->dp.disable_symbol_tg in
  debugfs handlers
--

commit a4b7c0ce48cf1ab819b6b6aa852f30b194a6179e
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Add a connector debugfs knob to disable the DP symbol TG

This commit adds the i915_dp_disable_symbol_tg connector debugfs file to
force the pixel-based DP timing generator instead of the symbol-based one,
and updates intel_dp_config_required_rate() to follow
crtc_state->dp_symbol_tg.enable.

> diff --git a/drivers/gpu/drm/i915/display/intel_display_debugfs.c b/drive=
rs/gpu/drm/i915/display/intel_display_debugfs.c
> index 3289535650aa2..470906cc69312 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> @@ -1307,6 +1307,44 @@ static const struct file_operations i915_joiner_fo=
ps =3D {
>  	.write =3D i915_joiner_write
>  };
> =20
> +static int i915_dp_disable_symbol_tg_show(struct seq_file *m, void *data)
> +{
> +	struct intel_connector *connector =3D m->private;
> +
> +	seq_printf(m, "%d\n", connector->dp.disable_symbol_tg);
> +
> +	return 0;
> +}
> +
> +static ssize_t i915_dp_disable_symbol_tg_write(struct file *file,
> +					       const char __user *ubuf,
> +					       size_t len, loff_t *offp)
> +{
> +	struct seq_file *m =3D file->private_data;
> +	struct intel_connector *connector =3D m->private;
> +	struct intel_display *display =3D to_intel_display(connector);
> +	bool disable;
> +	int ret;
> +
> +	ret =3D kstrtobool_from_user(ubuf, len, &disable);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Serialize against the atomic checks, which read the flag in several =
steps. */
> +	ret =3D drm_modeset_lock_single_interruptible(&display->drm->mode_confi=
g.connection_mutex);
> +	if (ret)
> +		return ret;
> +
> +	connector->dp.disable_symbol_tg =3D disable;
> +
> +	drm_modeset_unlock(&display->drm->mode_config.connection_mutex);
> +
> +	*offp +=3D len;
> +
> +	return len;
> +}
> +DEFINE_SHOW_STORE_ATTRIBUTE(i915_dp_disable_symbol_tg);

[Severity: Low]
Can updating connector->dp.disable_symbol_tg here race with an in-flight
nonblocking atomic commit?

Nonblocking commits release connection_mutex before
intel_atomic_commit_tail() runs, where eDP link training fallback reads
connector->dp.disable_symbol_tg without holding connection_mutex:

CPU0                          kworker
i915_dp_disable_symbol_tg_write()
  lock(connection_mutex)      intel_atomic_commit_tail()
                                intel_dp_start_link_train()
                                  ...
  disable_symbol_tg =3D disable     intel_dp_can_link_train_fallback_for_ed=
p()
                                    intel_dp_use_symbol_tg() <-- data race

Calling intel_dp_flush_connector_commits(connector) under connection_mutex,
as i915_dp_force_link_rate_write() does, would drain pending commit tails
before mutating the flag.

Separately, i915_dp_disable_symbol_tg_show() reads
connector->dp.disable_symbol_tg without connection_mutex or READ_ONCE(),
which also races with concurrent writes here.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 9fd54f0618ce2..e3389f568ef2c 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -3191,17 +3191,22 @@ int intel_dp_config_required_rate(struct intel_co=
nnector *connector,
>  						       vdsc_cfg->slice_width);
>  	}
> =20
> -	required_rate =3D intel_dp_stream_link_required(connector, is_mst,
> -						      crtc_state->port_clock,
> -						      crtc_state->lane_count,
> -						      adjusted_mode->crtc_clock,
> -						      adjusted_mode->hdisplay,
> -						      adjusted_mode->htotal,
> -						      dsc_slice_count,
> -						      crtc_state->output_format,
> -						      link_bpp_x16, 0);
> -	if (required_rate >=3D 0)
> -		return required_rate;
> +	/*
> +	 * Use the timing generator the stream is computed/read out with, not
> +	 * the current state of the debugfs knob.
> +	 */
> +	if (crtc_state->dp_symbol_tg.enable) {
> +		required_rate =3D intel_dp_symbol_tg_link_required(intel_attached_dp(c=
onnector),
> +								 crtc_state->port_clock,
> +								 adjusted_mode->crtc_clock,
> +								 adjusted_mode->hdisplay,
> +								 adjusted_mode->htotal,
> +								 dsc_slice_count,
> +								 crtc_state->output_format,
> +								 link_bpp_x16, 0);
> +		if (required_rate >=3D 0)
> +			return required_rate;
> +	}
> =20
>  	return intel_dp_link_required(crtc_state->port_clock, crtc_state->lane_=
count,
>  				      adjusted_mode->crtc_clock, adjusted_mode->hdisplay,

[Severity: Low]
Is crtc_state->dp_symbol_tg.enable always initialized before
intel_dp_config_required_rate() is called?

During intel_dp_compute_config(), intel_dp_compute_formats() ->
intel_dp_compute_link_config() -> intel_dp_compute_link_for_joined_pipes()
calls intel_dp_config_required_rate() for its drm_dbg_kms() message before
intel_dp_compute_symbol_tg() runs.  Because pipe_config->dp_symbol_tg.enable
is still false at that point, the debug log prints the pixel-TG rate instead
of the symbol-TG rate for UHBR SST streams.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v9-0-b7226080d648@intel.com?part=3D19
