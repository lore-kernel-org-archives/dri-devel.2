Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982A5606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcOB+k7W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F176F10F6C5;
	Tue, 29 Dec 2026 15:11:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 322E910F6C8;
 Tue, 29 Dec 2026 15:11:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F11CA400D5;
 Tue, 29 Dec 2026 15:11:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B022A1F000DB;
 Tue, 29 Dec 2026 15:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798557079;
 bh=pXdX0bqfco9ikdRQTWxG9fVY7E1DjPtRDiObFTe7gRw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lcOB+k7W+7H8rEgrpzTP0FEaEyw1c5Z/etkpFUaTmuafou3d1k3Q6lUtxR7kKApTy
 jYIixfl6CvPaJkH18B7hWVvAdzijAKIYNWnsjv9DU36ar1MIUUGc6dYAkCFLFcUnWe
 1gEEZo2M9aP4e3t+hiFMIHt8vNmU+xk40lYWIvVlbb4W0t4jTGUc+IshawRZiztAbi
 HfSYPqvpuyDFLARn2njT3mktZ+WgpEihuhCzSH67h0AGBggWASVKQNWCvihmb8n6um
 tZwGpKA3rWPy6pPrQTufzTEyThfYes+wvQmTs9mgtRhz8wChh2eF8XVGUh46a/o/D8
 llGqsBYm2Hu7g==
Message-ID: <sashiko-outbox-291690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 19/19] drm/i915/dp: Add a connector debugfs knob to
 disable the DP symbol TG
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v10-19-cdaa1f51f953@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v10-19-cdaa1f51f953@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:11:19 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] drm/i915/dp: missing commit flush in
  i915_dp_disable_symbol_tg_write()
- [Low] drm/i915/dp: unlocked read in i915_dp_disable_symbol_tg_show()
- [Low] drm/i915/dp: intel_dp_compute_symbol_tg() runs before
  splitter.enable is set
- [Low] drm/i915/dp: non-static intel_dp_symbol_tg_link_required() and
  stale comment
--

commit a717b7739c006186b05b9880e71cb3960545dc1c
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Add a connector debugfs knob to disable the DP symbol TG

This commit adds the per-connector i915_dp_disable_symbol_tg debugfs file to
force the pixel based DP timing generator instead of the symbol based one.
It also updates intel_dp_config_required_rate() to follow crtc_state rather
than the knob and moves the link rate debug print after symbol TG
computation.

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

[Severity: Low]
Can this unlocked read of connector->dp.disable_symbol_tg race with
i915_dp_disable_symbol_tg_write()?

i915_dp_disable_symbol_tg_write() updates the field under connection_mutex,
while i915_dp_disable_symbol_tg_show() reads it without holding that lock or
using READ_ONCE()/WRITE_ONCE(), producing a KCSAN data race on concurrent
debugfs reads and writes.  Acquiring connection_mutex here (as sibling
debugfs readers like i915_dp_force_lane_count_show() do) or pairing
READ_ONCE()/WRITE_ONCE() avoids the race.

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

[Severity: Low]
Should this call intel_dp_flush_connector_commits(connector) under
connection_mutex before writing connector->dp.disable_symbol_tg?

For a nonblocking atomic modeset, intel_atomic_commit() queues
intel_atomic_commit_tail() on display->wq.modeset and releases
connection_mutex before the commit tail runs.  If eDP link training fails
during that commit tail (once intel_dp->use_max_params is set), fallback
evaluation reads connector->dp.disable_symbol_tg without holding
connection_mutex:

CPU0                          kworker (wq.modeset)
intel_atomic_commit()
  queue_work(&commit_work)
  unlock(connection_mutex)
                              intel_atomic_commit_tail()
                                intel_dp_start_link_train()
                                  ...
                                  intel_dp_can_link_train_fallback_for_edp()
                                    intel_dp_stream_link_required()
i915_dp_disable_symbol_tg_write()
  lock(connection_mutex)
  disable_symbol_tg =3D disable
                                      intel_dp_use_symbol_tg()
                                        read disable_symbol_tg  <-- data ra=
ce
  unlock(connection_mutex)

This produces a KCSAN data race and lets the in-flight commit tail observe
an unsynchronized timing-generator selection.  Sibling DP debugfs writers
such as i915_dp_force_link_rate_write() call
intel_dp_flush_connector_commits(connector) under connection_mutex first.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index c1199038b73fb..a58cc415db43f 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -4116,22 +4110,15 @@ int intel_dp_symbol_tg_bw_params(struct intel_dp =
*intel_dp,
>   * based timing generator, if that is used. Returns -EINVAL if the stream
>   * doesn't fit the symbol based timing generator.
>   */
> -int intel_dp_stream_link_required(struct intel_connector *connector, boo=
l is_mst,
> -				  int link_clock, int lane_count,
> -				  int mode_clock, int mode_hdisplay, int mode_htotal,
> -				  int dsc_slice_count,
> -				  enum intel_output_format output_format,
> -				  int link_bpp_x16, unsigned long bw_overhead_flags)
> +int intel_dp_symbol_tg_link_required(struct intel_dp *intel_dp, int link=
_clock,
> +				     int mode_clock, int mode_hdisplay, int mode_htotal,
> +				     int dsc_slice_count,
> +				     enum intel_output_format output_format,
> +				     int link_bpp_x16, unsigned long bw_overhead_flags)

[Severity: Low]
Can intel_dp_symbol_tg_link_required() be made static and dropped from
intel_dp.h?  Its only callers are intel_dp_config_required_rate() and
intel_dp_stream_link_required() in intel_dp.c.

Also, the comment above it still describes the conditional behavior ("if
that is used") that now lives in intel_dp_stream_link_required(), whereas
intel_dp_symbol_tg_link_required() unconditionally computes the symbol TG
bandwidth.

[ ... ]

> @@ -4372,6 +4377,25 @@ intel_dp_compute_config(struct intel_atomic_state =
*state,
>  		link_bpp_x16 =3D intel_dp_output_format_link_bpp_x16(pipe_config->outp=
ut_format,
>  								   pipe_config->pipe_bpp);
> =20
> +	ret =3D intel_dp_compute_symbol_tg(intel_dp, pipe_config, conn_state);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * Log the link rate only after the symbol TG is computed, so that the
> +	 * required rate matches the timing generator in use.
> +	 */
> +	drm_dbg_kms(display->drm,
> +		    "DP lane count %d clock %d bpp input %d compressed " FXP_Q4_FMT " =
HDR %s link rate required %d available %d\n",
> +		    pipe_config->lane_count, pipe_config->port_clock,
> +		    pipe_config->pipe_bpp,
> +		    FXP_Q4_ARGS(pipe_config->dsc.compressed_bpp_x16),
> +		    str_yes_no(intel_dp_in_hdr_mode(conn_state)),
> +		    intel_dp_config_required_rate(connector, pipe_config),
> +		    intel_dp_max_link_data_rate(intel_dp,
> +						pipe_config->port_clock,
> +						pipe_config->lane_count));
> +
>  	if (intel_dp->mso_link_count) {
>  		int n =3D intel_dp->mso_link_count;
>  		int overlap =3D intel_dp->mso_pixel_overlap;

[Severity: Low]
Does moving intel_dp_compute_symbol_tg() above the mso_link_count block turn
the splitter.enable guard inside intel_dp_compute_symbol_tg() into dead
code?

This block is the only place in the atomic compute path that sets
pipe_config->splitter.enable =3D true, so crtc_state->splitter.enable in
intel_dp_compute_symbol_tg()'s drm_WARN_ON() is now always false.
intel_dp_use_symbol_tg() still excludes eDP MSO via mso_link_count today,
but checking intel_dp->mso_link_count in intel_dp_compute_symbol_tg() (or
setting pipe_config->splitter.enable before calling it) preserves the guard.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v10-0-cdaa1f51f953@intel.com?part=3D19
