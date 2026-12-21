Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B052606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a2GSLBIb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B5FB10F5A6;
	Mon, 21 Dec 2026 12:07:49 +0000 (UTC)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B5BE10F5A8
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:07:43 +0000 (UTC)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8e23e2f6fb2so1773423b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797854863; x=1798459663; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SJO1lSLl3KzwnQzqGZ+x4H4Fdd9X/g1jeWbBNAtqkc8=;
 b=a2GSLBIb/DYodrPWqpTM7O2T7Uxb/VcGWF4YdWbx2cU9KMEkVWffrgOuQ5T03d1NpL
 K1BFelqwCfsSOIRMCheWvnGUXWzIDF6Fw8DIsbrJXOlwTaeLXUquE8bVQ6Yu4fyyjGlK
 bEAtTwFLbe4M5et0Fny67H+VxuwFWDDvmuZAIQNKQZ22/rctIoddVnSwCtDE8WmRPN/6
 OncTSsz8l5fFnk6nhbK1Gtg272FCDXhbSilNq5NOY1xzGYggQUsfQwbV9jo7kAnY/vrI
 xi5I672uLWqD7OyZMYSwIOBpmxT/aDudnTE7fLrBRdsmJRnNrbxEuoveuGbs/ou7unMf
 Y6kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854863; x=1798459663;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SJO1lSLl3KzwnQzqGZ+x4H4Fdd9X/g1jeWbBNAtqkc8=;
 b=a7KGpUd97QqnuTXJVLxF2mZ23SMkoDZ49D2QW9H4/HH0ZgiKsgrMOn58upQQZs9LMS
 D84surEWalwIoaJKZpaOheXoAzm7SIseiUPIVtgKnrN8PUlaYLGF05zYA9CrNiZaZjV/
 14f0YT0q+071cyYn2/Ab4M1yQTYFxl0G55jYmgplc1LMyhGRKRqtOhbdjk2O7lhAP+sk
 ib+VORTivS9DyanY1+tz7+YfeYzoFPxKEr3+L9soVs/aECXnltvvlrEcV+eJRDpgjOeC
 t6tq33Zpatf65rrGLPedN2zY3Zcx9axSIJKLbdEGh/Nqz9lDnExEuZEwVE9wQca8zRxF
 3cSg==
X-Forwarded-Encrypted: i=1;
 AL+hErFwdsO274F7qlMkJHdAE9Rx373tO//PfF9U4rGqZn6IdWJZBY/9xgDfD/+kveDfmAInAQImsjQZIL0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHtkD/bDIzWY+oavAGXWJney3tu8V6d6SwhdpuSHzBW/O0F7Ne8
 Mw53cM6CO/sl0RezUriRKfjfeyYCI5n/qpgmRpli0pMh/BsvxGSWkFXl9q1zVOUGoa4=
X-Gm-Gg: AZFdTZcKpVBO74xlJeJLjrBRt9+miH9dLMrJ3b7TJV83CLWmGeF9mPTtDLaFmPJ3OvP
 ssHOcOqtHEE6dxw58yEdEV5nriGMys7wl5w9hEXWiyj1+XmgKJC1EtWC+ha6lWm5HW53OaPaWq1
 5THWD813RkA99wcbFwj8rUUOEaIJ7e3RUwy9c1TegxtdVd4Ctx4AV8QgfLcRCoKmF91w4Yv/6Iw
 fId1GPPTfPoOyidG+jg6Miaz0A8b/g9pTDOZoV3s1CunOUehHgm1sOXyEJv0tFkxaGcYmdssbbk
 K30ZwKcFuW+jjjrRDWQm8Eq7CMWpePM8NxcNPldj37w5u52c0/jPY/NdzpCkct/iMKZhqf8yYWN
 biE5nRacAd1jhpMsG2WTjQSFCoTJa12saGl23/rGSoMdTJL048z2boc4uzf2BViuarSLABy+hwx
 X1ZxHEk1qQLZ09jn+MLpciKzMLRnAMeQQVA07g1OEsDxuY+F522QQeG6dfG6mEQpPuQg8Fhv5q6
 2JWfCYxfjX6lWo0ewPVSW0iTqhh3SnHaodX+F8msJV5mSqTe3WvueA4F4pD/eDs0nQDLfxV57VG
 cVuCFA+5rjLTtA+8D7BNbwwh8+uaaNUaxgcrWZDg4UsFSPhp3ncLh6rIogtIo84cZIaMZNvn81b
 lXW0Rgo3VtA==
X-Received: by 2002:a17:90b:590e:b0:3b9:8f72:7f03 with SMTP id
 98e67ed59e1d1-3b9b41ed820mr4365206a91.56.1797854862905; 
 Mon, 21 Dec 2026 04:07:42 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b08d8900sm11454196a91.11.2026.12.21.04.07.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:07:42 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: sashiko-bot@kernel.org
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v11 1/2] drm/edid: prefer the highest vrefresh native mode
 for adaptive sync panels
Date: Mon, 21 Dec 2026 20:07:36 +0800
Message-Id: <20261221120736.3223401-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-281568@kernel.org>
References: <4e053b1147a442bc7da3c2c686c6107da7e2d722.1797846690.git.cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-281568@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for the review. Reply below; the [Medium] issue is fixed in v12.

On Mon, Dec 21, 2026 at 11:43:15AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can clearing DRM_MODE_TYPE_PREFERRED here leave the connector with no
> preferred mode if the promoted timing is later pruned?
>
> edid_fixup_preferred_max_vrefresh() runs during
> drm_helper_probe_get_modes(), before __drm_helper_update_and_validate()
> and drm_mode_prune_invalid() apply driver and link mode_valid() checks.
>
> If the promoted highest-refresh mode cannot be driven (for example, on
> a degraded DP link or without DSC) and gets pruned, nothing restores
> DRM_MODE_TYPE_PREFERRED on the panel's original lower-refresh timing,
> leaving connector->modes without a preferred mode.
>
> On i915, moving DRM_MODE_TYPE_PREFERRED also points
> intel_panel_preferred_fixed_mode() at the higher-clock mode.  That can
> cause intel_dp_can_link_train_fallback_for_edp() to reject fallback to
> a link rate that still supports the original preferred timing.

Fixed in v12 by making the promotion additive instead of a move: the
promoted mode gets DRM_MODE_TYPE_PREFERRED, and the flag is left set on
the original preferred timing rather than being cleared from the whole
probed_modes list. If the promoted mode is pruned by the mode_valid()
checks, the connector still has the original preferred timing, so it is
never left without a preferred mode.

As a bonus this also addresses the i915 concern: the original preferred
timing is the first entry of probed_modes, so
intel_panel_add_edid_preferred_mode() still picks the low-clock timing
as the panel's preferred fixed mode, and
intel_dp_can_link_train_fallback_for_edp() keeps operating on the
original timing. The MRR anchor used for VRR refresh rate switching is
selected independently from connector->panel.fixed_modes by patch 2/2,
so it is unaffected by which of the two timings carries the flag.

> [Severity: Low]
> Should DRM_MODE_TYPE_PREFERRED be overridden in drm_edid.c for VRR
> anchoring via a per-panel allowlist?
>
> Mutating DRM_MODE_TYPE_PREFERRED changes the default mode exposed to
> all DRM drivers, fbcon, and compositors for spec-compliant
> multi-refresh eDP panels.  This forces the highest refresh rate as the
> default even when VRR or LRR is unsupported or disabled, increasing
> idle power draw.
>
> Commit "drm/i915/panel: anchor VRR on the highest vrefresh mode of the
> panel" already selects the anchor from
> connector->panel.fixed_modes gated on HAS_LRR().
>
> Selecting the highest-refresh native mode in the driver, as
> amdgpu_dm_get_highest_refresh_rate_mode() does, avoids mutating
> DRM_MODE_TYPE_PREFERRED and avoids an unbounded per-panel quirk table.

Keeping the fixup in drm_edid.c is intentional:

- It is not a new mechanism: drm_edid.c already mutates the preferred
  mode per panel through the same allowlist (EDID_QUIRK_PREFER_LARGE_60
  and EDID_QUIRK_PREFER_LARGE_75, handled by edid_fixup_preferred()).
  The new quirk follows the same pattern; the table is as bounded as the
  existing bpc/blanking quirks.

- The problem is not i915-specific. The broken first detailed timing is
  visible to every driver and to the kernel's own mode selection (fbcon,
  the initial kernel mode setting). A driver-side helper like
  amdgpu_dm_get_highest_refresh_rate_mode() would have to be duplicated
  in every driver that cares, while the userspace-facing mode list keeps
  reporting a wrong default.

- On these panels the EDID's first detailed timing is not the
  product-intended default: the panel is meant to run at the highest
  native refresh rate, the additional lower refresh rate descriptors
  exist only so that the panel can be brought up by firmware that can
  not drive the high refresh rate timing. For the five allowlisted
  panels, preferring the highest refresh rate native mode as the default
  is the correct behaviour even without VRR.

- The idle power concern is limited to the quirked panels and reflects
  the product's intended default; panels outside the allowlist are
  completely unaffected.

With the v12 additive flagging the i915 default mode now stays on the
original preferred timing anyway (the anchor is chosen independently),
so the practical impact of the quirk on i915's default mode selection is
minimal; the quirk mainly fixes the exposed mode list and the
non-i915/default-mode cases.
