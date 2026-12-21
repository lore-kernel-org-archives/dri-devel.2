Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDFF606A681
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BeqVuNhY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88CF310F5B0;
	Mon, 21 Dec 2026 12:08:01 +0000 (UTC)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21DF310F5A9
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:07:50 +0000 (UTC)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8f237ff31d0so1224223b3a.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1797854870; x=1798459670; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xFbpOVo7VN7VqDbca2+qs8NvdvH9ClTcK0ZX/i9e9tI=;
 b=BeqVuNhYwi2U/+x+l5u698CgP1UWqNBiKTu52RsJjtlIZYNKK8m+1ZlDq2h7ys1iaT
 4t6BzxclcpzaRNa3kqwD8UTDtJw9HcHuh+EyuI0IS4S58jnUQrFKbJYerYunyIAbuCJS
 wSPbv8nxRjOkXayB+nY793LGDDJF1/Xz7CNxgTiNtd0ljS2a5ROQC+Jpg3xlcmRzlmAx
 ZskRjR/6tujWmH7ir44G9IzQVLvZx7m0QpN/4zeiYVP2qmMe+QMwjfGXEBH4ABw8M6Aa
 tVjCVTtVvATO5aF3QlHXrvBHCYlaYqdbid1h8sgTHaFGb/EsaEI0UfKPcRytafSBoUnh
 WFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854870; x=1798459670;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xFbpOVo7VN7VqDbca2+qs8NvdvH9ClTcK0ZX/i9e9tI=;
 b=dl8ScMGJH5Wj14j9dmDfOk02hFdVdjlDV5rtBrYetNnXQL+IZAqFfWFwZJFocOxAKs
 ThiFHGYH8c6LPhK5wsN52EnsddX82lpDFNJ94itwoJp1Zs6pwrSdx6UWWZB3rvLrE1YU
 ZsM0t04ghdiW+Dcp6ui8bU7SMhu+tmOPw/Ln2dNiH5vv62C4QN10H2N+xhpC3xsUsrNm
 WBj6M0pVHTLdyVFYt+cq2R/3iimz6c/2n9JbDOoX1Ql/aWp4l9IK5vmBfyyJPp9fL9XO
 SFYbeMyLVjTxkBDdPdKgLm4Ez8sHOsxrkYUcB9Dez29oEwzwqmM+/mSW5BEKHahY+GTH
 hT/A==
X-Forwarded-Encrypted: i=1;
 AL+hErGxs8jGh+7qS4/1uA6zX4rq+4E6Qh6tIU3FqYQeyannp/JmKSwarWxmesqUG/swImaNMmkgKucMs5Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF6LwNFqj3aWMMzQ3Kd9+eUTv9/dJNmxOf4UYIJfaPd5wd5Esqw
 zr54PGbOX+J+rLgSo+edyiOVrQixv1svIxZypSp0kKU7AJYOmu+LNQG2v4wkbiBR8W8=
X-Gm-Gg: AZFdTZfq15heUfZUAyL5/5bADFAbJKMnnr/1u1ILZCTIJX3/jsVLNJ+PhwCNCS9m1Da
 gFn6h3Xb2C4kMDNp5/b0EN8g/FaSTkFdPG37axqL+qpR4lxDxc+7Y3WheDXdC2OHYsCJc3EfkLj
 MDr2fRq5c7QfKIPdtwPCUqpliJZQQW0lzLiPrnfc83Iv28gr8x3lvmbwyr5qar5p4a1NnRCTpP7
 IJvEeOM3P7yMSdhoHCnE5z/D8PsmXDwngzmog4jVNqNSX7RUG2pFq2p8zDdBEU66/mt8byO9Zhc
 JdkcesEiRXLo2USK9QKd7iLu+YvuOmMEDtgHs183qRxPqnW0i4C8Rx6vmZaBVVH4sf9da675kKo
 qvnB/LkSY8AYF11k0B6IIw+gFW4d/gNMfxkl1p7RM1wui0xHCr7xfl/MbV3SfHLo9vxuzDQTtE7
 cRzc5P9BGcFx9kEoG9huR9IxxP6qMupjIG///M7cljtPNTfMCvHM0CebGthF88Kha6c4NlotII4
 yu8Ft83H+/zF66FzKyVcuAGxz5urSPdTMGKqHoHnUFE0FxceD/FuYz+FW5V+AUAysaeqz5MNUj3
 4txw4cadcBcB/nSmW3+m7mnjlVps+7o+vt7EpNJhU8icqmQAPBlT89dIyKRshjQhaWhx8GtkpWe
 RDE0fmen4
X-Received: by 2002:a05:6a00:f04:b0:8e1:3ccf:bc40 with SMTP id
 d2e1a72fcca58-8f246109ebfmr4300453b3a.46.1797854869604; 
 Mon, 21 Dec 2026 04:07:49 -0800 (PST)
Received: from zjn.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246252457sm5453584b3a.22.2026.12.21.04.07.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 04:07:49 -0800 (PST)
From: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
To: sashiko-bot@kernel.org
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v11 2/2] drm/i915/panel: anchor VRR on the highest
 vrefresh mode of the panel
Date: Mon, 21 Dec 2026 20:07:44 +0800
Message-Id: <20261221120744.3223838-1-cengjianeng@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-281571@kernel.org>
References: <586c19a0f097a44ca405c878673d9db52de9e1ce.1797846690.git.cengjianeng@huaqin.corp-partner.google.com>
 <sashiko-outbox-281571@kernel.org>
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

Thanks for the review. The [Medium] issue is fixed in v12; reply below.

On Mon, Dec 21, 2026 at 11:43:55AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can relying on mode_valid() alone pick a VRR anchor that breaks valid
> lower-refresh modesets or disables VRR and LRR?
>
> intel_dp_mode_valid_format() accepts modes that require pipe joiner
> (num_joined_pipes > 1).  Replacing a single-pipe 60 Hz request with a
> joiner anchor fails with -EINVAL in intel_dp_compute_link_config() if the
> pipe cannot be a joiner primary or the adjacent pipe is busy.
>
> Even when a joined pipe is available, enabling crtc_state->joiner_pipes
> makes intel_vrr_compute_config() clear crtc_state->vrr.in_range,
> disabling both VRR and LRR.
>
> For eDP DSC, intel_dp_mode_valid_format() also omits checking compressed
> bandwidth against max_rate.  Stateless mode_valid() cannot see atomic
> limits like crtc_state->bw_constrained or multi-pipe bandwidth either,
> and intel_panel_compute_config_vrr() never falls back to a lower mode.

Fixed in v12 by requiring the anchor candidate to be drivable by a
single pipe: panel_anchor_fixed_mode() now skips candidates for which
intel_dp_joiner_candidate_valid(connector, fixed_mode->hdisplay, 1) is
false, for DP and eDP connectors. This covers the two joiner concerns:

- A mode whose hdisplay exceeds the single-pipe limit can no longer be
  selected as the anchor, so the anchored commit never switches to a
  joined pipe due to resolution.

- A candidate that is forced to a joined configuration (connector->force_joined_pipes)
  is skipped as well; commit 4a2bdf0c87c7's intent of not blocking
  refresh rate changes is preserved by falling back to the normal fixed
  mode selection when no single-pipe anchor exists.

A joined anchor would indeed have disabled VRR and LRR via
intel_vrr_compute_config() clearing vrr.in_range, and mode_valid() can
not know at probe time whether the adjacent pipes are free at commit
time, so excluding joiner-only candidates is the right constraint
rather than trying to detect runtime joiner availability.

On the remaining points:

- All fixed modes of a panel share the same hdisplay/vdisplay, so the
  joiner geometry requirement of the anchor is always the same as the
  requested mode's one; with the new single-pipe check the anchor can
  not change the pipe count family of the commit at all.

- The DSC compressed bandwidth vs. max_rate gap in
  intel_dp_mode_valid_format() and the atomic-only limits
  (bw_constrained, multi-pipe bandwidth) are pre-existing upstream
  limitations that affect every mode validation path equally, not
  something the anchoring introduces. The anchor only ever replaces a
  requested mode that passed the very same connector mode_valid(), and
  if an atomic check later rejects the anchored state the commit fails
  exactly as it would when userspace requests the anchor mode directly.

> [Severity: Low]
> Should i915's runtime VRR anchoring policy be gated on
> DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE and override every
> allow_modeset commit?
>
> Commit "drm/edid: prefer the highest vrefresh native mode for adaptive
> sync panels" adds that quirk for panels with a lower-refresh EDID
> preferred timing.
>
> Compliant MRR VRR panels hit the same anchor loss on resume or
> allow_modeset at 60 Hz, forcing them into the global drm_edid.c quirk
> table just to opt into i915 anchoring (as edid_quirk_list already does
> for CSOT MNE007QB5-2).
>
> Overriding every non-inherited allow_modeset commit also reverses commit
> 4a2bdf0c87c7 ("drm/i915/panel: Attempt VRR based refresh rate change for
> !allow_modeset"), leaving userspace on quirked panels with no way to
> select a lower-dotclock fixed mode for power savings even with VRR off.

I'd like to keep the quirk gating as is:

- Gating the anchoring on the same quirk that flags the broken EDID
  preferred timing keeps the two patches consistent: the quirk marks
  exactly the panels whose EDID does not describe the intended default,
  and those are the panels where the resume/allow_modeset clock family
  problem shows up. Compliant panels that still want the anchor can be
  added to the quirk table like CSOT MNE007QB5-2 already is; that is a
  one-line data change, not a new mechanism.

- Commit 4a2bdf0c87c7 is not reversed: the !allow_modeset path is a
  separate branch that still resolves the requested refresh rate against
  the old hardware mode via intel_panel_fixed_mode_vrr() exactly as
  before. The anchor only applies to full modesets, which 4a2bdf0c87c7
  never handled.

- Lower-dotclock fixed modes remain selectable on quirked panels: the
  anchor is dropped (fixed_mode = NULL) whenever the requested refresh
  rate is outside the VRR range or the required vblank stretch would
  exceed the transcoder vtotal limit, and the commit then falls back to
  the normal closest-fixed-mode selection. Within the VRR range the
  requested refresh rate is reached by stretching the anchor's vblank,
  which is the intended clock-family-preserving behaviour of this patch;
  a lower pixel clock would defeat the purpose of avoiding full modesets.
