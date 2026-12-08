Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F90606A336
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 00:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWhC/Aqi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54E0910F755;
	Tue,  8 Dec 2026 00:30:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3BC710EB37;
 Tue,  8 Dec 2026 00:30:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D689362337;
 Tue,  8 Dec 2026 00:30:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A4D01F0092B;
 Tue,  8 Dec 2026 00:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796689839;
 bh=4o+O8yd12KtFreeL3YZCzTEUVCbbm0MiA3Xt6vO7ydk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YWhC/Aqinxg60DrKPvSWEnk7DuIMLbjTRYNuQZqHaRP91e2xOY818L6qY9zJ+29fw
 0T4KP5+CB0LuftFQG8g7a1x1nOOYRc5lPzu/rf12uwIO0NIuxJ43R2Y7dNjK/NlQQR
 aWxoU4LQy7OaWgVzkHUZgvNfj8Z2uXtYZv9+IlVN4by3Xk7FgcyL5QS2bIOHgsPGrP
 s6P6+CUIscsr8zWDJ2UbbQ4av76Q8TxUv3cJnk40cQM9vThgeCsH/fEiZKe8hVKOgv
 vnUTMIZwnQWe/EWOH0tXE3PKldhloqJLTolRMKLqUHmPobJjB7GmYAN0y3a5WFGiGM
 c4HCNm6R/DEXg==
Message-ID: <sashiko-outbox-255462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/i915/backlight: Keep ACPI backlight requests
 while the panel is off
To: "Zak Brighton Knight" <zakbrightonknight@gmail.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208001032.2762766-1-zakbrightonknight@gmail.com>
References: <20261103140235.1032320-1-zakbrightonknight@gmail.com>
 <20261208001032.2762766-1-zakbrightonknight@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:30:38 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/i915/backlight: duplicate Signed-off-by trailer in commit
  message
- [Low] drm/i915: intel_backlight_set_acpi() desyncs SW/HW level without
  crtc
- [Low] drm/i915: data race on backlight.level between setup and ACPI
  set
--

commit 879badcd07d90650ac50d9f8436a92e4ef4f0659
Author: Zak Brighton Knight <zakbrightonknight@gmail.com>

> drm/i915/backlight: Keep ACPI backlight requests while the panel is off
>
> intel_backlight_set_acpi() drops brightness requests from the ACPI
> video driver when the connector has no crtc. Mutter detaches the
> connector from its crtc when it turns the screen off, so a request
> made then is lost. The ACPI video driver still reports the new level,
> but the panel comes back on at the old one.
>
> GNOME's login screen dims the screen and turns it off. On the next key
> press it restores the brightness before the screen is back on. A
> ThinkPad T520 came back dim this way.
>
> Keep the level as intel_panel_set_backlight() does, so it is applied
> at the next backlight enable. Skip only the hardware write when there
> is no crtc. Some platforms need the crtc for that write. That is why
> commit 260d8f98ef9d ("drm/i915: Remove most INVALID_PIPE checks from
> the backlight code") kept the check for the driver init race.
>
> Fixes: 752aa88a1e78 ("drm/i915: make backlight functions take a connector=
")
> Signed-off-by: Zak Brighton Knight <zakbrightonknight@gmail.com>
> Signed-off-by: Zak Brighton Knight <zakbrightonknight@gmail.com>

[Severity: High]
The Signed-off-by line is duplicated here; the extra identical trailer
should be removed.

> diff --git a/drivers/gpu/drm/i915/display/intel_backlight.c b/drivers/gpu=
/drm/i915/display/intel_backlight.c
> index b128896cb1c2d..2310a9258b1b0 100644
> --- a/drivers/gpu/drm/i915/display/intel_backlight.c
> +++ b/drivers/gpu/drm/i915/display/intel_backlight.c
> @@ -310,13 +310,7 @@ void intel_backlight_set_acpi(const struct drm_conne=
ctor_state *conn_state,
>  	struct intel_panel *panel =3D &connector->panel;
>  	u32 hw_level;
> =20
> -	/*
> -	 * Lack of crtc may occur during driver init because
> -	 * connection_mutex isn't held across the entire backlight
> -	 * setup + modeset readout, and the BIOS can issue the
> -	 * requests at any time.
> -	 */
> -	if (!panel->backlight.present || !conn_state->crtc)
> +	if (!panel->backlight.present)
>  		return;
> =20
>  	mutex_lock(&display->backlight.lock);

[Severity: Low]
Can removing the !conn_state->crtc guard here introduce a data race on
panel->backlight.level with intel_backlight_setup()?

In i915_driver_probe(), intel_opregion_setup() maps opregion->asle and
intel_irq_install() enables display interrupts before intel_setup_outputs()
runs.  Because intel_opregion_asle_intr() queues asle_work without checking
opregion->asle->ardy, an early firmware ASLE interrupt can reach
intel_backlight_set_acpi() while intel_backlight_setup() is still running:

CPU0 (probe)                      CPU1 (kworker)
intel_backlight_setup()
  mutex_lock(&backlight.lock)
  funcs->setup(...)
  mutex_unlock(&backlight.lock)
  panel->backlight.present =3D true
                                  asle_work() -> asle_set_backlight()
                                    intel_backlight_set_acpi()
                                      mutex_lock(&backlight.lock)
                                      panel->backlight.level =3D hw_level
  drm_dbg_kms(...,
    panel->backlight.level, ...)  <-- data race

Under KCSAN this triggers a data-race report and can log a torn or
overwritten level.  Holding display->backlight.lock across setting
panel->backlight.present and the drm_dbg_kms() call in
intel_backlight_setup() would close the race.

> @@ -332,7 +326,15 @@ void intel_backlight_set_acpi(const struct drm_conne=
ctor_state *conn_state,
>  					 panel->backlight.level,
>  					 panel->backlight.device->props.max_brightness);
> =20
> -	if (panel->backlight.enabled)
> +	/*
> +	 * Lack of crtc may occur during driver init because
> +	 * connection_mutex isn't held across the entire backlight
> +	 * setup + modeset readout, and the BIOS can issue the
> +	 * requests at any time. There's no crtc either while
> +	 * userspace has the panel turned off. Keep the level
> +	 * anyway, it's applied when the backlight is next enabled.
> +	 */
> +	if (panel->backlight.enabled && conn_state->crtc)
>  		intel_panel_actually_set_backlight(conn_state, hw_level);
> =20
>  	mutex_unlock(&display->backlight.lock);

[Severity: Low]
Can this leave panel->backlight.level out of sync with the hardware when
panel->backlight.enabled is already true and conn_state->crtc is NULL?

During driver probe between intel_setup_outputs() and
intel_modeset_setup_hw_state(), firmware may have left the panel lit while
conn_state->crtc is still NULL.  If an early ASLE interrupt arrives in that
window, intel_backlight_set_acpi() overwrites panel->backlight.level and
skips intel_panel_actually_set_backlight().

On a seamless fastboot takeover, intel_backlight_update() skips
__intel_backlight_enable() because panel->backlight.enabled is already true,
so the saved level is never applied to hardware.  If a native backlight
device is later registered, props.brightness reflects the unapplied level
until a later brightness change or a disable/enable cycle makes the
brightness jump.

Returning early without updating panel->backlight.level when
panel->backlight.enabled && !conn_state->crtc (or applying the saved level
in intel_backlight_update()) would avoid the desync while keeping the
panel-off fix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208001032.2762=
766-1-zakbrightonknight@gmail.com?part=3D1
