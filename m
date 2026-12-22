Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C14606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TQkhYkfm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAE6510EAAF;
	Tue, 22 Dec 2026 01:31:53 +0000 (UTC)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2818010EAD6
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 01:31:47 +0000 (UTC)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f59f770a06so2023445ad.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797903107; x=1798507907; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+kqixScA2Lkb2XTuaYPJ1mlsRtGrSPzsfPd9Ef701sE=;
 b=TQkhYkfmGXbuJ0jGyaAiP4UybR7UGy2B9gvn0W0dWpUeTR7pm17egALFc6uQd9Zqle
 RzeZkJaWX42exH30Muj0hfq0LqGQDjszplZoLHtnciPwh+EmFVeNPowzlxbTJIfiVJWA
 eS2waL0yUGWZ634Are/DXQR73D0H8f7bZDLQ/9RC3ZwKusprCHY+8RAAGDtwReBY5QcQ
 vrOdlSPDtpWRNtkNHsePGGcneMo592cs/u9QXzR47X/MRcohNxzQIVaNQF6mCqWKdFVz
 Nj9ZtrrgTysiOcMOLmwAXqe90bslNh+W2zxfYepFr5A9eycejN/IDpGs9s6gYQ3cyToI
 ANLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797903107; x=1798507907;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+kqixScA2Lkb2XTuaYPJ1mlsRtGrSPzsfPd9Ef701sE=;
 b=G8fDCvlbsW8uU4SjoJBf9vjRIli/H4ClVjjGHgAAaYlLnknKJfoayMl2LAAE5g27n4
 tKmngEyZj1rnSKpz+d4pF8iNO5MsUPpaqymAp0aubNSK1wNgZ7z79KFLa7u/47zVP18Q
 PhwMDdnokK+MKcWEdv2VohSRaYGQRjjGymYkZZ5kn5A2rV0UxjAGHPLYj2ynmJpsu2pt
 kPicxEzk4z4hDS7W1Q55l49X/6lE4QlvZXHdRJfjH1HIOZin0Z8yZMnnklal/lLKLRg3
 i+d/1Z2gMFOfaopc+Qp6bY+xnR/Z5HaEPFVfSl3WZy1WeDGSWSirlzvNP3yuA+jrlK9G
 C1HA==
X-Gm-Message-State: AB4q+uHsxY16i4lcYKDcHEgV3ephW38zHloGfuPg+XsNLGhnl+rl0Ole
 uyeGYVsZtBEpr6/0Q6ws+FRJy07PC7DVnmisjikJuIb+JRIyFYKrSPhrO8gnmGUT95Q=
X-Gm-Gg: AZFdTZdUS+D//2+H4wtelawROtI2dQoyEWaJl9WQhUVcWAEfEVlQfpT1CbHPa64JISt
 SNswLuYXyRCpnRQH2F1BjpnZ0e73pVwp5afnA410m659P5Ylv09G8xBZzqQHn0j0/Odqz/8b/GM
 d7HuLMXLBOYsopyZNIRJqfum7FZalNtfawwbOAtPHNApbRqCR27eR6TxE87vwrvgveohQQb6iak
 u83zrguIGL3AYKGop/dZCDObrwg9gcSpWuRKo/tOz4wWLEz1ce6N9XkvP68isLt5i4rLXNTc0qS
 FYI5HH2ltiFWDn/QtCifOfgMhroqkgDzAeHJ2fJdoiwXgAl9lbX/SVbuqrKA4vxp/hjHZVdC/Mo
 C1fO2DSW9/NAb70FjrrOhEUC3stEBzq+GOnCjd0l9w6X6QmP9Sj667y2P8GL+F5rub4Q71mMdpT
 u1d+tBdAl0uEtb4xpy6FHWGRhBBeN2AgTuNv40DHtIIa6ImfdV1oyEqPWqNSxVNuXC42PdickN+
 8b9BxNnEwBM78JtGZbI6cbb7qKkGGQaCx5ZtVMsSpiXZ4Xqo98NI+Pu2daP+h2TELqnX/utDHUZ
 Vuv7iBroN3rsWqShozrnmb4FBI7eMG6cH3tukkAxS4OKcGp9FipE2xiC/HSW5TzTk67b9OmRunb
 qUgrzk3aX
X-Received: by 2002:a17:903:1c3:b0:2f0:3647:6224 with SMTP id
 d9443c01a7336-2f7721603bcmr3015685ad.61.1797903106604; 
 Mon, 21 Dec 2026 17:31:46 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f75afd35cfsm17591875ad.51.2026.12.21.17.31.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:31:46 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: cengjianeng@huaqin.corp-partner.google.com, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 sashiko-bot@kernel.org
Subject: Re: [PATCH v12 1/2] drm/edid: prefer the highest vrefresh native mode
 for adaptive sync panels
Date: Tue, 22 Dec 2026 09:31:29 +0800
Message-Id: <20261222013129.1721660-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-281614@kernel.org>
References: <sashiko-outbox-281614@kernel.org>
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

Thanks for the review. Both issues are fixed in the next revision; this
supersedes the additive flagging I described in the reply to the earlier
round of this patch.

On Mon, Dec 21, 2026 at 12:27:15PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does leaving DRM_MODE_TYPE_PREFERRED set on the replaced mode defeat the
> promotion for drivers that walk connector->probed_modes in insertion order?
>
> For example, intel_panel_add_edid_preferred_mode() runs directly after
> drm_edid_connector_add_modes() without sorting and breaks on the first
> DRM_MODE_TYPE_PREFERRED entry, so intel_panel_preferred_fixed_mode() still
> picks the original lower-refresh timing (nouveau_conn_native_mode() does
> the same).
>
> Even when drm_mode_sort() runs, drm_mode_compare() ties on
> DRM_MODE_TYPE_PREFERRED and resolution, then compares integer-rounded
> drm_mode_vrefresh() and breaks ties by pixel clock, so a lower-refresh mode
> with larger blanking (such as 59.94 Hz vs 60.00 Hz) can still sort first.
>
> Keeping the flag on replaced modes also breaks the single-preferred-mode
> contract documented in include/drm/drm_modes.h and exposes two (or three,
> when both the base and DisplayID passes promote) preferred modes to
> userspace.

Agreed on all points; the additive flagging was a mistake. It was
introduced to address a review concern that a promoted mode pruned by
mode_valid() would leave the connector without a preferred mode, but it
breaks the drivers that walk connector->probed_modes in insertion order
and break on the first DRM_MODE_TYPE_PREFERRED entry, breaks the
single-preferred-mode contract, and makes the sort order ambiguous.

Fixed by moving the flag instead of copying it: when the candidate wins,
the PREFERRED flag is cleared from the replaced mode, from the other
descriptor modes in the scanned range (e.g. a DisplayID native preferred
timing that lost the promotion) and from a preferred mode carried over
from another descriptor range, so the connector ends up with exactly one
preferred mode.

The prune concern that motivated the additive flagging is handled by the
drivers' fallback behaviour instead: when no DRM_MODE_TYPE_PREFERRED
entry survives mode validation, intel_panel_add_edid_preferred_mode()
falls back to the first probed mode, which is the panel's first detailed
timing, i.e. the original preferred timing. A preferred mode pruned by
mode_valid() leaving the mode list without a preferred flag is the
pre-existing behaviour for any undrivable preferred timing, not
something this quirk introduces. And on the quirked panels the promoted
highest refresh rate timing is the product-intended default anyway, so
the i915 panel fixed mode follows the promotion as intended.

> [Severity: Medium]
> Can passing preferred_mode as preferred_hint here prevent promoting a
> higher-refresh DisplayID native timing?
>
> On EDID 1.4+, add_detailed_modes() unconditionally marks the first
> base-block DTD as preferred, so preferred_mode is already non-NULL when the
> DisplayID pass runs.  When the base block holds a smaller compatibility DTD
> and the panel's native timings live in DisplayID,
> edid_fixup_preferred_max_vrefresh() skips scanning for DisplayID's preferred
> mode and ignores DisplayID timings at the larger resolution.
>
> As a result, the higher-refresh DisplayID timing is never promoted, while
> drm_mode_displayid_detailed() still leaves DRM_MODE_TYPE_PREFERRED set on
> the lower-refresh DisplayID timing, letting it outrank the base DTD in
> drm_mode_sort() and contradicting the commit message's claim that a
> DisplayID mode only becomes preferred when it matches the current preferred
> resolution at a higher refresh rate.

Fixed by giving a preferred mode marked by the EDID parsing in the
scanned range precedence over the hint: the DisplayID pass now anchors
on the DisplayID native preferred timing when drm_mode_displayid_detailed()
marked one, and promotes the highest refresh rate mode of that timing's
resolution within the DisplayID range, so a DisplayID native timing at a
larger resolution is no longer ignored in favour of the base block
preferred mode. The hint is only used as the resolution anchor when the
scanned range has no preferred mode of its own, and its PREFERRED flag
is cleared when the scan ends up with a different preferred mode, which
also fixes the leftover DisplayID flag outranking the base DTD in
drm_mode_sort().

The base block detailed timings are only rescanned against the
DisplayID preferred mode when the base block had no preferred mode at
all, as before.
