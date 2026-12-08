Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8228F606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 21:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ecbuc9+X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC5BD10EB51;
	Tue,  8 Dec 2026 21:20:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EDA910EB51
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 21:19:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7749E43C14;
 Tue,  8 Dec 2026 21:19:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44F951F00936;
 Tue,  8 Dec 2026 21:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796764799;
 bh=75/J20fhjfFqg0eziUmGRh/zvlCWolsaiFdhjH/JbyM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ecbuc9+XaC2aXlTXHW173QlgLcA8aaLGA1Ziea+zTkCslw7svL6tT+78RmLJsHgp+
 O9mNIKndTuLnrdl5HN65gwrH2tDEI14MgVkljcw3RL2eqkHv9FDbg/X5i5oinUAhe1
 5YIjZq+tPA6l0Ejr1uuZoDD+HO0sL4xlv31v5ZgQIbR6iFINYUfbmMlFwRRA9Nl4n9
 JfEkU1FPcDA89SZlicue8Rhc5EG1qfPYp0XFCMpoOv3WG1jy2jpy2dG53/BYhx2vSA
 j/xYcg6rIaVpAzCHlmfBwethYTaNNvMjeSlRni95W5vjU+/YiK0SbT7/0M59cpZ2/z
 IWKkTpWcFRc9Q==
Message-ID: <sashiko-outbox-257495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/dp: stop audio before the link goes idle
To: "Zhongyuan Zhang" <zhongyuan026@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-upstream-dp-audio-order-v1-1-95a3565d0e47@gmail.com>
References: <20261208-upstream-dp-audio-order-v1-1-95a3565d0e47@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:19:58 +0000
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/dp: audio prepare race between atomic_disable and
  post_disable stalls
- [Medium] drm/msm/dp: audio_comp wakes before CPU DAI stops DSP port in
  disable helper
- [Low] drm/msm/dp: missing Fixes trailer for commit c703d5789590
--

commit 27c7e71041447f598b84745f0f20aa80121b2ff4
Author: Zhongyuan Zhang <zhongyuan026@gmail.com>

> drm/msm/dp: stop audio before the link goes idle
>
> When the display is disabled, msm_dp_display_disable_helper() idles the
> main link (push_vcpf) and only then, from .atomic_post_disable(), tells
> the audio side that the sink is gone and waits for the stream to stop.
> On the Qualcomm DSPs that feed DisplayPort audio, the DSP's DisplayPort
> port stalls as soon as the link is idle: stopping it then fails
> ("failed to stop APM port") and the DSP refuses the next start, so the
> monitor stays silent after the display comes back (DPMS off/on, a mode
> change) until the sound server restarts.
>
> Signal the unplug and wait for the stream to stop before idling the
> link, while the link still carries audio. The later call from
> .atomic_post_disable() finds audio already disabled and does nothing.
>
> Tested on the Xiaomi 13 Ultra (SM8550, DisplayPort over USB-C) with
> next-20261207 and out-of-tree board support, together with "ASoC:
> hdmi-codec: restart a running stream when the sink is plugged again",
> with a tone playing on the monitor through PipeWire: DPMS off and on
> now resumes playback on the monitor with no DSP errors; without this
> change the DSP refuses to start the port again.
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>

[Severity: Low]
This fixes a bug where the audio disconnect notification ran after idling
the main link.  Should this include:

  Fixes: c703d5789590 ("drm/msm/dp: trigger unplug event in msm_dp_display_=
disable")

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 3493cffb989a3..99bd6eef646f4 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -1626,6 +1626,10 @@ void msm_dp_display_disable_helper(struct msm_dp *=
msm_dp_display,
>  	if (!(msm_dp_display->active_stream_mask & BIT(msm_dp_panel->stream_id)=
))
>  		return;
> =20
> +	/* let an open audio stream stop while the link still carries audio */
> +	if (!msm_dp_display->mst_active)
> +		msm_dp_display_audio_notify_disable(dp);

[Severity: Medium]
Can a concurrent msm_dp_audio_prepare() re-enable audio on the idled link
before .atomic_post_disable() clears active_stream_mask?

active_stream_mask stays set across msm_dp_ctrl_push_vcpf() and
dpu_encoder_virt_atomic_disable() until msm_dp_display_disable() clears it
in msm_dp_display_atomic_post_disable_helper().  msm_dp_audio_prepare()
gates enabling audio only on active_stream_mask, with no lock or link-idle
check.

CPU0 (display disable)            CPU1 (ALSA audio)
msm_dp_display_disable_helper()
  audio_notify_disable()
    jack_status =3D 0
    audio_enabled =3D false
  msm_dp_ctrl_push_vcpf()
  dpu_encoder_virt_atomic_disable()
                                  msm_dp_audio_prepare()
                                    active_stream_mask !=3D 0
                                    msm_dp_audio_enable(audio, true)
                                    reinit_completion(&dp->audio_comp)
                                    audio_enabled =3D true
..._atomic_post_disable_helper()
  audio_notify_disable()
    hdmi_codec_jack_report(0)  <-- suppressed, already 0
    wait_for_completion_timeout()  <-- 5s stall

Because hdmi_codec_jack_report() already cleared hcp->jack_status to 0
during .atomic_disable(), the second disconnect notification in
.atomic_post_disable() is suppressed.  Userspace receives no second unplug
event, so the atomic commit stalls for 5 seconds on dp->audio_comp before
turning off clocks and the PHY.

If audio was not active during .atomic_disable(), the first call skips the
jack-unplug notification altogether, so a stream prepared during the same
window starts on the idle link and triggers the DSP port stall in
.atomic_post_disable().

> =20
>  	msm_dp_ctrl_push_vcpf(dp->ctrl, msm_dp_panel);

[Severity: Medium]
Does waiting on dp->audio_comp guarantee that the DSP DisplayPort port has
stopped before msm_dp_ctrl_push_vcpf() idles the link?

In sound/soc/soc-pcm.c:soc_pcm_clean(), ASoC tears down DAIs with
for_each_rtd_dais_reverse(), which runs the codec DAI .shutdown before the
CPU DAI .shutdown.  msm_dp_audio_shutdown() completes dp->audio_comp inside
the codec DAI callback, before q6apm_lpass_dai_shutdown() (or
q6afe_dai_shutdown()) stops the DSP port.

CPU0 (display disable)            CPU1 (ASoC teardown)
msm_dp_display_disable_helper()
  audio_notify_disable()
    wait_for_completion(&audio_comp)
                                  soc_pcm_clean()
                                    msm_dp_audio_shutdown()
                                      msm_dp_audio_enable(audio, false)
                                      complete_all(&dp->audio_comp)
  msm_dp_ctrl_push_vcpf()
    msm_dp_ctrl_push_idle()
                                    q6apm_lpass_dai_shutdown()
                                      q6apm_graph_stop()  <-- link idle

msm_dp_ctrl_push_idle() can therefore still race ahead of the ADSP stop
IPC and idle the main link before q6apm_graph_stop() runs, reproducing the
same DSP port stall ("failed to stop APM port").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream-d=
p-audio-order-v1-1-95a3565d0e47@gmail.com?part=3D1
